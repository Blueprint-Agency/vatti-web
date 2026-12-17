// The side views: the master's room with each model's own hood in it, as
// scripts/visualiser-align.mjs does for the fronts.
//
// Seen from the side, the cabinet line and the light strip under it run downhill
// behind the hood, and the renders sit tens of pixels apart rather than a few.
// So, beyond what the fronts need:
//
//   - a rough fit at half size finds where to start looking (coarse);
//   - the door seams above the hood, the cabinet line and the light strip are
//     measured on both sides of the hood and made to meet the master's;
//   - above the cabinet line only the hood itself is kept, found by how far it is
//     from plain door. The door the master's own hood hid is filled from the
//     plain door just above it;
//   - the soap bottle and plant right of the hob always come from the master.
//
// Each kitchen's geometry is data: "side" under "align" in
// data/visualiser-fixes.json. All in px of a 2688-wide frame:
//
//   edge   the cabinet line, as points [x, y] joined up
//   band   rows above the line, [from, to], that hold plain door and its seams
//   gap    from the line down to the light strip, [left, right] of the hood
//   reach  how far to look for the line and the strip
//   up     how far above the line a hood can stand
//   fill   how much of the door above that to repeat when filling
//   tone   how far from plain door a pixel must be to count as hood
//   down   how much lower than Modern Grey's the soap bottle starts
import { align, coarse, grey } from "./visualiser-align.mjs";

const in01 = (v) => Math.min(1, Math.max(0, v));

// Straight lines through points [x, value], flat beyond the ends.
function along(pts, x) {
  if (!pts.length) return 0;
  if (x <= pts[0][0]) return pts[0][1];
  for (let i = 1; i < pts.length; i++)
    if (x <= pts[i][0]) {
      const [a, u] = pts[i - 1], [b, v] = pts[i];
      return u + ((x - a) / (b - a)) * (v - u);
    }
  return pts.at(-1)[1];
}

// The height of the cabinet line at column X; its end pieces run on.
const edgeOf = (points) => (X, W) => {
  const s = 2688 / W, x = X * s;
  let i = 1;
  while (i < points.length - 1 && x > points[i][0]) i++;
  const [a, u] = points[i - 1], [b, v] = points[i];
  return (u + ((x - a) / (b - a)) * (v - u)) / s;
};

// The columns of the door seams above the line, to a fraction of a pixel.
function seams(g, W, edge, [from, to]) {
  const x0 = (0.3 * W) | 0, x1 = (0.79 * W) | 0, p = [];
  for (let x = x0; x < x1; x++) {
    const e = Math.round(edge(x, W));
    let s = 0;
    for (let y = e - from; y < e - to; y++) s += g[y * W + x];
    p.push(s / (from - to));
  }
  // how much darker than the door on either side
  const depth = p.map((v, i) => {
    let a = 0, n = 0;
    for (let k = 8; k <= 14; k++) for (const q of [i - k, i + k]) if (p[q] !== undefined) (a += p[q]), n++;
    return a / n - v;
  });
  const out = [];
  for (let i = 4; i < depth.length - 4; i++) {
    if (depth[i] <= 12 || depth[i] !== Math.max(...depth.slice(i - 4, i + 5))) continue;
    let s = 0, w = 0;
    for (let k = -3; k <= 3; k++) {
      const v = Math.max(0, depth[i + k]);
      (s += v * (i + k)), (w += v);
    }
    out.push(x0 + s / w);
  }
  return out;
}

// How far down t is from m around column c, over rows lo to hi below the line.
function dropAt(m, t, W, edge, c, lo, hi, reach) {
  const cost = {};
  let best = Infinity, at = 0;
  for (let d = -reach; d <= reach; d++) {
    let s = 0, n = 0;
    for (let x = c - 16; x <= c + 16; x += 4) {
      const e = Math.round(edge(x, W));
      for (let y = e + lo; y < e + hi; y++) (s += (m[y * W + x] - t[(y + d) * W + x]) ** 2), n++;
    }
    cost[d] = s / n;
    if (cost[d] < best) (best = cost[d]), (at = d);
  }
  const a = cost[at - 1], b = cost[at + 1];
  return a === undefined || b === undefined ? at : at + (a - b) / (2 * (a - 2 * best + b) + 1e-9);
}

/**
 * target, master: { data (rgb), W, H }, and halfTarget, halfMaster the same at
 * half size; hood, masterHood: their boxes in the master's frame; side: the
 * kitchen's geometry, above. Returns { out, note }.
 */
export function lockSide({ target, master, halfTarget, halfMaster, hood, masterHood, side }) {
  const { W, H } = master, mg = grey(master), edge = edgeOf(side.edge);
  const view = {
    inZone: (x, y, W, H) => x > 0.3 * W && x < 0.73 * W && y > edge(x, W) - 28 && y < 0.56 * H,
    hoodTop: edge,
    search: 16,
    maxDrift: 1.5,
  };
  const from = coarse(halfTarget, halfMaster, { ...view, search: 30 }, 2);
  const L = (Math.min(hood[0], masterHood[0]) - 0.006) * W, R = (Math.max(hood[1], masterHood[1]) + 0.006) * W;

  // the seams, then the line and the strip on both sides of the hood
  let og = grey({ data: align(target, master, hood, { view, from }).out, W, H });
  const theirs = seams(og, W, edge, side.band);
  const sx = seams(mg, W, edge, side.band)
    .filter((x) => x > 950 && x < R - 60)
    .map((x) => [x, theirs.map((q) => q - x).sort((a, b) => Math.abs(a) - Math.abs(b))[0]])
    .filter(([, d]) => Math.abs(d) < 45);
  og = grey({ data: align(target, master, hood, { view, from, extra: (x) => [along(sx, x), 0] }).out, W, H });
  const cl = Math.round(L - 24), cr = Math.round(R + 24), [gl, gr] = side.gap;
  const drop = (c, lo, hi) => [c, dropAt(mg, og, W, edge, c, lo, hi, side.reach)];
  const line = [drop(cl, -24, 30), drop(cr, -24, 30)];
  const strip = [drop(cl, gl - 24, gl + 26), drop(cr, gr - 18, gr + 24)];
  const { out, note } = align(target, master, hood, {
    view,
    from,
    extra: (x, y) => {
      const k = in01((y - edge(x, W)) / along([[cl, gl], [cr, gr]], x));
      return [along(sx, x), along(line, x) * (1 - k) + along(strip, x) * k];
    },
  });

  // the master everywhere but the hood and a soft-edged patch of wall around it
  const src = master.data, { up, fill, tone, down } = side;
  const B = Math.max(hood[2] + 0.012, masterHood[2] + 0.045) * H;
  const copy = (o) => src.copy(out, o, o, o + 3);
  for (let x = 0; x < W; x++) {
    const across = 1 - in01(Math.max(L - x, x - R) / 40);
    const e = edge(x, W), top = Math.round(e - up), cut = Math.ceil(e - 4);
    if (!across) {
      for (let y = 0; y < H; y++) copy((y * W + x) * 3);
      continue;
    }
    // plain door from the top of the patch to the line, without the master's hood
    const own = in01((x - masterHood[0] * W + 10) / 10) * in01((masterHood[1] * W + 10 - x) / 10), door = [];
    for (let y = top; y < cut; y++) {
      const from = (top - (fill - Math.abs(fill - ((y - top) % (2 * fill))))) * W + x;
      door[y] = [0, 1, 2].map((c) => src[(y * W + x) * 3 + c] * (1 - own) + src[from * 3 + c] * own);
    }
    // the hood above the line, followed up until it breaks: a handle is not hood
    const keep = [];
    for (let y = cut - 1, bare = 0; y >= top; y--) {
      const o = (y * W + x) * 3, a = in01((Math.max(...door[y].map((v, c) => Math.abs(out[o + c] - v))) - tone) / 14);
      bare = a < 0.35 ? bare + 1 : 0;
      keep[y] = bare >= 3 || (y < cut - 1 && keep[y + 1] < 0) ? -1 : a;
    }
    for (let y = 0; y < H; y++) {
      const o = (y * W + x) * 3, low = 1 - in01((y - B) / 40);
      const k = y < top ? 0 : across * low * (1 - in01((x - 1785) / 25) * in01((y - 765 - down) / 20));
      if (!k) {
        copy(o);
        continue;
      }
      const a = y < cut ? Math.max(0, keep[y]) : 1;
      for (let c = 0; c < 3; c++) {
        const behind = y < cut ? door[y][c] : src[o + c];
        out[o + c] = (out[o + c] * a + behind * (1 - a)) * k + src[o + c] * (1 - k) + 0.5;
      }
    }
  }
  return { out, note };
}
