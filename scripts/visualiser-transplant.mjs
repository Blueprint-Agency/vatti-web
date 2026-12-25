// Carry a hood, pixel for pixel, from an existing kitchen render into an L-kitchen room.
//
//   node scripts/visualiser-transplant.mjs <source folder>/jobs/*.json
//
// The L kitchens (sage-l-shape, cream-l-shape) are different rooms from the four that share
// one layout, so their hoods are not rendered again: each one is cut from its Modern Grey
// render (the picture the visualiser already shows) and laid into the L room's empty wall,
// so every hood keeps the exact outline, panels, display and logo it has everywhere else.
//
// A job is JSON: { src, empty, box:[x0,x1,y0,y1] (fractions, in src), room, out,
//   anchor:{ srcTop, srcCx, top, cx, scale, shear?, line?, lineSlope?, clip? },
//   mirror?, tint?:[r,g,b], shadow?:{dx,dy,blur,k,contact}, cutout?:{ file, at, cols,
//   trim?, hull?, add?, matte?, ghost?, bottom?, median?, fill?, cut? } }.
// `src` paths under old-media/ resolve against the repo; every other path resolves against
// the source folder (the jobs folder's parent), which lives in the render delivery as
// "L kitchen source", so `out` writes straight into its import folders.
//
// hood   = where src differs strongly from empty (its own empty-wall render), holes filled,
//          or the AI background-removed cut-out where one exists;
// shadow = src/empty brightness ratio in a band around the hood, carried as a ratio so it
//          darkens the L room's own wall rather than pasting the grey kitchen's wall; or a
//          soft synthetic shadow from the hood's own outline (`shadow`).
// Both are scaled about the hood's top-centre and placed at the L room's hob centre and
// cabinet line, so every hood keeps the size and shape it has in the other kitchens.
import { readFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import sharp from "sharp";
import { blur, convexHull } from "./visualiser-hob.mjs";

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), "..");
if (process.argv.length < 3) {
  console.error("usage: node scripts/visualiser-transplant.mjs <jobs/*.json>");
  process.exit(1);
}
for (const jf of process.argv.slice(2)) await run(jf);

async function run(jobFile) {
const base = resolve(dirname(resolve(jobFile)), "..");
const at = (p) => resolve(p.startsWith("old-media/") ? ROOT : base, p);
const job = JSON.parse(readFileSync(jobFile, "utf8"));
for (const k of ["src", "empty", "room", "out"]) job[k] = at(job[k]);
if (job.cutout) job.cutout.file = at(job.cutout.file);
const load = async (f, flop) => {
  let p = sharp(f).removeAlpha();
  if (flop) p = p.flop();
  const { data, info } = await p.raw().toBuffer({ resolveWithObject: true });
  return { data, W: info.width, H: info.height };
};
const src = await load(job.src, job.mirror), emp = await load(job.empty, job.mirror), room = await load(job.room);
const { W, H } = src;
const lum = (d, i) => 0.3 * d[i * 3] + 0.59 * d[i * 3 + 1] + 0.11 * d[i * 3 + 2];

// best shift of the empty render onto the source, outside the box
let [bx0, bx1, by0, by1] = job.box;
if (job.mirror) [bx0, bx1] = [1 - bx1, 1 - bx0];
let best = Infinity, sh = [0, 0];
for (let dy = -8; dy <= 8; dy++)
  for (let dx = -8; dx <= 8; dx++) {
    let s = 0;
    for (let y = Math.round(H * Math.max(0.02, by0 - 0.12)); y < H * Math.min(0.98, by1 + 0.1); y += 4)
      for (let x = Math.round(W * Math.max(0.02, bx0 - 0.1)); x < W * Math.min(0.98, bx1 + 0.1); x += 4) {
        if (x > bx0 * W && x < bx1 * W && y > by0 * H && y < by1 * H) continue;
        s += Math.abs(lum(src.data, y * W + x) - lum(emp.data, (y + dy) * W + x + dx));
      }
    if (s < best) (best = s), (sh = [dx, dy]);
  }
const E = Buffer.alloc(W * H * 3);
for (let y = 0; y < H; y++)
  for (let x = 0; x < W; x++) {
    const sx = Math.min(W - 1, Math.max(0, x + sh[0])), sy = Math.min(H - 1, Math.max(0, y + sh[1]));
    for (let k = 0; k < 3; k++) E[(y * W + x) * 3 + k] = emp.data[(sy * W + sx) * 3 + k];
  }

const [a2, b2] = await Promise.all([src.data, E].map((d) => sharp(d, { raw: { width: W, height: H, channels: 3 } }).blur(1.5).raw().toBuffer()));
const bin = new Float32Array(W * H);
const X0 = Math.round(W * bx0), X1 = Math.round(W * bx1), Y0 = Math.round(H * by0), Y1 = Math.round(H * by1);
for (let y = Y0; y < Y1; y++)
  for (let x = X0; x < X1; x++) {
    const i = y * W + x;
    const d = (Math.abs(a2[i * 3] - b2[i * 3]) + Math.abs(a2[i * 3 + 1] - b2[i * 3 + 1]) + Math.abs(a2[i * 3 + 2] - b2[i * 3 + 2])) / 3;
    bin[i] = d > (job.thresh ?? 18) ? 1 : 0;
  }
// outline: convex hull of the strong differences (row extents), so steel that happens to
// match the wall's tone is not lost; then any wall caught inside a curved profile (it matches
// the empty render closely and reaches the hull's edge) is flooded back out.
const dn = await blur(bin, W, H, 4);
const pts = [];
for (let y = 0; y < H; y++) {
  let l = -1, r = -1;
  for (let x = 0; x < W; x++) if (dn[y * W + x] > 0.5) { if (l < 0) l = x; r = x; }
  if (l >= 0) pts.push([l, y], [r, y]);
}
const hull = convexHull(pts);
const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}"><rect width="100%" height="100%" fill="black"/><polygon fill="white" points="${hull.map((p) => p.join(",")).join(" ")}"/></svg>`;
const poly = await sharp(Buffer.from(svg)).toColourspace("b-w").extractChannel(0).raw().toBuffer();
const wallLike = new Uint8Array(W * H);
const wt = job.wall ?? 14;
for (let i = 0; i < W * H; i++) {
  const d = (Math.abs(a2[i * 3] - b2[i * 3]) + Math.abs(a2[i * 3 + 1] - b2[i * 3 + 1]) + Math.abs(a2[i * 3 + 2] - b2[i * 3 + 2])) / 3;
  // wall: matches the empty render, or is the empty render's colour only darker (a shadow)
  const se = a2[i * 3] + a2[i * 3 + 1] + a2[i * 3 + 2] + 1, ee = b2[i * 3] + b2[i * 3 + 1] + b2[i * 3 + 2] + 1;
  let cd = 0;
  for (let k = 0; k < 3; k++) cd = Math.max(cd, Math.abs(a2[i * 3 + k] / se - b2[i * 3 + k] / ee));
  const shade = se / ee;
  wallLike[i] = d < wt || (cd < (job.chroma ?? 0.011) && shade < 1.02 && shade > 0.35) ? 1 : 0;
}
const outside = new Uint8Array(W * H), stack = [];
for (let i = 0; i < W * H; i++) if (poly[i] <= 127) outside[i] = 1;
for (let i = 0; i < W * H; i++) if (outside[i]) { const x = i % W; if ((x > 0 && !outside[i - 1]) || (x < W - 1 && !outside[i + 1]) || (i >= W && !outside[i - W]) || (i < W * (H - 1) && !outside[i + W])) stack.push(i); }
const flood = new Uint8Array(W * H);
while (stack.length) {
  const i = stack.pop();
  for (const j of [i - 1, i + 1, i - W, i + W]) {
    if (j < 0 || j >= W * H || outside[j] || flood[j] || !wallLike[j]) continue;
    flood[j] = 1; stack.push(j);
  }
}
// keep only wide flooded regions (thin leaks along an edge are not wall)
const fl = new Float32Array(W * H);
for (let i = 0; i < W * H; i++) fl[i] = flood[i];
const flb = await blur(fl, W, H, job.leak ?? 6);
let hard = new Float32Array(W * H);
for (let i = 0; i < W * H; i++) hard[i] = !outside[i] && !(flood[i] && flb[i] > 0.6) ? 1 : 0;
// open: drop ragged strips of shadowed wall thinner than ~2*open px along the hood's edge
{
  const r = job.open ?? 7;
  const e = await blur(hard, W, H, r);
  const er = new Float32Array(W * H);
  for (let i = 0; i < W * H; i++) er[i] = e[i] > 0.93 ? 1 : 0;
  const d = await blur(er, W, H, r);
  for (let i = 0; i < W * H; i++) hard[i] = hard[i] && d[i] > 0.07 ? 1 : 0;
}
// erode a few px so no sliver of the source wall rides along, then feather 1px
const dens = await blur(hard, W, H, job.erode ?? 2.5);
const core = new Float32Array(W * H);
for (let i = 0; i < W * H; i++) core[i] = dens[i] > 0.9 ? 1 : 0;
let alpha = await blur(core, W, H, 0.9);
// cut-out: when an AI background-removed crop of the hood exists, its alpha is the hood's
// outline (exact, steel that matches the wall included). Trimmed to the hood's own columns,
// so a sliver of the source kitchen's cabinet caught at the crop's top edge does not ride along.
if (job.cutout) {
  const c = job.cutout;
  const { data: ca, info: ci } = await sharp(c.file).ensureAlpha().extractChannel(3).raw().toBuffer({ resolveWithObject: true });
  const [cl, cr] = c.cols ?? [0, 1];
  alpha = new Float32Array(W * H);
  hard = new Float32Array(W * H);
  for (let y = 0; y < ci.height; y++)
    for (let x = 0; x < ci.width; x++) {
      const X = x + c.at[0], Y = y + c.at[1];
      if (X < 0 || Y < 0 || X >= W || Y >= H || X < cl * W || X > cr * W) continue;
      const v = Math.min(1, Math.max(0, (ca[y * ci.width + x] / 255 - 0.2) / 0.75));
      alpha[Y * W + X] = v;
      hard[Y * W + X] = v > 0.5 ? 1 : 0;
    }
  for (let pass = 0; pass < (c.trim ?? 1); pass++) {
    const t = Float32Array.from(alpha);
    for (let y = 1; y < H - 1; y++)
      for (let x = 1; x < W - 1; x++) {
        const i = y * W + x;
        if (!t[i]) continue;
        alpha[i] = Math.min(t[i], t[i - 1], t[i + 1], t[i - W], t[i + W]);
      }
  }
  // smudges the remover kept (the cabinet's shadow at a hood's top corner): drop everything
  // outside the convex hull of the hood's solid body. The body is the opaque cut-out opened by
  // `hull` px, which a thin smudge does not survive; the hull is grown back by the same plus 2.
  if (c.hull) {
    const R0 = c.hull;
    // separable square min/max filter of radius r
    const filt = (a, r, max) => {
      const o1 = new Float32Array(W * H), o2 = new Float32Array(W * H);
      for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
        let v = max ? 0 : 1;
        for (let d = -r; d <= r; d++) { const xx = x + d; const s = xx >= 0 && xx < W ? a[y * W + xx] : 0; v = max ? Math.max(v, s) : Math.min(v, s); }
        o1[y * W + x] = v;
      }
      for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
        let v = max ? 0 : 1;
        for (let d = -r; d <= r; d++) { const yy = y + d; const s = yy >= 0 && yy < H ? o1[yy * W + x] : 0; v = max ? Math.max(v, s) : Math.min(v, s); }
        o2[y * W + x] = v;
      }
      return o2;
    };
    const solid = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) solid[i] = alpha[i] > 0.9 ? 1 : 0;
    const er = filt(solid, R0, false);
    const pts = [];
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) if (er[y * W + x]) pts.push([x, y]);
    const hull = convexHull(pts);
    const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}"><rect width="100%" height="100%" fill="black"/><polygon fill="white" points="${hull.map((p) => p.join(",")).join(" ")}"/></svg>`;
    const pm = await sharp(Buffer.from(svg)).toColourspace("b-w").extractChannel(0).raw().toBuffer();
    const hm = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) hm[i] = pm[i] > 127 ? 1 : 0;
    const keep = filt(hm, R0 + 2, true);
    let n = 0;
    for (let i = 0; i < W * H; i++) if (!keep[i] && alpha[i] > 0) { alpha[i] = 0; hard[i] = 0; n++; }
    console.log("hull dropped px", n);
  }
  // parts the remover dropped (a dark mounting box under the cabinet): exact outlines traced
  // from the source, in crop coordinates
  if (c.add) {
    const polys = c.add.map((pts) => `<polygon fill="white" points="${pts.map(([x, y]) => `${x + c.at[0]},${y + c.at[1]}`).join(" ")}"/>`).join("");
    const pm = await sharp(Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}"><rect width="100%" height="100%" fill="black"/>${polys}</svg>`)).toColourspace("b-w").extractChannel(0).raw().toBuffer();
    for (let i = 0; i < W * H; i++) if (pm[i]) { alpha[i] = Math.max(alpha[i], pm[i] / 255); if (pm[i] > 127) hard[i] = 1; }
  }
  // crisp edge for dark hoods: within a few px of the outline, take the coverage from how far
  // each pixel sits between the wall (empty render) and the hood's own nearby colour. The
  // remover's edge is soft and rounds corners; this follows the real edge in the source.
  if (c.matte !== false) {
    const core = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) core[i] = alpha[i] > 0.97 ? 1 : 0;
    const ls = new Float32Array(W * H), lc = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) { ls[i] = lum(src.data, i) * core[i]; }
    const [bs, bc, near] = await Promise.all([blur(ls, W, H, 6), blur(core, W, H, 6), blur(hard, W, H, 3)]);
    let n = 0;
    for (let i = 0; i < W * H; i++) {
      if (near[i] < 0.02 || near[i] > 0.98 || bc[i] < 0.05) continue;
      const lh = bs[i] / bc[i], le = lum(E, i), l = lum(src.data, i);
      if (le - lh < 45) continue; // hood not clearly darker than the wall here: keep the cut-out
      alpha[i] = Math.min(1, Math.max(0, (le - l) / (le - lh)));
      hard[i] = alpha[i] > 0.5 ? 1 : 0; n++;
    }
    console.log("matted edge px", n);
  }
  // ghost: a semi-transparent strip of the source's wall the remover kept beside a dark hood.
  // Wherever the cut-out is not opaque and the pixel is as light as the wall behind it, it is
  // wall, not hood: its coverage cannot exceed how far it sits from the wall toward the hood.
  if (c.ghost) {
    const core = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) core[i] = alpha[i] > 0.97 ? 1 : 0;
    const ls = new Float32Array(W * H);
    for (let i = 0; i < W * H; i++) ls[i] = lum(src.data, i) * core[i];
    const [bs, bc] = await Promise.all([blur(ls, W, H, c.ghost), blur(core, W, H, c.ghost)]);
    let n = 0;
    for (let i = 0; i < W * H; i++) {
      if (!(alpha[i] > 0 && alpha[i] < 0.98) || bc[i] < 0.002) continue;
      const lh = bs[i] / bc[i], le = lum(E, i), l = lum(src.data, i);
      if (le - lh < 45) continue;
      const m = Math.min(1, Math.max(0, (le - l) / (le - lh)));
      if (m < alpha[i]) { alpha[i] = m; hard[i] = m > 0.5 ? 1 : 0; n++; }
    }
    console.log("ghost px", n);
  }
  // nothing hangs below a hood's solid bottom edge: the remover's soft fringe there carries
  // the source's wall, which shows as a pale band on the new backsplash
  // With `median`, a column's bottom is the median over that many columns around it, so a
  // narrow speck of the source's under-lip shadow that the remover kept solid is cut too.
  if (c.bottom != null) {
    let n = 0;
    const yb = new Int32Array(W).fill(-1);
    for (let x = 0; x < W; x++)
      for (let y = H - 1; y >= 0; y--) if (alpha[y * W + x] > 0.9) { yb[x] = y; break; }
    const edge = Int32Array.from(yb);
    if (c.median) {
      const r = c.median >> 1;
      for (let x = 0; x < W; x++) {
        if (yb[x] < 0) continue;
        const win = [];
        for (let d = -r; d <= r; d++) if (x + d >= 0 && x + d < W && yb[x + d] >= 0) win.push(yb[x + d]);
        win.sort((p, q) => p - q);
        edge[x] = Math.min(yb[x], win[win.length >> 1]);
      }
    }
    // Where the specks run along most of the lip (the thin dark strip under it, kept only in
    // pieces), the median cannot tell them from the edge: trace the lip line instead, as a
    // `fill` band down to it and a `cut` below it.
    for (let x = 0; x < W; x++) {
      if (edge[x] < 0) continue;
      for (let y = edge[x] + 1 + c.bottom; y < H; y++) { const i = y * W + x; if (alpha[i] > 0) { alpha[i] = 0; hard[i] = 0; n++; } }
    }
    console.log("below-bottom px", n);
  }
  // traced outline corrections, in crop coordinates: inside `fill` the hood is solid, inside
  // `cut` it is wall. For an end where the remover could not tell a side panel from the wall.
  for (const [key, val] of [["fill", 1], ["cut", 0]]) {
    if (!c[key]) continue;
    const polys = c[key].map((pts) => `<polygon fill="white" points="${pts.map(([x, y]) => `${x + c.at[0]},${y + c.at[1]}`).join(" ")}"/>`).join("");
    const pm = await sharp(Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}"><rect width="100%" height="100%" fill="black"/>${polys}</svg>`)).toColourspace("b-w").extractChannel(0).raw().toBuffer();
    for (let i = 0; i < W * H; i++) if (pm[i]) {
      const t = pm[i] / 255;
      alpha[i] = val ? Math.max(alpha[i], t) : alpha[i] * (1 - t);
      hard[i] = alpha[i] > 0.5 ? 1 : 0;
    }
  }
}
let mx0 = W, mx1 = 0, my0 = H, my1 = 0;
for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) if (alpha[y * W + x] > 0.5) { if (x < mx0) mx0 = x; if (x > mx1) mx1 = x; if (y < my0) my0 = y; if (y > my1) my1 = y; }

// shadow ratio around the hood
const near = await blur(hard, W, H, 45);
const ratio = new Float32Array(W * H).fill(1);
for (let i = 0; i < W * H; i++) if (near[i] > 0.02 && alpha[i] < 1) {
  const e = lum(E, i), s = lum(src.data, i);
  ratio[i] = e > 8 ? Math.min(1.0, Math.max(0.5, s / e)) : 1;
}
// smooth the ratio (as a 0..255 image around 1.0)
const rb = Buffer.alloc(W * H);
for (let i = 0; i < W * H; i++) rb[i] = Math.round(Math.min(255, ratio[i] * 200));
const rs = await sharp(rb, { raw: { width: W, height: H, channels: 1 } }).blur(5).toColourspace("b-w").extractChannel(0).raw().toBuffer();
const fade = await blur(hard, W, H, 30);
let synth = null;
if (job.shadow) {
  const sd = job.shadow, sh2 = new Float32Array(W * H);
  const shift = (dx, dy) => { const o = new Float32Array(W * H); for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) { const X = x - dx, Y = y - dy; if (X >= 0 && Y >= 0 && X < W && Y < H) o[y * W + x] = hard[Y * W + X]; } return o; };
  const soft = await blur(shift(sd.dx ?? 0, sd.dy ?? 14), W, H, sd.blur ?? 28);
  const tight = await blur(shift(0, 3), W, H, 5);
  for (let i = 0; i < W * H; i++) sh2[i] = 1 - Math.min(0.6, (sd.k ?? 0.32) * soft[i] + (sd.contact ?? 0.22) * tight[i]);
  synth = sh2;
}

// place: scale about the hood's top-centre in src -> (cx, top) in the room
const a = job.anchor, s = a.scale;
const srcCx = a.srcCx ?? (mx0 + mx1) / 2, srcTop = a.srcTop ?? my0;
const o = Buffer.from(room.data);
const tint = job.tint ?? [1, 1, 1];
const bil = (buf, ch, x, y, k) => {
  const x0 = Math.floor(x), y0 = Math.floor(y), fx = x - x0, fy = y - y0;
  const g = (xx, yy) => buf[(Math.min(H - 1, Math.max(0, yy)) * W + Math.min(W - 1, Math.max(0, xx))) * ch + k];
  return g(x0, y0) * (1 - fx) * (1 - fy) + g(x0 + 1, y0) * fx * (1 - fy) + g(x0, y0 + 1) * (1 - fx) * fy + g(x0 + 1, y0 + 1) * fx * fy;
};
const RW = room.W, RH = room.H;
const pad = 140;
const ox0 = Math.max(0, Math.floor(a.cx + (mx0 - pad - srcCx) * s)), ox1 = Math.min(RW, Math.ceil(a.cx + (mx1 + pad - srcCx) * s));
const oy0 = Math.max(0, Math.floor(a.top + (my0 - pad - srcTop) * s)), oy1 = Math.min(RH, Math.ceil(a.top + (my1 + pad + 80 - srcTop) * s));
const af = new Float32Array(W * H);
for (let i = 0; i < W * H; i++) af[i] = alpha[i];
for (let y = oy0; y < oy1; y++)
  for (let x = ox0; x < ox1; x++) {
    const k = a.shear ?? 0;
    const sx = srcCx + (x - a.cx) / s, sy = srcTop + (y - a.top - k * (x - a.cx)) / s;
    if (sx < 1 || sy < 1 || sx > W - 2 || sy > H - 2) continue;
    const di = (y * RW + x) * 3;
    // shadow first (never above the cabinet line)
    let r;
    if (synth) r = bil(synth, 1, sx, sy, 0);
    else {
      r = bil(rs, 1, sx, sy, 0) / 200;
      const f = bil(fade, 1, sx, sy, 0);
      r = 1 + (r - 1) * Math.min(1, f * 3);
    }
    if (y < (a.line ?? a.top) + (a.lineSlope ?? a.shear ?? 0) * (x - a.cx)) r = 1;
    for (let k = 0; k < 3; k++) o[di + k] = Math.max(0, Math.min(255, Math.round(o[di + k] * r)));
    const lineY = (a.line ?? a.top) + (a.lineSlope ?? a.shear ?? 0) * (x - a.cx) + (a.clip ?? 1);
    const cut = Math.min(1, Math.max(0, y + 0.5 - lineY));
    if (!cut) continue;
    const al = bil(af, 1, sx, sy, 0) * cut;
    if (al <= 0) continue;
    for (let k = 0; k < 3; k++) {
      const v = Math.min(255, bil(src.data, 3, sx, sy, k) * tint[k]);
      o[di + k] = Math.round(o[di + k] * (1 - al) + v * al);
    }
  }
await sharp(o, { raw: { width: RW, height: RH, channels: 3 } }).png().toFile(job.out);
console.log(job.out.split("/").pop(), `shift ${sh}`, `hood ${mx0}-${mx1} x ${my0}-${my1} (w ${mx1 - mx0})`);
}
