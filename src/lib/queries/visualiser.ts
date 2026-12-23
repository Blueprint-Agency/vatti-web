import { TAG, t, type Locale } from "@/i18n";
import { all } from "@/lib/db";
import { getFacets, getFitMetrics, getImages, type Facet } from "@/lib/queries/product";

/**
 * Everything /kitchen-visualiser/ shows, read once at build and handed to the
 * client component as plain JSON. See visualiser_* in schema.sql.
 *
 * The visitor picks a MODEL, not a product row, because two catalogue shapes
 * mean the same thing to them: the V917's colours are separate products joined
 * by variant_group, the V997's are product_colourway rows on one page. Both
 * become one model with several finishes here, so the page has one way to
 * offer a colour.
 *
 * Each angle shows one category (visualiser_angle.category): the front and side
 * views are hoods in the whole kitchen, the hob view is the counter from above.
 * A model carries its category, and the page lists only the models of the view
 * on screen.
 */

export type Shot = { url: string; width: number; height: number };

export type Finish = {
  /** Stable within the page and in the ?f= share link. */
  id: string;
  /** 'Carbon Grey', 'Dark Black'; null for a model with one finish. */
  label: string | null;
  productSlug: string;
  /** `${kitchen}/${angle}` -> render. Only combinations that exist. */
  shots: Record<string, Shot>;
};

export type Model = {
  /** Lower-case model code, 'v929'. The ?m= share link. */
  id: string;
  code: string;
  /** The English category slug, 'kitchen-hood-in-malaysia'. */
  category: string;
  name: string;
  bestFor: string | null;
  /** First three facets, labels in the page's language. */
  facets: Facet[];
  /** VATTI's published noise figure in dB, for the sound check; null if none. */
  noise: number | null;
  /** The product page, which exists in English only for now. */
  href: string;
  /** Whether that page has the fit checker, so the link can say so. */
  fits: boolean;
  thumb: { url: string; alt: string | null } | null;
  finishes: Finish[];
};

export type VisualiserData = {
  kitchens: { slug: string; name: string; lower: string; upper: string }[];
  angles: { slug: string; name: string; category: string }[];
  models: Model[];
};

type ShotRow = {
  product_id: number;
  product_slug: string;
  variant_group: string | null;
  colour_variant: string | null;
  model_code: string;
  category: string;
  name: string;
  best_for: string | null;
  finish: string | null;
  kitchen: string;
  angle: string;
  url: string;
  width: number;
  height: number;
};

export function getVisualiser(locale: Locale): VisualiserData {
  const lang = TAG[locale];
  const label = (kind: string) =>
    `(SELECT name FROM visualiser_label l WHERE l.kind = '${kind}' AND l.slug = x.slug AND l.lang = ?)`;

  const kitchens = all<{ slug: string; name: string; lower: string; upper: string }>(
    `SELECT x.slug, ${label("kitchen")} AS name, x.swatch_lower AS lower, x.swatch_upper AS upper
       FROM visualiser_kitchen x ORDER BY x.position`,
    lang
  );
  const angles = all<{ slug: string; name: string; category: string }>(
    `SELECT x.slug, ${label("angle")} AS name, x.category FROM visualiser_angle x ORDER BY x.position`,
    lang
  );

  // Ordered by the catalogue's own sort, then by finish position, so the model
  // strip reads in the same order as the category grids.
  const rows = all<ShotRow>(
    `SELECT p.id AS product_id, s.product_slug, p.variant_group, p.colour_variant, p.model_code,
            c2.slug AS category, coalesce(pi.name, p.name) AS name, coalesce(pi.best_for, p.best_for) AS best_for,
            s.finish, s.kitchen, s.angle, s.url, s.width, s.height
       FROM visualiser_shot s
       JOIN product p ON p.slug = s.product_slug AND p.is_published = 1
       JOIN product_category c2 ON c2.id = p.category_id
       LEFT JOIN product_i18n pi ON pi.product_id = p.id AND pi.lang = ?
       LEFT JOIN product_colourway c ON c.product_id = p.id AND c.name = s.finish
      ORDER BY p.sort_order, coalesce(c.position, 0)`,
    lang
  );

  const facetName = t(locale).facets;
  const models = new Map<string, Model>();
  for (const r of rows) {
    const id = r.model_code.toLowerCase();
    let model = models.get(id);
    if (!model) {
      const hero = getImages(r.product_id, "hero")[0];
      const facets = getFacets(r.product_id);
      model = {
        id,
        code: r.model_code,
        category: r.category,
        // A variant-group product carries its colour in its name; the model
        // does not have one colour, so it does not get one in its name.
        name: r.variant_group ? r.name.replace(/\s*[(（][^)）]*[)）]\s*$/, "") : r.name,
        bestFor: r.best_for,
        facets: facets.slice(0, 3).map((f) => ({ ...f, label: facetName[f.label] ?? f.label })),
        noise: facets.find((f) => f.facet === "noise")?.value ?? null,
        href: `/${r.product_slug}/`,
        fits: getFitMetrics(r.product_id) !== undefined,
        thumb: hero ? { url: hero.url, alt: hero.alt } : null,
        finishes: [],
      };
      models.set(id, model);
    }
    const finishLabel = r.finish ?? (r.variant_group ? r.colour_variant : null);
    const finishId = slugify(finishLabel ?? "standard");
    let finish = model.finishes.find((f) => f.id === finishId);
    if (!finish) {
      finish = { id: finishId, label: finishLabel, productSlug: r.product_slug, shots: {} };
      model.finishes.push(finish);
    }
    finish.shots[`${r.kitchen}/${r.angle}`] = { url: r.url, width: r.width, height: r.height };
  }

  return { kitchens, angles, models: [...models.values()] };
}

/**
 * The link from a product page into the visualiser: the model and view to open
 * on, and its first render (first kitchen, first angle) as the link's picture.
 * Nothing for a product with no renders.
 */
export function visualiserPreview(
  productSlug: string
): { model: string; angle: string; url: string; width: number; height: number } | undefined {
  return all<{ model: string; angle: string; url: string; width: number; height: number }>(
    `SELECT lower(p.model_code) AS model, s.angle, s.url, s.width, s.height
       FROM visualiser_shot s
       JOIN product p ON p.slug = s.product_slug AND p.is_published = 1
       JOIN visualiser_kitchen k ON k.slug = s.kitchen
       JOIN visualiser_angle a ON a.slug = s.angle
       LEFT JOIN product_colourway c ON c.product_id = p.id AND c.name = s.finish
      WHERE s.product_slug = ?
      ORDER BY k.position, a.position, coalesce(c.position, 0) LIMIT 1`,
    productSlug
  )[0];
}

function slugify(s: string): string {
  return s.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
}
