import type { Metadata } from "next";
import Link from "next/link";

import { KitchenVisualiser } from "@/components/KitchenVisualiser";
import { SiteHeader } from "@/components/SiteHeader";
import { LOCALES, OG_LOCALE, prefix, t, type Locale } from "@/i18n";
import { hreflang, type Editions } from "@/lib/alternates";
import { cdn } from "@/lib/cdn";
import { SITE_ORIGIN } from "@/lib/deployment";
import { getVisualiser } from "@/lib/queries/visualiser";
import { categoryHref } from "@/lib/routes";

/**
 * /kitchen-visualiser/ in every edition. The route files are thin wrappers;
 * this is the page. The tool itself is src/components/KitchenVisualiser.
 *
 * Everything a crawler needs is in the static HTML: the heading, the default
 * render with its alt text, a real link to every model's page and to the hood
 * range, and the WhatsApp link. The controls only change which of those is on
 * screen.
 */

const SEGMENT = "kitchen-visualiser";

/** A 1200x630 crop of the Modern Grey V929 front render, for link previews. */
const OG_IMAGE = cdn("2026/12/kitchen-visualiser/og-kitchen-visualiser.webp");

export function visualiserPath(locale: Locale): string {
  return `${prefix(locale)}/${SEGMENT}/`;
}

/** Built in all three editions at once, so every edition is always present. */
export const VISUALISER_EDITIONS: Editions = Object.fromEntries(LOCALES.map((l) => [l, visualiserPath(l)]));

export function visualiserMetadata(locale: Locale): Metadata {
  const x = t(locale).visualiser;
  const data = getVisualiser(locale);
  const description = x.metaDescription(
    data.models.length,
    data.kitchens.map((k) => k.name)
  );
  const path = visualiserPath(locale);
  return {
    title: { absolute: x.metaTitle },
    description,
    alternates: { canonical: path, languages: hreflang(VISUALISER_EDITIONS) },
    openGraph: {
      title: x.metaTitle,
      description,
      url: path,
      locale: OG_LOCALE[locale],
      images: [{ url: OG_IMAGE, width: 1200, height: 630, alt: x.h1 }],
    },
  };
}

export function VisualiserPage({ locale }: { locale: Locale }) {
  const d = t(locale);
  const x = d.visualiser;
  const data = getVisualiser(locale);
  const hoods = categoryHref(locale, "kitchen-hood-in-malaysia");

  return (
    <>
      <SiteHeader locale={locale} editions={VISUALISER_EDITIONS} />
      {/* Wider than the site's 6xl from xl: the hood rail takes 22rem beside the
          picture, and the picture should not pay for it. */}
      <main id="main" className="mx-auto max-w-6xl px-5 pb-24 pt-10 sm:px-8 sm:pt-14 lg:pt-8 xl:max-w-[88rem]">
        {/* From xl the intro sits beside the heading rather than under it, so
            the picture, the hood rail and the kitchen row all fit a 1440x900
            or 1280x800 window without scrolling. */}
        <div className="xl:flex xl:items-end xl:justify-between xl:gap-12">
          <div className="shrink-0">
            <p className="text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-teal">{x.eyebrow}</p>
            <h1 className="mt-3 max-w-3xl text-3xl font-semibold leading-[1.05] tracking-[-0.035em] sm:text-5xl lg:text-3xl">
              {x.h1}
            </h1>
          </div>
          <div className="xl:max-w-xl">
            <p className="mt-4 max-w-[68ch] text-ink-muted sm:mt-5 sm:text-lg lg:mt-3 lg:text-base xl:mt-0 xl:text-[0.9375rem]">{x.lede}</p>
            <p className="mt-2 max-w-[68ch] text-sm text-ink-muted sm:mt-3 sm:text-base lg:mt-1 xl:text-[0.9375rem]">
              <Link href={hoods} className="text-teal underline-offset-4 hover:underline">
                {x.rangeLink}
              </Link>
            </p>
          </div>
        </div>

        <div className="mt-6">
          <KitchenVisualiser locale={locale} data={data} origin={SITE_ORIGIN} path={visualiserPath(locale)} />
        </div>

        <p className="mt-10 max-w-[68ch] border-t border-line pt-6 text-sm text-ink-muted">{x.note}</p>

        {/* Every model as a plain link, so each product page is reachable from
            here without driving the tool. */}
        <nav aria-labelledby="visualiser-models" className="mt-8">
          <h2
            id="visualiser-models"
            className="text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-ink-muted"
          >
            {x.allModels}
          </h2>
          <ul className="mt-3 flex flex-wrap gap-x-5 gap-y-2 text-sm">
            {data.models.map((m) => (
              <li key={m.id}>
                <Link href={m.href} className="text-ink underline-offset-4 hover:text-teal hover:underline">
                  {m.name}
                </Link>
              </li>
            ))}
          </ul>
        </nav>
      </main>
    </>
  );
}
