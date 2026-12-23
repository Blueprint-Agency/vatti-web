// The kitchen visualiser's oven views: the tall oven column, three cameras,
// every combi oven, all four kitchens. Called by scripts/visualiser-import.mjs
// for the "Oven view" folder.
//
// The delivery folder holds Higgsfield renders (GPT Image 2.6, 2k, 16:9). Each
// closed view has ONE master, the Modern Grey column with the VA06 built in,
// and every other picture of that view is an edit of it:
//
//   Oven view/room front.png          the master, straight on
//   Oven view/room front beige.png    the master with only the cabinet finishes
//   Oven view/room front brown.png      changed, one per other kitchen
//   Oven view/room front walnut.png
//   Oven view/room side.png           the same, for the three-quarter view
//   Oven view/va05 front.png          the master with only the oven replaced
//   Oven view/va06 open.png           a front render with only the door opened
//   Oven view/va05 open.png             (VA05's from its own front render)
//
// The open view has no rooms of its own: it is the straight-on view with the
// door down, so it is built on the front rooms, and closing and opening the door
// changes nothing but the oven.
//
// Every picture is a kitchen's room with one oven laid in, so the column, its
// doors and everything around them are the same pixels whichever oven is
// picked, and only the cabinets change between kitchens: the promise the hood
// and hob views keep.
//
//   opening  where the other oven's render differs from the master, within the
//            view's search box, is the oven front. It is a flat rectangle in
//            perspective, so its outline is the convex hull of what differs.
//            It is not grown: the column's own gaps come from each kitchen's
//            room, and a grown outline would carry charcoal into the oak one.
//   door     an open render adds the door, the lit cavity and the food: where it
//            differs from the master, specks dropped, holes filled, down to the
//            door's front edge (its handle on the VA06). Below that edge the
//            render differs only by the door's shadow on the cabinet door, which
//            is charcoal in the master and would stay charcoal if copied, so it
//            travels as a brightness ratio, smoothed, over each kitchen's own
//            door. The edge row is the owner's file's, given with the file in
//            visualiser-import.mjs: black glass over a shadowed charcoal door is
//            too alike to tell apart by colour.
//   tone     an edit also shifts the whole picture's tone a few levels; that
//            shift, measured in a ring just outside the outline, is taken out
//            of the patch so it sits in the target room without a halo.
import sharp from "sharp";

import { blur, convexHull } from "./visualiser-hob.mjs";
import { rgb } from "./visualiser-fix.mjs";

const THRESHOLD = 22;

/** The rooms of one closed view: kitchen slug -> picture, the master's first. */
export async function ovenRooms(dir, rooms) {
  const out = {};
  for (const [slug, file] of Object.entries(rooms)) out[slug] = await rgb(`${dir}/${file}`);
  const [master] = Object.values(out);
  for (const [slug, img] of Object.entries(out))
    if (img.W !== master.W || img.H !== master.H) throw new Error(`${slug} room is ${img.W}x${img.H}, master ${master.W}x${master.H}`);
  return { master, rooms: out };
}

/** Where `a` and `b` differ inside `box` (fractions of the frame), specks dropped. */
async function differs(a, b, box) {
  const { W, H } = a;
  if (b.W !== W || b.H !== H) throw new Error(`render is ${b.W}x${b.H}, master ${W}x${H}`);
  const [a2, b2] = await Promise.all(
    [a, b].map((i) => sharp(i.data, { raw: { width: W, height: H, channels: 3 } }).blur(2).raw().toBuffer())
  );
  const bin = new Float32Array(W * H);
  for (let y = Math.round(H * box.y0); y < H * box.y1; y++)
    for (let x = Math.round(W * box.x0); x < W * box.x1; x++) {
      const i = y * W + x;
      const d = (Math.abs(a2[i * 3] - b2[i * 3]) + Math.abs(a2[i * 3 + 1] - b2[i * 3 + 1]) + Math.abs(a2[i * 3 + 2] - b2[i * 3 + 2])) / 3;
      bin[i] = d > THRESHOLD ? 1 : 0;
    }
  const dens = await blur(bin, W, H, 6);
  const out = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) out[i] = dens[i] > 0.5 ? 1 : 0;
  return out;
}

/** A filled polygon as a 0/1 mask. */
async function polygon(points, W, H) {
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}"><rect width="100%" height="100%" fill="black"/><polygon fill="white" points="${points.map((p) => p.join(",")).join(" ")}"/></svg>`;
  const poly = await sharp(Buffer.from(svg)).toColourspace("b-w").extractChannel(0).raw().toBuffer();
  const m = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) m[i] = poly[i] > 127 ? 1 : 0;
  return m;
}

/**
 * The oven opening of a view, from the master and a render with another oven
 * in it: the convex hull of where they differ, as a 0/1 mask and its corners.
 */
export async function ovenOpening(master, other, box) {
  const { W, H } = master;
  const d = await differs(master, other, box);
  const pts = [];
  for (let y = 0; y < H; y++) {
    let l = -1, r = -1;
    for (let x = 0; x < W; x++) if (d[y * W + x]) { if (l < 0) l = x; r = x; }
    if (l >= 0) pts.push([l, y], [r, y]);
  }
  if (pts.length < 200) throw new Error("no oven found: the other oven's render matches the master");
  const hull = convexHull(pts);
  return { mask: await polygon(hull, W, H), hull };
}

/** Fill the holes of a 0/1 mask: whatever the outside cannot reach. */
function fillHoles(m, W, H) {
  const seen = new Uint8Array(W * H);
  const stack = [];
  for (let x = 0; x < W; x++) stack.push(x, (H - 1) * W + x);
  for (let y = 0; y < H; y++) stack.push(y * W, y * W + W - 1);
  while (stack.length) {
    const i = stack.pop();
    if (seen[i] || m[i]) continue;
    seen[i] = 1;
    const x = i % W;
    if (x > 0) stack.push(i - 1);
    if (x < W - 1) stack.push(i + 1);
    if (i >= W) stack.push(i - W);
    if (i < W * (H - 1)) stack.push(i + W);
  }
  const out = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) out[i] = m[i] || !seen[i] ? 1 : 0;
  return out;
}

/**
 * `target` (a kitchen's room) with the oven from `product` laid in. `master`
 * is the picture `product` was edited from, `opening` the view's oven opening,
 * and `box` the view's search box. With `open`, the door and whatever else the
 * render added is laid in too, down to row `doorTo`, the door's front edge.
 */
export async function patchOven({ master, product, target, opening, box, doorTo = null }) {
  const { W, H } = master;
  const open = doorTo !== null;
  let mask = opening.mask;
  if (open) {
    const d = await differs(master, product, box);
    // The door, from the opening's bottom edge down to its front edge: the
    // convex hull of what differs there. Its black glass matches the charcoal
    // door it now covers, so only its rim and handle differ, and the hull is
    // what makes it solid. Above the edge the door is not involved, so the
    // hull starts there: lower, it would take in the column beside the oven.
    const bottom = Math.max(...opening.hull.map((p) => p[1]));
    const x0 = Math.min(...opening.hull.map((p) => p[0])), x1 = Math.max(...opening.hull.map((p) => p[0]));
    const reach = Math.round((x1 - x0) * 0.2);
    const pts = [];
    for (let y = bottom - 8; y < doorTo; y++) {
      let l = -1, r = -1;
      for (let x = Math.max(0, x0 - reach); x < Math.min(W, x1 + reach); x++) if (d[y * W + x]) { if (l < 0) l = x; r = x; }
      if (l >= 0) pts.push([l, y], [r, y]);
    }
    const door = pts.length > 2 ? await polygon(convexHull(pts), W, H) : new Float32Array(W * H);
    mask = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) mask[i] = opening.mask[i] || door[i] || (i < W * bottom && d[i]) ? 1 : 0;
    mask = fillHoles(mask, W, H);
  }
  const alpha = await blur(mask, W, H, 1.5);

  // The edit's tone shift, the median difference in a ring around the outline:
  // far enough out to clear an open door's shadow, the median so what is left
  // of it does not count.
  const ring = await blur(mask, W, H, 40);
  const hist = [new Uint32Array(511), new Uint32Array(511), new Uint32Array(511)];
  let n = 0;
  for (let i = 0; i < W * H; i++)
    if (ring[i] > 0.02 && ring[i] < 0.2 && !mask[i]) {
      for (let k = 0; k < 3; k++) hist[k][product.data[i * 3 + k] - master.data[i * 3 + k] + 255]++;
      n++;
    }
  const shift = hist.map((h) => {
    for (let v = 0, c = 0; v < 511; v++) if ((c += h[v]) * 2 >= n) return v - 255;
    return 0;
  });

  // Shadow and lamp light around an open door, as a smoothed brightness ratio.
  const lum = (d, i) => 0.3 * d[i] + 0.59 * d[i + 1] + 0.11 * d[i + 2];
  let band = null, ratio = null;
  if (open) {
    band = await blur(mask, W, H, 80);
    const smooth = async (img, dk) => {
      const l = new Float32Array(W * H);
      for (let i = 0; i < W * H; i++) l[i] = Math.max(0, lum(img.data, i * 3) - dk) / 255;
      return blur(l, W, H, 6);
    };
    const [p, m] = await Promise.all([smooth(product, 0.3 * shift[0] + 0.59 * shift[1] + 0.11 * shift[2]), smooth(master, 0)]);
    ratio = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) ratio[i] = Math.max(0.5, Math.min(1.25, (p[i] + 0.015) / (m[i] + 0.015)));
  }

  const out = Buffer.from(target.data);
  for (let i = 0; i < W * H; i++) {
    const o = i * 3, a = alpha[i];
    if (band && a < 1 && band[i] > 0.01) {
      const r = 1 + (ratio[i] - 1) * Math.min(1, band[i] * 4);
      for (let k = 0; k < 3; k++) out[o + k] = Math.max(0, Math.min(255, Math.round(out[o + k] * r)));
    }
    if (!a) continue;
    for (let k = 0; k < 3; k++) {
      const v = Math.max(0, Math.min(255, product.data[o + k] - shift[k]));
      out[o + k] = Math.round(out[o + k] * (1 - a) + v * a);
    }
  }
  const note = `tone shift ${shift.map((v) => v.toFixed(1)).join("/")}`;
  return { data: out, note };
}
