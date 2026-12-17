// Small repairs to delivered kitchen renders, listed in data/visualiser-fixes.json
// and applied by scripts/visualiser-import.mjs before encoding.
//
//   node scripts/visualiser-fix.mjs "<delivery folder>"     before/after crops of every fix
//
// The renders are generated one model at a time, and now and then the generator
// changes something that is not the hood. Re-rendering costs a round trip, so a
// defect that sits away from the hood is repaired from another render of the
// same kitchen and angle, the DONOR:
//
//   oven     the whole tall oven column, up to the unit's right edge, comes from
//            the donor (every V998 side render has a different oven, mounted
//            lower). The join runs down that edge, a real line in the room.
//   handles  every wall-unit door gets the donor's handle, placed on the
//            target's OWN doors (the generator draws different door widths from
//            render to render): same fraction along the door, same distance
//            above its bottom edge, handle and shadow only, as a ratio against
//            the donor's door colour so they take the target's lighting. A door
//            whose edge is hidden or whose spot is not plain door stays bare.
//            (Half the Dark Walnut side set came without handles.)
//   lettering  one printed word on a hood comes from the donor, which may be
//            another kitchen's render of the same hood: the target's word is
//            wiped to the panel behind it and only the donor's light strokes are
//            added, so the panel keeps its own shade. "box" is the word's place,
//            [left, right, top, bottom] in px. (The generator misspelt VATTI.)
//
// Lettering aside, nothing here touches the hood or the cabinet line above it: an earlier attempt
// to rebuild the whole room from one render failed there, because the generator
// draws the cabinets themselves slightly differently each time.
//
// The donor is placed by search: a scale about the centre and a shift, fitted on
// the parts of the room the fix depends on. A fixed render is a changed picture,
// so the importer gives it a new key (CLAUDE.md § Images).
import { existsSync, mkdirSync, readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

import sharp from "sharp";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
export const FIXES = join(root, "data/visualiser-fixes.json");

// "<folder>/<file>" -> [{ fix, donor }]
export function readFixes() {
  const out = {};
  for (const f of JSON.parse(readFileSync(FIXES, "utf8")).fixes) (out[`${f.folder}/${f.file}`] ??= []).push(f);
  return out;
}

// { sets: "<folder>" -> { master }, hoods, sideHoods: "<code> <colour>" -> box },
// for scripts/visualiser-align.mjs and scripts/visualiser-side.mjs.
export function readAligned() {
  const { align, hoods, sideHoods } = JSON.parse(readFileSync(FIXES, "utf8"));
  return { sets: Object.fromEntries(align.map((a) => [a.folder, a])), hoods, sideHoods };
}

export async function rgb(file) {
  const { data, info } = await sharp(file).removeAlpha().raw().toBuffer({ resolveWithObject: true });
  return { data, W: info.width, H: info.height };
}
const lum = (d, i) => 0.3 * d[i] + 0.59 * d[i + 1] + 0.11 * d[i + 2];

// Where target pixel (x, y) falls in the donor: donor = s * target + o.
const toDonor = ({ s, tx, ty }, W, H) => (x, y) => [s * x + tx + ((1 - s) * W) / 2, s * y + ty + ((1 - s) * H) / 2];

function sample(img, x, y) {
  const { data, W, H } = img;
  x = Math.min(Math.max(x, 0), W - 1.001);
  y = Math.min(Math.max(y, 0), H - 1.001);
  const x0 = x | 0, y0 = y | 0, fx = x - x0, fy = y - y0, i = (y0 * W + x0) * 3;
  return [0, 1, 2].map(
    (c) => (data[i + c] * (1 - fx) + data[i + 3 + c] * fx) * (1 - fy) + (data[i + W * 3 + c] * (1 - fx) + data[i + W * 3 + 3 + c] * fx) * fy
  );
}

// Fit donor = s * target + o on the pixels `use(fx, fy)` (target fractions) picks,
// coarse to fine on greyscale copies; truncated difference, so the part being
// repaired does not pull the fit.
async function fit(target, donor, use, s0 = 1) {
  const levels = [168, 336, 672];
  let best = { s: s0, tx: 0, ty: 0 };
  for (const [li, w] of levels.entries()) {
    const h = Math.round((w * target.H) / target.W), k = w / target.W;
    const g = (img) => sharp(img.data, { raw: { width: img.W, height: img.H, channels: 3 } }).resize(w, h, { fit: "fill" }).greyscale().raw().toBuffer();
    const T = await g(target), D = await g(donor);
    const pts = [];
    for (let y = 2; y < h - 2; y++) for (let x = 2; x < w - 2; x++) if (use(x / w, y / h)) pts.push(x, y);
    const cost = (s, tx, ty) => {
      let sum = 0, n = 0;
      const ox = tx + ((1 - s) * w) / 2, oy = ty + ((1 - s) * h) / 2;
      for (let p = 0; p < pts.length; p += 2) {
        const dx = s * pts[p] + ox, dy = s * pts[p + 1] + oy;
        if (dx < 0 || dy < 0 || dx >= w - 1 || dy >= h - 1) continue;
        const x0 = dx | 0, y0 = dy | 0, ax = dx - x0, ay = dy - y0, i = y0 * w + x0;
        const v = (D[i] * (1 - ax) + D[i + 1] * ax) * (1 - ay) + (D[i + w] * (1 - ax) + D[i + w + 1] * ax) * ay;
        sum += Math.min(Math.abs(v - T[pts[p + 1] * w + pts[p]]), 40);
        n++;
      }
      return n ? sum / n : Infinity;
    };
    const [sa, sb, ds] = li === 0 ? [best.s - 0.06, best.s + 0.06, 0.004] : li === 1 ? [best.s - 0.006, best.s + 0.006, 0.002] : [best.s - 0.002, best.s + 0.002, 0.0005];
    const span = li === 0 ? 14 : 3, dt = li === 2 ? 0.5 : 1;
    let b = { c: Infinity };
    for (let s = sa; s <= sb + 1e-9; s += ds)
      for (let dy = -span; dy <= span; dy += dt)
        for (let dx = -span; dx <= span; dx += dt) {
          const tx = best.tx * k + dx, ty = best.ty * k + dy, c = cost(s, tx, ty);
          if (c < b.c) b = { c, s, tx: tx / k, ty: ty / k };
        }
    best = b;
  }
  return best;
}

// The tall unit's right edge in the target: per row, the strongest dark-to-light
// step in the band, then a straight line through the rows on plain wall.
function unitEdge(img, band, rows) {
  const { data, W, H } = img, xs = [], ys = [];
  for (let y = Math.round(rows[0] * H); y < rows[1] * H; y += 4) {
    let best = -1, at = 0;
    for (let x = Math.round(band[0] * W); x < band[1] * W; x++) {
      const step = lum(data, (y * W + x + 3) * 3) - lum(data, (y * W + x - 3) * 3);
      if (step > best) (best = step), (at = x);
    }
    if (best > 40) xs.push(at), ys.push(y);
  }
  const [a, b] = robustLine(ys, xs);
  return (y) => a + b * y;
}

// Least squares v = a + b u, then once more without the worst fifth.
function robustLine(U, V) {
  const line = (u, v) => {
    const n = u.length, mu = u.reduce((p, q) => p + q, 0) / n, mv = v.reduce((p, q) => p + q, 0) / n;
    let num = 0, den = 0;
    for (let i = 0; i < n; i++) (num += (u[i] - mu) * (v[i] - mv)), (den += (u[i] - mu) ** 2);
    const b = den ? num / den : 0;
    return [mv - b * mu, b];
  };
  let [a, b] = line(U, V);
  const keep = U.map((u, i) => [Math.abs(V[i] - (a + b * u)), i]).sort((p, q) => p[0] - q[0]).slice(0, Math.ceil(U.length * 0.8)).map(([, i]) => i);
  return line(keep.map((i) => U[i]), keep.map((i) => V[i]));
}

async function oven(target, donor) {
  const { W, H } = target;
  // Fit on the unit's edge and what lies beside it, not on the ovens themselves.
  const t = await fit(target, donor, (fx, fy) => fx > 0.12 && fx < 0.26, 1 / 1.04);
  const at = toDonor(t, W, H), edge = unitEdge(target, [0.1, 0.2], [0.15, 0.7]);
  const out = Buffer.from(target.data);
  for (let y = 0; y < H; y++) {
    // End inside the unit's side panel, which is plain in both renders, so
    // neither render's wall or vase can show through at the join.
    const e = edge(y) - 6;
    for (let x = 0; x < Math.min(W, e + 3); x++) {
      const a = Math.min(1, Math.max(0, (e + 2 - x) / 4));
      const d = sample(donor, ...at(x, y)), o = (y * W + x) * 3;
      for (let c = 0; c < 3; c++) out[o + c] = target.data[o + c] * (1 - a) + d[c] * a;
    }
  }
  return { out, note: `scale ${(1 / t.s).toFixed(4)}, fit ${t.c.toFixed(1)}` };
}

// The wall units' doors in one render: the joins (thin dark verticals across the
// top band, above where handles sit), the units' right end, and each door's
// bottom edge as a function of x.
export function doors(img, avoid = []) {
  const { data, W, H } = img;
  const g = (x, y) => lum(data, (y * W + x) * 3);
  const y0 = Math.round(0.015 * H), y1 = Math.round(0.09 * H);
  const score = new Float32Array(W);
  for (let x = 6; x < W - 6; x++) {
    let n = 0;
    for (let y = y0; y < y1; y++) if (Math.min(g(x - 5, y), g(x + 5, y)) - g(x, y) > 12) n++;
    score[x] = n / (y1 - y0);
  }
  const joins = [];
  for (let x = 6; x < W - 6; x++)
    if (score[x] > 0.6 && score[x] >= score[x - 1] && score[x] > score[x + 1]) {
      if (joins.length && x - joins.at(-1) < 0.02 * W) joins[joins.length - 1] = x; // a double line: the inner one
      else joins.push(x);
    }
  // door colour: the median of the top band between the first two joins
  const band = [];
  for (let y = y0; y < y1; y += 2) for (let x = joins[0] + 10; x < joins[1] - 10; x += 4) band.push(g(x, y));
  band.sort((p, q) => p - q);
  const face = band[band.length >> 1];
  // the units end where the band stops being door
  let end = joins.at(-1) + 20;
  const mid = Math.round(0.05 * H);
  for (let run = 0; end < W - 1 && run < 8; end++) run = Math.abs(g(end, mid) - face) > 25 ? run + 1 : 0;
  end -= 8;
  // Bottom edge. Per column, the first row below the top band that is not door:
  // the faces are plain and the bottom bevel is a dark line. A lit underside can
  // pass back through the door's own shade below the bevel, so "the first change"
  // is the edge, not "where it stops being door for good". Columns through the
  // handles of a render that has them (the donor) are left out.
  const xs = [], ys = [];
  for (let x = joins[0] + 10; x < end - 10; x += 6) {
    if (avoid.some(([a, , c]) => x > a - 30 && x < c + 30)) continue;
    let local = 0;
    for (let y = y0; y < y1; y++) local += g(x, y);
    local /= y1 - y0;
    for (let y = y1; y < 0.45 * H; y++)
      if (Math.abs(g(x, y) - local) > 12 && Math.abs(g(x, y + 2) - local) > 12) {
        xs.push(x), ys.push(y);
        break;
      }
  }
  // The units are one run in perspective, so one slope for the whole wall; each
  // door then gets its own height on that slope (the median of its samples),
  // because a door can sit a little higher than the next one. A door whose
  // samples land far off the run is covered (hood, shadow): it keeps the run's.
  let k = xs.map((_, i) => i);
  for (let pass = 0; pass < 3; pass++) {
    const [a, b] = robustLine(k.map((i) => xs[i]), k.map((i) => ys[i]));
    k = k.map((i) => [Math.abs(ys[i] - (a + b * xs[i])), i]).sort((p, q) => p[0] - q[0]).slice(0, Math.ceil(k.length * 0.8)).map(([, i]) => i);
  }
  const [a0, slope] = robustLine(k.map((i) => xs[i]), k.map((i) => ys[i]));
  const list = [];
  for (let i = 0; i < joins.length; i++) {
    const L = joins[i], R = i + 1 < joins.length ? joins[i + 1] : end;
    if (R - L <= 0.03 * W) continue;
    const own = xs.map((x, j) => ys[j] - slope * x).filter((_, j) => xs[j] > L + 10 && xs[j] < R - 10).sort((p, q) => p - q);
    const med = own.length >= 5 ? own[own.length >> 1] : a0;
    const a = Math.abs(med - a0) < 0.025 * H ? med : a0;
    list.push({ L, R, bottom: (x) => a + slope * x - 3 });
  }
  return { list, face };
}

async function handles(target, donor) {
  const { W, H } = target;
  // The donor's handles: dark, wide, thin blobs on the wall units (top 40% of the frame).
  const hits = new Uint8Array(W * H);
  for (let y = 0; y < 0.4 * H; y++) for (let x = Math.round(0.16 * W); x < 0.92 * W; x++) if (lum(donor.data, (y * W + x) * 3) < 70) hits[y * W + x] = 1;
  const boxes = [], seen = new Uint8Array(W * H);
  for (let i0 = 0; i0 < W * H; i0++) {
    if (!hits[i0] || seen[i0]) continue;
    const q = [i0];
    seen[i0] = 1;
    let x0 = W, x1 = 0, y0 = H, y1 = 0;
    for (let k = 0; k < q.length; k++) {
      const i = q[k], x = i % W, y = (i / W) | 0;
      (x0 = Math.min(x0, x)), (x1 = Math.max(x1, x)), (y0 = Math.min(y0, y)), (y1 = Math.max(y1, y));
      for (const j of [i - 1, i + 1, i - W, i + W]) if (hits[j] && !seen[j]) (seen[j] = 1), q.push(j);
    }
    const bw = x1 - x0, bh = y1 - y0;
    if (bw > 60 && bh < 40 && bw > 4 * bh) boxes.push([x0, y0, x1, y1]);
  }
  if (!boxes.length) throw new Error("donor has no handles");

  // Each donor handle, described on its own door: where along the door, how far
  // above the door's bottom edge.
  const D = doors(donor, boxes), T = doors(target);
  const templates = [];
  for (const [a, b, c, d] of boxes) {
    const door = D.list.find((o) => (a + c) / 2 > o.L && (a + c) / 2 < o.R);
    const edge = door && door.bottom((a + c) / 2);
    if (!door || edge === null) continue;
    templates.push({ door, box: [a, b, c, d], mid: (a + c) / 2 / W });
  }
  if (!templates.length) throw new Error("could not place the donor's handles on its doors");

  const out = Buffer.from(target.data);
  const [mx, mt, mb] = [22, 18, 12]; // margin that carries the handle's shadow: sides, top, bottom
  const placed = [];
  for (const door of T.list) {
    // the donor handle whose door sits nearest along the wall: same perspective
    const c = (door.L + door.R) / 2 / W;
    const tpl = templates.reduce((p, q) => (Math.abs((q.door.L + q.door.R) / 2 / W - c) < Math.abs((p.door.L + p.door.R) / 2 / W - c) ? q : p));
    const { box: [a, b, cc, d], door: dd } = tpl;
    const scale = (door.R - door.L) / (dd.R - dd.L);
    if (scale < 0.6) continue; // a narrow end panel, not a door like the donor's
    const [L, Tp, R, B] = [a - mx, b - mt, cc + mx, d + mb];
    // target -> donor: along the door by fraction, up from the bottom edge by scaled distance
    const map = (x, y, eT, eD) => [dd.L + ((x - door.L) / (door.R - door.L)) * (dd.R - dd.L), eD - (eT - y) / scale];
    const xa = door.L + ((L - dd.L) / (dd.R - dd.L)) * (door.R - door.L), xb = door.L + ((R - dd.L) / (dd.R - dd.L)) * (door.R - door.L);
    // the edges, sampled once per column
    const cols = [];
    for (let x = Math.floor(xa); x <= Math.ceil(xb); x++) {
      const xd = dd.L + ((x - door.L) / (door.R - door.L)) * (dd.R - dd.L);
      cols.push([x, door.bottom(x), dd.bottom(xd)]);
    }
    // the handle itself must land on plain door in the target: no edge, hood or join under it
    let lo = 255, hi = 0;
    const xa0 = door.L + ((a - dd.L) / (dd.R - dd.L)) * (door.R - door.L), xb0 = door.L + ((cc - dd.L) / (dd.R - dd.L)) * (door.R - door.L);
    for (const [x, eT, eD] of cols)
      for (let y = Math.floor(eT - (eD - b) * scale); x >= xa0 && x <= xb0 && y <= eT - (eD - d) * scale; y += 2) {
        const v = lum(target.data, (y * W + x) * 3);
        (lo = Math.min(lo, v)), (hi = Math.max(hi, v));
      }
    if (process.env.FIX_DEBUG) {
      const [x, eT, eD] = cols[cols.length >> 1];
      console.log("    door", (door.L / W).toFixed(3), (door.R / W).toFixed(3), "box x", (xa / W).toFixed(3), (xb / W).toFixed(3), "y", ((eT - (eD - Tp) * scale) / H).toFixed(3), ((eT - (eD - B) * scale) / H).toFixed(3), "edge", (eT / H).toFixed(3), "donor edge", (eD / H).toFixed(3), "handle y", (b / H).toFixed(3), (d / H).toFixed(3), "range", lo.toFixed(0), hi.toFixed(0));
    }
    if (hi - lo > 40 || xa < door.L + 4 || xb > door.R - 4) continue;

    const px = (x, y) => [0, 1, 2].map((k) => donor.data[(y * W + x) * 3 + k]);
    const doorColour = (x, y) => {
      const u = (x - L) / (R - L), v = (y - Tp) / (B - Tp);
      const top = px(x, Tp), bot = px(x, B), lft = px(L, y), rgt = px(R, y);
      return [0, 1, 2].map((k) => ((1 - v) * top[k] + v * bot[k] + (1 - u) * lft[k] + u * rgt[k]) / 2);
    };
    for (const [x, eT, eD] of cols) {
      const yTop = Math.floor(eT - (eD - Tp) * scale), yBot = Math.ceil(eT - (eD - B) * scale);
      for (let y = yTop; y <= yBot; y++) {
        const [dx, dy] = map(x, y, eT, eD);
        if (dx <= L || dx >= R || dy <= Tp || dy >= B) continue;
        const dv = sample(donor, dx, dy), bg = doorColour(Math.round(dx), Math.round(dy));
        const f = Math.min(1, Math.min((dx - L) / mx, (R - dx) / mx, (dy - Tp) / mt, (B - dy) / mb));
        const o = (y * W + x) * 3;
        for (let k = 0; k < 3; k++) {
          // only what darkens the door: the handle and its shadow, not the door's own grain
          let ratio = Math.min(1.05, Math.max(0, dv[k] / Math.max(1, bg[k])));
          if (ratio > 0.94) ratio = 1;
          out[o + k] = target.data[o + k] * (1 - f + f * ratio);
        }
      }
    }
    placed.push((c).toFixed(2));
  }
  return { out, note: `${T.list.length} doors, handles on ${placed.length}: ${placed.join(" ")}` };
}

async function lettering(target, donor, { box: [l, r, t, b], shift = [0, 0] }) {
  const { W } = target, out = Buffer.from(target.data);
  // the plain panel along a row of the box, read just inside its two ends
  const panel = (img, x, y, dx, dy) => {
    const end = (x0) => [0, 1, 2].map((c) => [0, 1, 2].reduce((s, i) => s + sample(img, x0 + i + dx, y + dy)[c], 0) / 3);
    const L = end(l), R = end(r - 2), k = (x - l) / (r - l);
    return [0, 1, 2].map((c) => L[c] * (1 - k) + R[c] * k);
  };
  for (let y = t; y <= b; y++)
    for (let x = l; x <= r; x++) {
      const bare = panel(target, x, y, 0, 0), d = sample(donor, x + shift[0], y + shift[1]), behind = panel(donor, x, y, ...shift);
      for (let c = 0; c < 3; c++) out[(y * W + x) * 3 + c] = Math.min(255, bare[c] + Math.max(0, d[c] - behind[c]) + 0.5);
    }
  return { out, note: `${r - l + 1} x ${b - t + 1}px` };
}

const KINDS = { oven, handles, lettering };

// Apply every fix listed for dir/file; returns { data, W, H } or null when none.
export async function applyFixes(dir, folder, file, fixes, log = () => {}) {
  const list = fixes[`${folder}/${file}`];
  if (!list) return null;
  let img = await rgb(join(dir, file));
  for (const f of list) {
    const donor = await rgb(join(dir, f.donor));
    if (donor.W !== img.W || donor.H !== img.H) throw new Error(`${folder}/${f.donor}: size differs from ${file}`);
    const { out, note } = await KINDS[f.fix](img, donor, f);
    log(`  ${folder}/${file}: ${f.fix} from ${f.donor} (${note})`);
    img = { ...img, data: out };
  }
  return img;
}

// CLI: before/after sheets for review, in .cache/visualiser-fix/.
if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const src = process.argv[2];
  if (!src || !existsSync(src)) {
    console.error('usage: node scripts/visualiser-fix.mjs "<delivery folder>"');
    process.exit(1);
  }
  const outDir = join(root, ".cache/visualiser-fix");
  mkdirSync(outDir, { recursive: true });
  const fixes = readFixes();
  for (const key of Object.keys(fixes)) {
    const [folder, file] = key.split("/");
    const after = await applyFixes(join(src, folder), folder, file, fixes, console.log);
    const before = await rgb(join(src, folder, file));
    const crop = fixes[key][0].fix === "oven" ? { left: 0, top: 0, width: Math.round(0.3 * before.W), height: before.H } : { left: Math.round(0.15 * before.W), top: 0, width: Math.round(0.75 * before.W), height: Math.round(0.4 * before.H) };
    const side = async (img) => sharp(img.data, { raw: { width: img.W, height: img.H, channels: 3 } }).extract(crop).png().toBuffer();
    await sharp({ create: { width: crop.width * 2 + 8, height: crop.height, channels: 3, background: "#fff" } })
      .composite([{ input: await side(before), left: 0, top: 0 }, { input: await side(after), left: crop.width + 8, top: 0 }])
      .jpeg({ quality: 85 })
      .toFile(join(outDir, `${folder} - ${file.replace(/\.[^.]+$/, "")}.jpg`));
  }
  console.log(`\nbefore | after sheets in ${outDir}`);
}
