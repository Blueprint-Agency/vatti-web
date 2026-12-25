// The kitchen visualiser's hob view: one empty counter, every hob, all four
// kitchens. Called by scripts/visualiser-import.mjs for the "Hob view" folder.
//
// The delivery folder holds Higgsfield renders (GPT Image 2.6, 2k, 16:9), all
// made from ONE picture, the empty Modern Grey counter:
//
//   Hob view/room.png            the counter with no hob (the master)
//   Hob view/room beige.png      the master with only the drawer fronts changed,
//   Hob view/room brown.png        one per other kitchen
//   Hob view/room walnut.png
//   Hob view/c720s hob.png       the master with one hob built in, one per model
//   Hob view/c836g ag grey hob.png
//
// Every hob is rendered once, into the Modern Grey master, and carried from
// there into every kitchen. So the counter, its props and the hob are the same
// pixels in all four kitchens, and only the drawer fronts change: the same
// promise the front and side views keep.
//
//   room    the master above the counter's front edge, the variant's drawer
//           fronts below it (EDGE_Y), blended over a few rows. The generator
//           keeps the counter edge on the same row when it repaints the drawers;
//           a variant whose edge moved shows as a step at that row.
//   hob     where the hob render differs from the master is the hob and its
//           shadow. A hob is convex from this camera, so the outline is the
//           convex hull of what differs (its steel or glass edge can match the
//           quartz in places), grown for the contact shadow and feathered. The
//           edit also shifts the counter's tone a few levels; that shift,
//           measured in a ring just outside the outline, is taken out of the
//           patch so it sits in the target room without a halo.
//   scale   the generator does not hold scale from hob to hob (a 75 cm hob came
//           out wider than a 78 cm one), so each hob is resized about its centre
//           to PX_PER_MM of its published width (product_dimension, metric
//           'width'). The camera is a long lens looking down, so a small uniform
//           resize on the counter plane is close enough to true.
import sharp from "sharp";

import { rgb } from "./visualiser-fix.mjs";

/** The counter's front edge in the master, and the rows the join blends over. */
const EDGE_Y = 1250;
const EDGE_FEATHER = 3;

/** Hob width on screen: 2.0 px per mm, the median of the first eleven renders. */
export const PX_PER_MM = 2.0;

/** Where a hob can be: the middle of the frame, clear of the props at the edges. */
const SEARCH = { x0: 0.12, x1: 0.88, y0: 0.08, y1: 0.82 };

/** The master's counter and props above the edge, the variant's drawers below. */
export function joinDrawers(master, variant) {
  const { W, H } = master;
  if (variant.W !== W || variant.H !== H) throw new Error(`room variant is ${variant.W}x${variant.H}, master ${W}x${H}`);
  const out = Buffer.from(master.data);
  for (let y = EDGE_Y - EDGE_FEATHER; y < H; y++) {
    const t = Math.min(1, (y - (EDGE_Y - EDGE_FEATHER)) / (2 * EDGE_FEATHER));
    for (let i = y * W * 3; i < (y + 1) * W * 3; i++) out[i] = Math.round(master.data[i] * (1 - t) + variant.data[i] * t);
  }
  return { data: out, W, H };
}

/**
 * Every kitchen's room: kitchen slug -> picture. `rooms` maps a slug to its
 * file, the master's first, and each other file is the master with only the
 * drawer fronts changed. `whole` maps a slug to a room used as it stands: the
 * L kitchens, whose backsplash changes too. Those are edits of the master that
 * keep its counter (within a few levels, its front edge within a few rows), so
 * a hob carried from the master sits on them the same way.
 */
export async function hobRooms(dir, rooms, whole = {}) {
  const [masterSlug, masterFile] = Object.entries(rooms)[0];
  const master = await rgb(`${dir}/${masterFile}`);
  const out = { [masterSlug]: master };
  for (const [slug, file] of Object.entries(rooms).slice(1)) out[slug] = joinDrawers(master, await rgb(`${dir}/${file}`));
  for (const [slug, file] of Object.entries(whole)) {
    const img = await rgb(`${dir}/${file}`);
    if (img.W !== master.W || img.H !== master.H) throw new Error(`${file} is ${img.W}x${img.H}, master ${master.W}x${master.H}`);
    out[slug] = img;
  }
  return { master, rooms: out };
}

/** A one-channel float mask blurred by sigma, back as floats 0..1. */
export async function blur(mask, W, H, sigma) {
  const b = Buffer.alloc(W * H);
  for (let i = 0; i < W * H; i++) b[i] = Math.round(Math.min(1, mask[i]) * 255);
  // toColourspace + extractChannel: sharp hands back three channels from a
  // blurred one-channel raw buffer otherwise.
  const o = await sharp(b, { raw: { width: W, height: H, channels: 1 } })
    .blur(sigma)
    .toColourspace("b-w")
    .extractChannel(0)
    .raw()
    .toBuffer();
  const r = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) r[i] = o[i] / 255;
  return r;
}

/**
 * The hob's outline in `hob` (a render of the master with one hob added): a
 * filled convex hull, its grown and feathered alpha, and its box.
 */
export async function hobOutline(master, hob) {
  const { W, H } = master;
  if (hob.W !== W || hob.H !== H) throw new Error(`hob render is ${hob.W}x${hob.H}, master ${W}x${H}`);
  const [m2, h2] = await Promise.all(
    [master, hob].map((i) => sharp(i.data, { raw: { width: W, height: H, channels: 3 } }).blur(2).raw().toBuffer())
  );
  const bin = new Float32Array(W * H);
  for (let y = Math.round(H * SEARCH.y0); y < H * SEARCH.y1; y++)
    for (let x = Math.round(W * SEARCH.x0); x < W * SEARCH.x1; x++) {
      const i = y * W + x;
      const d = (Math.abs(m2[i * 3] - h2[i * 3]) + Math.abs(m2[i * 3 + 1] - h2[i * 3 + 1]) + Math.abs(m2[i * 3 + 2] - h2[i * 3 + 2])) / 3;
      bin[i] = d > 22 ? 1 : 0;
    }
  // Drop specks: keep a pixel only where most of its neighbourhood differs.
  const dens = await blur(bin, W, H, 6);
  const pts = [];
  for (let y = 0; y < H; y++) {
    let l = -1, r = -1;
    for (let x = 0; x < W; x++) if (dens[y * W + x] > 0.5) { if (l < 0) l = x; r = x; }
    if (l >= 0) pts.push([l, y], [r, y]);
  }
  if (pts.length < 200) throw new Error("no hob found: the render matches the master room");
  const hull = convexHull(pts);
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}"><rect width="100%" height="100%" fill="black"/><polygon fill="white" points="${hull.map((p) => p.join(",")).join(" ")}"/></svg>`;
  const poly = await sharp(Buffer.from(svg)).toColourspace("b-w").extractChannel(0).raw().toBuffer();
  const fill = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) fill[i] = poly[i] > 127 ? 1 : 0;
  // Grow ~14 px for the contact shadow, then feather 5 px.
  const g = await blur(fill, W, H, 7);
  const grown = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) grown[i] = g[i] > 0.08 ? 1 : 0;
  const alpha = await blur(grown, W, H, 5);
  const xs = hull.map((p) => p[0]), ys = hull.map((p) => p[1]);
  const box = { x0: Math.min(...xs), x1: Math.max(...xs), y0: Math.min(...ys), y1: Math.max(...ys) };
  return { grown, alpha, box };
}

/**
 * `target` with the hob from `hob` laid in, resized to `widthMm` at PX_PER_MM.
 * `master` is the room `hob` was rendered from.
 */
export async function patchHob({ master, hob, target, widthMm }) {
  const { W, H } = master;
  const { grown, alpha, box } = await hobOutline(master, hob);

  // The edit's tone shift, from a ring just outside the outline.
  const ring = await blur(grown, W, H, 25);
  const shift = [0, 0, 0];
  let n = 0;
  for (let i = 0; i < W * H; i++)
    if (ring[i] > 0.05 && grown[i] === 0) {
      for (let k = 0; k < 3; k++) shift[k] += hob.data[i * 3 + k] - master.data[i * 3 + k];
      n++;
    }
  for (let k = 0; k < 3; k++) shift[k] /= n;

  // The patch as RGBA, cropped to the outline with room for the feather.
  const pad = 40;
  const cx0 = Math.max(0, box.x0 - pad), cy0 = Math.max(0, box.y0 - pad);
  const cw = Math.min(W, box.x1 + pad) - cx0, ch = Math.min(H, box.y1 + pad) - cy0;
  const rgba = Buffer.alloc(cw * ch * 4);
  for (let y = 0; y < ch; y++)
    for (let x = 0; x < cw; x++) {
      const i = (cy0 + y) * W + cx0 + x, o = (y * cw + x) * 4;
      for (let k = 0; k < 3; k++) rgba[o + k] = Math.max(0, Math.min(255, Math.round(hob.data[i * 3 + k] - shift[k])));
      rgba[o + 3] = Math.round(alpha[i] * 255);
    }

  // Resize about the hob's centre so its width is true to the others'.
  const scale = (widthMm * PX_PER_MM) / (box.x1 - box.x0);
  const sw = Math.round(cw * scale), sh = Math.round(ch * scale);
  const cx = (box.x0 + box.x1) / 2, cy = (box.y0 + box.y1) / 2;
  const left = Math.round(cx - (cx - cx0) * scale), top = Math.round(cy - (cy - cy0) * scale);
  if (left < 0 || top < 0 || left + sw > W || top + sh > H) throw new Error(`hob at ${scale.toFixed(3)}x leaves the frame`);
  const scaled = await sharp(rgba, { raw: { width: cw, height: ch, channels: 4 } }).resize(sw, sh, { kernel: "lanczos3" }).raw().toBuffer();

  const out = Buffer.from(target.data);
  for (let y = 0; y < sh; y++)
    for (let x = 0; x < sw; x++) {
      const s = (y * sw + x) * 4, a = scaled[s + 3] / 255;
      if (!a) continue;
      const d = ((top + y) * W + left + x) * 3;
      for (let k = 0; k < 3; k++) out[d + k] = Math.round(out[d + k] * (1 - a) + scaled[s + k] * a);
    }
  const note = `scale ${scale.toFixed(3)}, tone shift ${shift.map((v) => v.toFixed(1)).join("/")}`;
  return { data: out, note };
}

/** Monotone-chain convex hull of [x, y] points. */
export function convexHull(points) {
  const p = points.slice().sort((a, b) => a[0] - b[0] || a[1] - b[1]);
  const cross = (o, a, b) => (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]);
  const lo = [], hi = [];
  for (const q of p) {
    while (lo.length >= 2 && cross(lo[lo.length - 2], lo[lo.length - 1], q) <= 0) lo.pop();
    lo.push(q);
  }
  for (const q of p.reverse()) {
    while (hi.length >= 2 && cross(hi[hi.length - 2], hi[hi.length - 1], q) <= 0) hi.pop();
    hi.push(q);
  }
  return lo.slice(0, -1).concat(hi.slice(0, -1));
}
