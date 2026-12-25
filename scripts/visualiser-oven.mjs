// The kitchen visualiser's oven views: the tall oven column, three cameras,
// every combi oven, every kitchen. Called by scripts/visualiser-import.mjs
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
// The L kitchens' rooms ("room front sage.png" and the rest) keep the master's
// column where it is and change what is around it. A left-L kitchen's column is
// at the other end of its run, so its rooms are stored flipped and the oven is
// carried across by mirrorOven, below.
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
  return { data: out, note, alpha };
}

/** The room flipped left to right, as an image like `rgb` returns. */
export function flop(img) {
  const { W, H, data } = img, out = Buffer.alloc(data.length);
  for (let y = 0; y < H; y++)
    for (let x = 0; x < W; x++) {
      const s = (y * W + x) * 3, d = (y * W + (W - 1 - x)) * 3;
      out[d] = data[s]; out[d + 1] = data[s + 1]; out[d + 2] = data[s + 2];
    }
  return { W, H, data: out };
}

/** The 3x3 homography (row-major, h33 = 1) taking each of four points to its partner. */
function homography(from, to) {
  const A = [], b = [];
  for (let i = 0; i < 4; i++) {
    const [x, y] = from[i], [u, v] = to[i];
    A.push([x, y, 1, 0, 0, 0, -u * x, -u * y]); b.push(u);
    A.push([0, 0, 0, x, y, 1, -v * x, -v * y]); b.push(v);
  }
  for (let c = 0; c < 8; c++) {
    let p = c;
    for (let r = c + 1; r < 8; r++) if (Math.abs(A[r][c]) > Math.abs(A[p][c])) p = r;
    [A[c], A[p]] = [A[p], A[c]]; [b[c], b[p]] = [b[p], b[c]];
    for (let r = 0; r < 8; r++) {
      if (r === c) continue;
      const f = A[r][c] / A[c][c];
      for (let k = c; k < 8; k++) A[r][k] -= f * A[c][k];
      b[r] -= f * b[c];
    }
  }
  return [...b.map((v, i) => v / A[i][i]), 1];
}

/**
 * A left-L kitchen's oven views are the right-L layout mirrored: its room is a
 * flipped edit, and `virtual`, the room flipped back, puts the column where the
 * master has it, so patchOven works on it as on any room. Flipping the result
 * would mirror the oven's display and lettering, so the patched oven is carried
 * into `room` instead through the homography that takes the oven front's four
 * corners to where the flipped room has them, each corner keeping its own: the
 * front as seen from the mirrored side, reading the right way. In the straight-on
 * views that is close to a sideways move. `patched` is patchOven's output on
 * `virtual` and `alpha` its outline. Only the oven (and an open door) is carried
 * as pixels. An open door's shadow travels as the darkening it made, flipped
 * like the room was, so it falls on the same surfaces as in `virtual`.
 */
export async function mirrorOven({ patched, virtual, room, opening, alpha }) {
  const { W, H } = room;
  const m = alpha;
  const changed = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) {
    const d = Math.abs(patched[i * 3] - virtual.data[i * 3]) + Math.abs(patched[i * 3 + 1] - virtual.data[i * 3 + 1]) + Math.abs(patched[i * 3 + 2] - virtual.data[i * 3 + 2]);
    changed[i] = m[i] > 0 || d > 2 ? 1 : 0;
  }
  const hull = opening.hull;
  const pick = (f) => hull.reduce((a, p) => (f(p) > f(a) ? p : a));
  const TL = pick(([x, y]) => -x - y), TR = pick(([x, y]) => x - y), BR = pick(([x, y]) => x + y), BL = pick(([x, y]) => -x + y);
  const flip = ([x, y]) => [W - 1 - x, y];
  // room point -> virtual point: the corners' partners, the left and right swapped
  const h = homography([flip(TR), flip(TL), flip(BL), flip(BR)], [TL, TR, BR, BL]);
  let x0 = W, x1 = 0, y0 = H, y1 = 0;
  for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) if (changed[y * W + x]) {
    const X = W - 1 - x;
    if (X < x0) x0 = X; if (X > x1) x1 = X; if (y < y0) y0 = y; if (y > y1) y1 = y;
  }
  const pad = 40;
  const out = Buffer.from(room.data);
  const at = (buf, ch, sx, sy, k) => {
    const xa = Math.floor(sx), ya = Math.floor(sy), fx = sx - xa, fy = sy - ya;
    const g = (xx, yy) => buf[(Math.min(H - 1, Math.max(0, yy)) * W + Math.min(W - 1, Math.max(0, xx))) * ch + k];
    return g(xa, ya) * (1 - fx) * (1 - fy) + g(xa + 1, ya) * fx * (1 - fy) + g(xa, ya + 1) * (1 - fx) * fy + g(xa + 1, ya + 1) * fx * fy;
  };
  for (let y = Math.max(0, y0 - pad); y < Math.min(H, y1 + pad); y++)
    for (let x = Math.max(0, x0 - pad); x < Math.min(W, x1 + pad); x++) {
      const w = h[6] * x + h[7] * y + 1, sx = (h[0] * x + h[1] * y + h[2]) / w, sy = (h[3] * x + h[4] * y + h[5]) / w;
      if (sx < 0 || sy < 0 || sx > W - 2 || sy > H - 2) continue;
      const a = at(m, 1, sx, sy, 0), o = (y * W + x) * 3, f = (y * W + W - 1 - x) * 3;
      for (let k = 0; k < 3; k++) {
        const shade = out[o + k] * Math.max(0.5, Math.min(1.25, (patched[f + k] + 4) / (virtual.data[f + k] + 4)));
        out[o + k] = Math.max(0, Math.min(255, Math.round(shade * (1 - a) + at(patched, 3, sx, sy, k) * a)));
      }
    }
  return out;
}
