// Line a set of kitchen renders up with one master render of the same view.
//
// The generator draws the whole room again for every model, so the camera drifts
// by a few pixels and the light by a few shades: switch hoods on the page and the
// kitchen jumps. The sets listed under "align" in data/visualiser-fixes.json are
// moved onto their master here, by scripts/visualiser-import.mjs, after any fix.
//
//   1. find the same corners in both renders, away from the hood;
//   2. fit one perspective to them, then a gentle local correction for what is
//      left (it bends nothing by more than a few pixels);
//   3. shift the room's colours towards the master's, smoothly, never the hood's;
//   4. take the whole room from the master, keeping of this render only its hood
//      and a soft-edged patch of wall around it, which carries the hood's own
//      light and shadow. Floor, cabinets, grain and plants are then identical.
//
// Step 4 without 1 to 3 was tried first (2026-12-13) and rejected: the cabinet
// line doubled beside the hood. Two things prevent that now: the renders are
// aligned to under a pixel, and the patch starts just above the cabinet line, on
// plain door, so the line beside and over the hood comes from one picture.
//
// The patch also covers where the master's own hood hangs, or that would show
// behind a smaller one. So a wall drawn differently (marble veins, tile lines)
// would still show in it: models listed under "wall" get the detail of their wall
// from a render with a slim hood, keeping their own light and shadow.
//
// The hood boxes are data, read off the renders, because a product's own colour
// must not change: inside its box the colour shift is zero. Box = [left, right,
// bottom] as fractions of the frame; the top is the cabinet line, HOOD_TOP.
//
// This suits a view whose renders are the same drawing a few pixels apart (the
// fronts). The side views need more: scripts/visualiser-side.mjs. No alignment
// makes two drawings one; align throws rather than publish a bad fit.

const HOOD_TOP = 0.32;
const PATCH_TOP = 0.3187; // just above the cabinet line, below any door handle
const ZONE = [0.32, 0.6, 0.28, 0.53]; // where any hood can be: not used for fitting
const PATCH = 24; // px
const SAME = 0.85; // correlation above which two patches show the same thing
const UNIQUE = 1.5; // the next-best place, 4px or more away, must fit this much worse
const MIN_POINTS = 50;

export const median = (a) => a.slice().sort((p, q) => p - q)[a.length >> 1];

// What differs from view to view: where a hood can be, the line it hangs from,
// how far to search for a match and the median drift allowed afterwards (px).
const FRONT = {
  inZone: (x, y, W, H) => x > ZONE[0] * W && x < ZONE[1] * W && y > ZONE[2] * H && y < ZONE[3] * H,
  hoodTop: (x, W, H) => HOOD_TOP * H,
  search: 16,
  maxDrift: 1,
};

export function grey({ data, W, H }) {
  const g = new Float32Array(W * H);
  for (let i = 0; i < g.length; i++) g[i] = 0.3 * data[i * 3] + 0.59 * data[i * 3 + 1] + 0.11 * data[i * 3 + 2];
  return g;
}

// The strongest corner in each 64px cell of the master.
function corners(g, W, H, { inZone }) {
  const pts = [];
  for (let cy = 60; cy < H - 60; cy += 64)
    for (let cx = 60; cx < W - 60; cx += 64) {
      let best = 4000, at = null;
      for (let y = cy - 28; y < cy + 28; y += 4)
        for (let x = cx - 28; x < cx + 28; x += 4) {
          if (inZone(x, y, W, H) || x < 45 || y < 45 || x > W - 45 || y > H - 45) continue;
          let a = 0, b = 0, c = 0;
          for (let j = -12; j <= 12; j += 3)
            for (let i = -12; i <= 12; i += 3) {
              const k = (y + j) * W + x + i, gx = g[k + 1] - g[k - 1], gy = g[k + W] - g[k - W];
              (a += gx * gx), (b += gy * gy), (c += gx * gy);
            }
          const weaker = (a + b) / 2 - Math.sqrt(((a - b) / 2) ** 2 + c * c);
          if (weaker > best) (best = weaker), (at = [x, y]);
        }
      if (at) pts.push(at);
    }
  return pts;
}

// Where the master's patch at (x, y) sits in the target, to a fraction of a
// pixel: [x, y, dx, dy]. Null when the best match is at the search limit, is not
// the same thing at all, or is not the only place that fits: wood grain is drawn
// afresh in every render and slides along a door's edge matching equally badly
// everywhere, so a "match" there is noise. `from` is where to start looking.
function match(m, t, W, H, [x, y], SEARCH, from) {
  const [ox, oy] = from ? from(x, y).map((v, i) => Math.round(v - [x, y][i])) : [0, 0], M = 50;
  if (from && (x + ox < M || y + oy < M || x + ox > W - M || y + oy > H - M)) return null;
  const cost = (dx, dy) => {
    const A = [], B = [];
    let ma = 0, mb = 0, s = 0;
    for (let j = -PATCH; j <= PATCH; j += 3)
      for (let i = -PATCH; i <= PATCH; i += 3) {
        const X = x + i + dx + ox, Y = y + j + dy + oy;
        if (X < 0 || Y < 0 || X >= W || Y >= H) return 1e9;
        const a = m[(y + j) * W + x + i], b = t[Y * W + X];
        A.push(a), B.push(b), (ma += a), (mb += b);
      }
    (ma /= A.length), (mb /= A.length);
    for (let k = 0; k < A.length; k++) s += (A[k] - ma - B[k] + mb) ** 2;
    return s / A.length;
  };
  let best = Infinity, bx = 0, by = 0;
  const costs = [];
  for (let dy = -SEARCH; dy <= SEARCH; dy++)
    for (let dx = -SEARCH; dx <= SEARCH; dx++) {
      const c = cost(dx, dy);
      costs.push([c, dx, dy]);
      if (c < best) (best = c), (bx = dx), (by = dy);
    }
  if (costs.some(([c, dx, dy]) => c < UNIQUE * best && Math.hypot(dx - bx, dy - by) >= 4)) return null;
  if (Math.abs(bx) === SEARCH || Math.abs(by) === SEARCH) return null;
  let vm = 0, vt = 0, mm = 0, mt = 0, n = 0;
  for (let j = -PATCH; j <= PATCH; j += 3)
    for (let i = -PATCH; i <= PATCH; i += 3) {
      const a = m[(y + j) * W + x + i], b = t[(y + j + by + oy) * W + x + i + bx + ox];
      (mm += a), (mt += b), (vm += a * a), (vt += b * b), n++;
    }
  (vm = vm / n - (mm / n) ** 2), (vt = vt / n - (mt / n) ** 2);
  // best is var(a - b) = vm + vt - 2 cov
  if ((vm + vt - best) / (2 * Math.sqrt(vm * vt) + 1e-6) < SAME) return null;
  const sub = (a, c) => (a - 2 * best + c > 0 ? (a - c) / (2 * (a - 2 * best + c)) : 0);
  return [x, y, ox + bx + sub(cost(bx - 1, by), cost(bx + 1, by)), oy + by + sub(cost(bx, by - 1), cost(bx, by + 1))];
}

function solve(A, b) {
  const n = b.length;
  for (let i = 0; i < n; i++) {
    let p = i;
    for (let r = i; r < n; r++) if (Math.abs(A[r][i]) > Math.abs(A[p][i])) p = r;
    [A[i], A[p]] = [A[p], A[i]];
    [b[i], b[p]] = [b[p], b[i]];
    for (let r = 0; r < n; r++) {
      if (r === i) continue;
      const k = A[r][i] / A[i][i];
      for (let c = i; c < n; c++) A[r][c] -= k * A[i][c];
      b[r] -= k * b[i];
    }
  }
  return b.map((v, i) => v / A[i][i]);
}

// Least-squares perspective taking master (x, y) to target (x + dx, y + dy).
function perspective(matches, W, H) {
  const norm = (x, y) => [(x - W / 2) / W, (y - H / 2) / W];
  const A = Array.from({ length: 8 }, () => Array(8).fill(0)), b = Array(8).fill(0);
  for (const [x, y, dx, dy] of matches) {
    const [u, v] = norm(x, y), [p, q] = norm(x + dx, y + dy);
    for (const [row, to] of [[[u, v, 1, 0, 0, 0, -u * p, -v * p], p], [[0, 0, 0, u, v, 1, -u * q, -v * q], q]])
      for (let i = 0; i < 8; i++) {
        b[i] += row[i] * to;
        for (let j = 0; j < 8; j++) A[i][j] += row[i] * row[j];
      }
  }
  const h = solve(A, b);
  return (x, y) => {
    const [u, v] = norm(x, y), w = h[6] * u + h[7] * v + 1;
    return [((h[0] * u + h[1] * v + h[2]) / w) * W + W / 2, ((h[3] * u + h[4] * v + h[5]) / w) * W + H / 2];
  };
}

// Bilinear read of a coarse grid.
function grid(g, w, x, y) {
  const x0 = x | 0, y0 = y | 0, a = x - x0, b = y - y0, i = y0 * w + x0;
  return (g[i] * (1 - a) + g[i + 1] * a) * (1 - b) + (g[i + w] * (1 - a) + g[i + w + 1] * a) * b;
}

// Catmull-Rom weights: a half-pixel move must not soften the lettering on a hood.
const cubic = (t) => [((-t + 2) * t - 1) * t / 2, ((3 * t - 5) * t * t + 2) / 2, ((-3 * t + 4) * t + 1) * t / 2, ((t - 1) * t * t) / 2];

// The perspective most of the matches agree on, refitted without the points that
// disagree (a leaf, a knob).
function fit(all, W, H) {
  let keep = all, at;
  for (let pass = 0; pass < 6; pass++) {
    at = perspective(keep, W, H);
    const err = all.map(([x, y, dx, dy]) => Math.hypot(at(x, y)[0] - x - dx, at(x, y)[1] - y - dy));
    const limit = Math.max(1, 2.5 * median(err));
    keep = all.filter((_, i) => err[i] < limit);
  }
  return { at, keep };
}

// A first rough perspective, for a view too far off the master to search at full
// size: run on renders shrunk by `scale`, it gives align its `from`.
export function coarse(target, master, view, scale) {
  const { W, H } = master, mg = grey(master), tg = grey(target);
  const { at } = fit(corners(mg, W, H, view).map((p) => match(mg, tg, W, H, p, view.search)).filter(Boolean), W, H);
  return (x, y) => at(x / scale, y / scale).map((v) => v * scale);
}

// target and master: { data (rgb), W, H }. Returns { out, note }: the target in
// the master's frame and light. extra(x, y) is a further move, in px, the caller
// has measured on an earlier pass; the drift was checked on that pass.
export function align(target, master, hood, { view = FRONT, from, extra } = {}) {
  const { inZone, hoodTop, search } = view;
  const { W, H } = master;
  const mg = grey(master), tg = grey(target), pts = corners(mg, W, H, view);
  const all = pts.map((p) => match(mg, tg, W, H, p, search, from)).filter(Boolean);

  if (all.length < MIN_POINTS) throw new Error(`only ${all.length} points in common with the master: a different drawing, not a shifted one`);

  // 1. perspective
  const { at, keep } = fit(all, W, H);

  // 2. what the perspective leaves, smoothed over about 110px
  const G = 48, gw = Math.ceil(W / G) + 2, gh = Math.ceil(H / G) + 2;
  const gx = new Float32Array(gw * gh), gy = new Float32Array(gw * gh);
  const left = keep.map(([x, y, dx, dy]) => [x, y, x + dx - at(x, y)[0], y + dy - at(x, y)[1]]);
  for (let j = 0; j < gh; j++)
    for (let i = 0; i < gw; i++) {
      let s = 0.15, u = 0, v = 0;
      for (const [x, y, p, q] of left) {
        const w = Math.exp(-((x - i * G) ** 2 + (y - j * G) ** 2) / (2 * 110 * 110));
        (s += w), (u += w * p), (v += w * q);
      }
      (gx[j * gw + i] = u / s), (gy[j * gw + i] = v / s);
    }

  const out = Buffer.alloc(W * H * 3), src = target.data;
  const clampX = (x) => Math.min(Math.max(x, 0), W - 1), clampY = (y) => Math.min(Math.max(y, 0), H - 1);
  for (let y = 0; y < H; y++)
    for (let x = 0; x < W; x++) {
      let [a, b] = at(x, y);
      a += grid(gx, gw, x / G, y / G);
      b += grid(gy, gw, x / G, y / G);
      if (extra) {
        const [dx, dy] = extra(x, y);
        (a += dx), (b += dy);
      }
      (a = clampX(a)), (b = clampY(b));
      const x0 = Math.floor(a), y0 = Math.floor(b), wx = cubic(a - x0), wy = cubic(b - y0), o = (y * W + x) * 3;
      for (let c = 0; c < 3; c++) {
        let v = 0;
        for (let j = 0; j < 4; j++) {
          const row = clampY(y0 + j - 1) * W;
          let r = 0;
          for (let i = 0; i < 4; i++) r += wx[i] * src[(row + clampX(x0 + i - 1)) * 3 + c];
          v += wy[j] * r;
        }
        out[o + c] = Math.min(255, Math.max(0, v + 0.5));
      }
    }

  // 3. colour: the mean difference from the master per 32px cell, where both show
  // the same thing, blurred; scaled down on dark surfaces, zero inside the hood
  const C = 32, cw = Math.ceil(W / C) + 1, ch = Math.ceil(H / C) + 1;
  const sum = [0, 1, 2].map(() => new Float32Array(cw * ch)), n = new Float32Array(cw * ch);
  for (let y = 0; y < H; y += 2)
    for (let x = 0; x < W; x += 2) {
      if (inZone(x, y, W, H)) continue;
      const o = (y * W + x) * 3, d = [0, 1, 2].map((c) => master.data[o + c] - out[o + c]);
      if (Math.max(...d.map(Math.abs)) > 28) continue;
      const i = ((y / C) | 0) * cw + ((x / C) | 0);
      n[i]++;
      for (let c = 0; c < 3; c++) sum[c][i] += d[c];
    }
  const shift = [0, 1, 2].map(() => new Float32Array(cw * ch));
  for (let j = 0; j < ch; j++)
    for (let i = 0; i < cw; i++) {
      let s = 1e-3;
      const u = [0, 0, 0];
      for (let q = Math.max(0, j - 5); q <= Math.min(ch - 1, j + 5); q++)
        for (let p = Math.max(0, i - 5); p <= Math.min(cw - 1, i + 5); p++) {
          const w = Math.exp(-((p - i) ** 2 + (q - j) ** 2) / 6), z = q * cw + p;
          s += w * n[z];
          for (let c = 0; c < 3; c++) u[c] += w * sum[c][z];
        }
      for (let c = 0; c < 3; c++) shift[c][j * cw + i] = u[c] / s;
    }
  const [hl, hr, hb] = [hood[0] * W, hood[1] * W, hood[2] * H];
  for (let y = 0; y < H; y++)
    for (let x = 0; x < W; x++) {
      const away = Math.min(1, Math.hypot(Math.max(hl - x, x - hr, 0), Math.max(hoodTop(x, W, H) - y, y - hb, 0)) / 60);
      const o = (y * W + x) * 3;
      for (let c = 0; c < 3; c++) {
        const d = grid(shift[c], cw, Math.max(0, x / C - 0.5), Math.max(0, y / C - 0.5));
        out[o + c] = Math.min(255, Math.max(0, out[o + c] + d * away * Math.min(1, out[o + c] / 150) + 0.5));
      }
    }

  const og = grey({ data: out, W, H });
  const drift = (m) => median(m.map(([, , dx, dy]) => Math.hypot(dx, dy)));
  const before = drift(all), after = drift(pts.map((p) => match(mg, og, W, H, p, search)).filter(Boolean));
  if (!extra && after > view.maxDrift) throw new Error(`still ${after.toFixed(1)}px off the master after alignment: a different drawing, not a shifted one`);
  return { out, note: `${all.length} points, drift ${before.toFixed(1)}px -> ${after.toFixed(1)}px` };
}

// The wall's detail from a donor render (aligned), under the target's own light:
// donor + blur(target - donor). Rows above `top` hold the donor's hood. Pixels of
// the hood itself, found by how far they are from bare wall, are left alone.
function cleanWall(out, donor, hood, W, H, top) {
  const R = 14, x0 = Math.round(0.3 * W), x1 = Math.round(0.62 * W), y0 = Math.round(top * H), y1 = Math.round(0.535 * H);
  const w = x1 - x0, h = y1 - y0, wall = new Uint8Array(w * h);
  const inHood = (x, y) => x > hood[0] * W && x < hood[1] * W && y < hood[2] * H;
  const far = (x, y) => {
    const o = (y * W + x) * 3;
    return Math.max(...[0, 1, 2].map((c) => Math.abs(out[o + c] - donor[o + c]))) > 30;
  };
  for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) wall[y * w + x] = inHood(x + x0, y + y0) && far(x + x0, y + y0) ? 0 : 1;
  // distance from the hood, up to 8px: the new wall fades in over it
  const near = (x, y) => {
    let d = 8;
    for (let j = -8; j <= 8; j++)
      for (let i = -8; i <= 8; i++) {
        const X = x + i, Y = y + j;
        if (X >= 0 && Y >= 0 && X < w && Y < h && !wall[Y * w + X]) d = Math.min(d, Math.hypot(i, j));
      }
    return d;
  };
  // box blur of the difference over wall pixels only, twice, by summed tables
  const blur = (v) => {
    const s = new Float64Array((w + 1) * (h + 1)), n = new Float64Array((w + 1) * (h + 1));
    for (let y = 0; y < h; y++)
      for (let x = 0; x < w; x++) {
        const i = (y + 1) * (w + 1) + x + 1, k = wall[y * w + x];
        s[i] = v[y * w + x] * k + s[i - 1] + s[i - w - 1] - s[i - w - 2];
        n[i] = k + n[i - 1] + n[i - w - 1] - n[i - w - 2];
      }
    const r = new Float64Array(w * h);
    for (let y = 0; y < h; y++)
      for (let x = 0; x < w; x++) {
        const a = Math.max(0, x - R), b = Math.min(w, x + R + 1), c = Math.max(0, y - R), d = Math.min(h, y + R + 1);
        const sum = (t) => t[d * (w + 1) + b] - t[c * (w + 1) + b] - t[d * (w + 1) + a] + t[c * (w + 1) + a];
        r[y * w + x] = sum(s) / Math.max(1, sum(n));
      }
    return r;
  };
  const diff = [0, 1, 2].map((c) => {
    const v = new Float64Array(w * h);
    for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) v[y * w + x] = out[((y + y0) * W + x + x0) * 3 + c] - donor[((y + y0) * W + x + x0) * 3 + c];
    return blur(blur(v));
  });
  for (let y = 0; y < h; y++)
    for (let x = 0; x < w; x++) {
      if (!wall[y * w + x]) continue;
      const k = Math.min(1, y / 24) * (near(x, y) / 8), o = ((y + y0) * W + x + x0) * 3;
      for (let c = 0; c < 3; c++) {
        const v = donor[o + c] + diff[c][y * w + x];
        out[o + c] = Math.min(255, Math.max(0, out[o + c] * (1 - k) + v * k + 0.5));
      }
    }
}

/**
 * The master's room with the target's hood in it.
 *
 * target, master: { data (rgb), W, H }; hood, masterHood: their boxes in the
 * master's frame. wall, for a model whose wall is drawn differently: { donor,
 * hood }, a render of the same kitchen with a slim hood. Returns { out, note }.
 */
export function lockRoom({ target, master, hood, masterHood, wall }) {
  const { W, H } = master;
  const { out, note } = align(target, master, hood);
  if (wall) cleanWall(out, align(wall.donor, master, wall.hood).out, hood, W, H, wall.hood[2] + 0.022);
  const L = (Math.min(hood[0], masterHood[0]) - 0.006) * W, R = (Math.max(hood[1], masterHood[1]) + 0.006) * W;
  const B = (Math.max(hood[2], masterHood[2]) + 0.012) * H, T = PATCH_TOP * H;
  const in01 = (v) => Math.min(1, Math.max(0, v));
  for (let y = 0; y < H; y++)
    for (let x = 0; x < W; x++) {
      const k = (1 - in01(Math.max(L - x, x - R) / 40)) * (1 - in01((y - B) / 30)) * in01((y - T) / 2), o = (y * W + x) * 3;
      for (let c = 0; c < 3; c++) out[o + c] = out[o + c] * k + master.data[o + c] * (1 - k) + 0.5;
    }
  return { out, note };
}
