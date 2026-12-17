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
//   3. shift the room's colours towards the master's, smoothly, never the hood's.
//
// The WHOLE picture moves as one. No hood is cut out and no room is swapped in
// behind it: that was tried, and it doubled the cabinet line at the join. Only
// the few border pixels a moved render no longer covers come from the master.
//
// The hood boxes are data, read off the renders, because a product's own colour
// must not change: inside its box the colour shift is zero. Box = [left, right,
// bottom] as fractions of the frame; the top is the cabinet line, HOOD_TOP.
//
// This suits a view whose renders are the same drawing a few pixels apart (the
// fronts). The side views are drawn differently from model to model, and no
// alignment makes two drawings one; alignTo throws rather than publish a bad fit.

const HOOD_TOP = 0.32;
const ZONE = [0.32, 0.6, 0.28, 0.53]; // where any hood can be: not used for fitting
const PATCH = 24, SEARCH = 16; // px
const MAX_DRIFT = 1; // px, median, after alignment

const median = (a) => a.slice().sort((p, q) => p - q)[a.length >> 1];
const inZone = (x, y, W, H) => x > ZONE[0] * W && x < ZONE[1] * W && y > ZONE[2] * H && y < ZONE[3] * H;

function grey({ data, W, H }) {
  const g = new Float32Array(W * H);
  for (let i = 0; i < g.length; i++) g[i] = 0.3 * data[i * 3] + 0.59 * data[i * 3 + 1] + 0.11 * data[i * 3 + 2];
  return g;
}

// The strongest corner in each 64px cell of the master.
function corners(g, W, H) {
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
// pixel: [x, y, dx, dy], or null when the best match is at the search limit.
function match(m, t, W, H, [x, y]) {
  const cost = (dx, dy) => {
    const A = [], B = [];
    let ma = 0, mb = 0, s = 0;
    for (let j = -PATCH; j <= PATCH; j += 3)
      for (let i = -PATCH; i <= PATCH; i += 3) {
        const X = x + i + dx, Y = y + j + dy;
        if (X < 0 || Y < 0 || X >= W || Y >= H) return 1e9;
        const a = m[(y + j) * W + x + i], b = t[Y * W + X];
        A.push(a), B.push(b), (ma += a), (mb += b);
      }
    (ma /= A.length), (mb /= A.length);
    for (let k = 0; k < A.length; k++) s += (A[k] - ma - B[k] + mb) ** 2;
    return s / A.length;
  };
  let best = Infinity, bx = 0, by = 0;
  for (let dy = -SEARCH; dy <= SEARCH; dy++)
    for (let dx = -SEARCH; dx <= SEARCH; dx++) {
      const c = cost(dx, dy);
      if (c < best) (best = c), (bx = dx), (by = dy);
    }
  if (Math.abs(bx) === SEARCH || Math.abs(by) === SEARCH) return null;
  const sub = (a, c) => (a - 2 * best + c > 0 ? (a - c) / (2 * (a - 2 * best + c)) : 0);
  return [x, y, bx + sub(cost(bx - 1, by), cost(bx + 1, by)), by + sub(cost(bx, by - 1), cost(bx, by + 1))];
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

/**
 * target, master: { data (rgb), W, H }. hood: [left, right, bottom] in the
 * master's frame. Returns { out, note }.
 */
export function alignTo(target, master, hood) {
  const { W, H } = master;
  const mg = grey(master), tg = grey(target), pts = corners(mg, W, H);
  const all = pts.map((p) => match(mg, tg, W, H, p)).filter(Boolean);

  // 1. perspective, refitted without the points that disagree (a leaf, a knob)
  let keep = all, at;
  for (let pass = 0; pass < 6; pass++) {
    at = perspective(keep, W, H);
    const err = all.map(([x, y, dx, dy]) => Math.hypot(at(x, y)[0] - x - dx, at(x, y)[1] - y - dy));
    const limit = Math.max(1, 2.5 * median(err));
    keep = all.filter((_, i) => err[i] < limit);
  }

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
  const uncovered = new Float32Array(W * H); // 1 where the moved render has no pixel
  for (let y = 0; y < H; y++)
    for (let x = 0; x < W; x++) {
      let [a, b] = at(x, y);
      a += grid(gx, gw, x / G, y / G);
      b += grid(gy, gw, x / G, y / G);
      uncovered[y * W + x] = Math.min(1, Math.max(0, -a, -b, a - W + 1, b - H + 1));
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
  const [hl, hr, ht, hb] = [hood[0] * W, hood[1] * W, HOOD_TOP * H, hood[2] * H];
  for (let y = 0; y < H; y++)
    for (let x = 0; x < W; x++) {
      const away = Math.min(1, Math.hypot(Math.max(hl - x, x - hr, 0), Math.max(ht - y, y - hb, 0)) / 60);
      const o = (y * W + x) * 3, u = uncovered[y * W + x];
      for (let c = 0; c < 3; c++) {
        const d = grid(shift[c], cw, Math.max(0, x / C - 0.5), Math.max(0, y / C - 0.5));
        const v = out[o + c] + d * away * Math.min(1, out[o + c] / 150);
        out[o + c] = Math.min(255, Math.max(0, v * (1 - u) + master.data[o + c] * u + 0.5));
      }
    }

  const og = grey({ data: out, W, H });
  const drift = (m) => median(m.map(([, , dx, dy]) => Math.hypot(dx, dy)));
  const before = drift(all), after = drift(pts.map((p) => match(mg, og, W, H, p)).filter(Boolean));
  if (after > MAX_DRIFT) throw new Error(`still ${after.toFixed(1)}px off the master after alignment: a different drawing, not a shifted one`);
  return { out, note: `drift ${before.toFixed(1)}px -> ${after.toFixed(1)}px` };
}
