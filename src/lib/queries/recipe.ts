import { all } from "@/lib/db";

export type Recipe = {
  id: number;
  name: string;
  description: string | null;
  prep_minutes: number | null;
  cook_minutes: number | null;
  total_minutes: number | null;
  yield_qty: string | null;
  yield_label: string | null;
  cuisine: string | null;
  meal_category: string | null;
  calories: string | null;
  /** The card's '### Note'. NULL on cream-puff, the one recipe without one. */
  notes: string | null;
  /** Inline markdown naming the VATTI appliance the method is written for. */
  appliance_md: string | null;
  /** Comma-separated terms for the Recipe node's `keywords`. */
  keywords: string | null;
  /** The card's own picture (recipe.hero_image_id), for its Recipe node; NULL
   *  falls back to the article's cover. */
  hero_url: string | null;
  ingredients: string[];
  steps: string[];
};

/**
 * 0..n per article — 16 of the 26 recipe posts carry real Recipe JSON-LD and the
 * rest are roundups holding several recipes as prose, which is why this hangs
 * off `article` with a position rather than being 1:1. Today every one of the 16
 * has exactly one row; the loop below does not assume that.
 */
export function getRecipes(articleId: number): Recipe[] {
  const rows = all<Omit<Recipe, "ingredients" | "steps">>(
    `SELECT r.id, r.name, r.description, r.prep_minutes, r.cook_minutes, r.total_minutes,
            r.yield_qty, r.yield_label, r.cuisine, r.meal_category, r.calories, r.notes,
            r.appliance_md, r.keywords, i.url AS hero_url
       FROM recipe r LEFT JOIN image i ON i.id = r.hero_image_id
      WHERE r.article_id = ? ORDER BY r.position`,
    articleId
  );
  if (rows.length === 0) return [];

  const holes = rows.map(() => "?").join(",");
  const ids = rows.map((r) => r.id);
  const ingredients = all<{ recipe_id: number; text: string }>(
    `SELECT recipe_id, text FROM recipe_ingredient
      WHERE recipe_id IN (${holes}) ORDER BY position`,
    ...ids
  );
  const steps = all<{ recipe_id: number; text: string }>(
    `SELECT recipe_id, text FROM recipe_step
      WHERE recipe_id IN (${holes}) ORDER BY position`,
    ...ids
  );

  return rows.map((r) => ({
    ...r,
    ingredients: ingredients.filter((x) => x.recipe_id === r.id).map((x) => x.text),
    steps: steps.filter((x) => x.recipe_id === r.id).map((x) => x.text),
  }));
}
