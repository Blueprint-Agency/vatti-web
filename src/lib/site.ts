import { cdn } from "@/lib/cdn";

/** The sales line. Every *sales* path on this site ends here — there is no cart
 *  and no checkout, and by the owner's decision no enquiry form either.
 *
 *  One exception, and only one: /vatti-ewarranty/ posts a real form to
 *  /api/ewarranty. A registration carries a serial number, an invoice number
 *  and a photograph of a receipt, which is not something to retype into a chat
 *  window. Nothing else on the site submits anything. */
export const WHATSAPP = "https://wa.me/60123366082";

/**
 * The same line, with `message` already typed into the chat. Nothing is sent:
 * wa.me only fills the composer, and the visitor still presses send inside
 * WhatsApp. Use it wherever the page knows what the enquiry is about, so the
 * sales team reads the model code instead of asking for it.
 */
export function whatsappLink(message: string): string {
  return `${WHATSAPP}?text=${encodeURIComponent(message)}`;
}

/** The "Catalog" menu item. WordPress links the raw /wp-content/ path; that
 *  path 301s to R2 via next.config.ts, but Vercel's firewall currently denies
 *  /wp-content/* before the redirect runs, so link the CDN object directly. */
export const CATALOGUE = cdn("2026/07/Vatti-Catalogue_260718.pdf");

/** The header wordmark, replacing the "VATTI Malaysia" text lockup. */
export const LOGO_URL = cdn("2026/08/vatti-logo-header.webp");

/**
 * How many Google reviews the service has. A dated snapshot of the aggregate
 * the Trustindex widget prints on the live site (read 10 Aug 2026), not a
 * derived count — the widget rotates ten reviews and only four of them are in
 * the `review` table, so counting rows there would understate it by an order
 * of magnitude. Re-read the widget when this is refreshed.
 */
export const GOOGLE_REVIEWS = 67;

/**
 * Article dates. Locale and time zone are pinned rather than left to the host so
 * the static HTML is identical whichever machine runs the build — `published_at`
 * is stored with a +08:00 offset and a Vercel builder runs in UTC.
 */
export function formatDate(iso: string, locale = "en-MY"): string {
  return new Date(iso).toLocaleDateString(locale, {
    day: "numeric",
    month: "long",
    year: "numeric",
    timeZone: "Asia/Kuala_Lumpur",
  });
}

/**
 * The date an article shows: its update when that falls on a later day than
 * its publication, else its publication. Both columns carry a +08:00 offset,
 * so the first ten characters compare as Malaysian calendar dates. Matches
 * the dateModified the Article JSON-LD gives.
 */
export function shownDate(
  publishedAt: string,
  modifiedAt: string | null | undefined
): { iso: string; updated: boolean } {
  return modifiedAt && modifiedAt.slice(0, 10) > publishedAt.slice(0, 10)
    ? { iso: modifiedAt, updated: true }
    : { iso: publishedAt, updated: false };
}
