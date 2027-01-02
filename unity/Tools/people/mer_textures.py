"""Scale and fin textures for the merfolk tails (original work, CC0). numpy + PIL only.

scales(path_col, path_nor, top, bottom, belly, w, h): a tail-wrapping scale texture. u runs around the tail (0 and 1
meet at the back), v runs from the waist (top of the image) to the fluke. Scales get smaller toward the fluke because
the tail narrows while the texture keeps the same scale count around; colour fades top -> bottom and is lighter
on the belly (u around 0.5 is the front).
fin(path_col, colour, w, h): see-through fin with branching rays and a scaled root (alpha in the PNG).
"""
import numpy as np
from PIL import Image


def _smooth(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def scales(path_col, path_nor, top, bottom, belly, w=512, h=1024, across=34, rows=72, seed=1):
    rng = np.random.default_rng(seed)
    v, u = np.mgrid[0:h, 0:w].astype(np.float32)
    u /= w; v /= h
    # Scale lattice: rows are offset by half a scale. Each scale is a rounded shield whose free edge hangs
    # 0.45 of a row over the next row; the row nearer the waist (smaller v) lies on top, as on a fish.
    gy = v * rows

    def scale_at(r_off):
        row = np.floor(gy) + r_off
        gx = u * across + 0.5 * (row % 2)
        col = np.floor(gx)
        fx = gx - col - 0.5                  # -0.5..0.5 across the scale
        fy = gy - row                        # 0 at the scale's root .. 1.45 at its tip
        r = np.sqrt((fx / 0.55) ** 2 + (np.maximum(fy - 0.55, 0) / 0.9) ** 2)
        inside = (fy >= 0) & (fy <= 1.45) & (r <= 1.0)
        hgt = np.clip(1.0 - r, 0, 1) * np.clip(fy / 0.5, 0, 1) ** 0.5
        return inside, hgt, r, fx, row, col

    in0, h0, r0, fx0, row0, col0 = scale_at(0)
    in1, h1, r1, fx1, row1, col1 = scale_at(-1)     # tip of the scale from the row above
    over = in1                                      # the row above lies on top where its tip reaches
    hgt = np.where(over, h1, np.where(in0, h0, 0.0))
    r = np.where(over, r1, r0)
    fx = np.where(over, fx1, fx0)
    row = np.where(over, row1, row0); col = np.where(over, col1, col0)
    rim = _smooth(r, 0.72, 1.0)                     # thin dark line along each scale's free edge
    jitter = rng.random((rows + 2, across + 2)).astype(np.float32)
    j = jitter[row.astype(int) % (rows + 2), col.astype(int) % (across + 2)]
    top = np.array(top, np.float32); bottom = np.array(bottom, np.float32); belly = np.array(belly, np.float32)
    # A living fish's markings (B2050: one even color with an airbrushed band read as printed cloth). Each scale has one color, taken
    # at its own middle: a dark back with a ragged edge, darker clouds and freckles down the flanks, and a pearly scale here and there.
    cu, cv = ((col + 0.5 - 0.5 * (row % 2)) / across) % 1.0, (row + 0.6) / rows
    wave = np.random.default_rng(1000 + seed)

    def clouds(lo, hi, n=14):                       # soft noise that runs on round the tail, with waves of lo to hi across it
        out = np.zeros_like(cu)
        for _ in range(n):
            k = wave.uniform(lo, hi); a = wave.uniform(0, 2 * np.pi)
            out += np.cos(2 * np.pi * (round(k * np.cos(a)) * cu + 1.9 * k * np.sin(a) * cv) + wave.uniform(0, 6.28))
        return out / np.sqrt(n / 2)
    broad, fine = clouds(1.5, 4), clouds(6, 13)
    flank = np.abs(cu - 0.5) * 2                    # 0 down the front, 1 down the back
    saddle = _smooth(flank + 0.10 * broad + 0.05 * fine + 0.05 * (j - 0.5), 0.60, 0.96)
    cloud = _smooth(broad + 0.45 * fine, 0.55, 1.9) * _smooth(flank, 0.22, 0.5) * (1 - 0.5 * saddle)
    odd = rng.random((rows + 2, across + 2)).astype(np.float32)[row.astype(int) % (rows + 2), col.astype(int) % (across + 2)]
    freckle = (odd < 0.02 + 0.15 * _smooth(fine, 0.4, 1.7)) * _smooth(flank, 0.3, 0.6)
    pearl = (odd > 0.95) * (1 - saddle) * (1 - _smooth(cv, 0.55, 0.8))
    grad = _smooth(cv + 0.045 * fine, 0.05, 0.95)[..., None]
    base = top * (1 - grad) + bottom * grad
    front = np.exp(-((cu - 0.5) / (0.165 + 0.025 * broad.clip(-1.5, 1.5))) ** 2)[..., None]   # belly band
    front = front * (1 - _smooth(v, 0.66, 0.86))[..., None]      # the pale belly ends above the fin: its root, dark all round, sat on it like a cuff
    base = base * (1 - 0.55 * front) + belly * 0.55 * front
    dark = np.maximum(np.maximum(0.44 * saddle, 0.34 * cloud), 0.38 * freckle)[..., None] * (1 - 0.7 * _smooth(cv, 0.82, 0.97))[..., None]      # the last scales stay the fluke's color
    base = base * (1 - dark) + bottom * 0.25 * dark
    base = base * (1 - 0.20 * pearl[..., None]) + (belly * 0.7 + 0.3) * 0.20 * pearl[..., None]
    base = base * (1.10 + 0.20 * (odd - 0.5))[..., None]
    shade = (0.72 + 0.38 * hgt + 0.10 * (j - 0.5))[..., None] * (1 - 0.3 * rim[..., None])
    # iridescent sheen: a little hue shift across each scale
    sheen = (0.06 * np.sin(fx * 6.0 + j * 6.28))[..., None] * np.array([-0.4, 0.6, 1.0], np.float32)
    rgb = np.clip(base * shade + sheen * 0.35, 0, 1)
    # waist: soft fade over the first 3% so the join to the skin is a blend, not a hard line
    Image.fromarray((rgb * 255).astype(np.uint8), 'RGB').save(path_col, quality=90)
    # normal map from the height field
    hh = hgt * 0.9 - rim * 0.5
    dx = np.roll(hh, -1, 1) - np.roll(hh, 1, 1)
    dy = np.roll(hh, -1, 0) - np.roll(hh, 1, 0)
    n = np.dstack([-dx * 2.0, dy * 2.0, np.ones_like(dx)])
    n /= np.linalg.norm(n, axis=2, keepdims=True)
    Image.fromarray(((n * 0.5 + 0.5) * 255).astype(np.uint8), 'RGB').save(path_nor)


def fin(path_col, colour, w=1024, h=1024, rays=24, root=None, path_nor=None, seed=5):
    """Fin texture (B2050). The rays fan out from (0.5, -0.15): the angle is the ray, the radius runs from the tail joint
    (0.15) to the trailing edge (1.1). Each ray splits in two and again in four on its way out, as a fish's do, with a thin
    see-through membrane between. The root keeps the tail's color and small scales and fades into the fin; the edge is
    frayed between the ray tips. path_nor also writes the relief of the rays and scales."""
    rng = np.random.default_rng(seed)
    v, u = np.mgrid[0:h, 0:w].astype(np.float32)
    u = (u + 0.5) / w - 0.5; v = (v + 0.5) / h
    rho = np.hypot(u, v + 0.15); phi = np.arctan2(u, v + 0.15)
    half = 0.42
    g = (phi / half * 0.5 + 0.5) * rays                       # 0..rays across the fan
    wob = 0.05 * np.sin(rho * 9 + np.floor(g) * 1.7)
    def lines(n, width, sharp=2.0):
        """n rays a unit; width in meters-like texture units, so a ray thins but never widens toward the edge."""
        q = (g + wob) * n
        d = np.abs(q - np.round(q)) / n * (2 * half / rays) * rho
        return np.exp(-(d / width) ** sharp)
    one = lines(1, 0.0042)
    two = lines(2, 0.0034) * _smooth(rho, 0.42, 0.62)
    four = lines(4, 0.0026) * _smooth(rho, 0.72, 0.92)
    ray = np.maximum(np.maximum(one * (1 - 0.35 * _smooth(rho, 0.6, 1.0)), two), four)
    joints = 1 - 0.16 * (np.sin(rho * 190) > 0.55)            # the little joints along each ray
    # scales running on from the tail over the fin's root, smaller and fainter until only rays are left
    gy = (rho - 0.1) * 18                                     # as tall and as narrow as the last scales of the tail (they were wide, low bricks)
    row = np.floor(gy); fy = gy - row
    def cell(r):
        g_ = phi / half * 9 + 0.5 * (r % 2)
        return g_ - np.floor(g_) - 0.5
    fx = cell(row)
    tip = np.hypot(fx / 0.5, np.maximum(fy - 0.35, 0) / 0.65)      # a round tip laid over the row below
    under = tip > 1
    fx = np.where(under, cell(row + 1), fx)
    sc = np.where(under, 0.30 + 0.25 * (1 - fy), np.clip(1.05 - np.abs(fx) * 1.1 - 0.35 * np.abs(fy - 0.45), 0, 1))
    edge = np.where(under, 1 - _smooth(tip, 1.0, 1.35), _smooth(tip, 0.84, 1.0))
    on = 1 - _smooth(rho + 0.05 * np.cos(phi * 9) + 0.05 * (1 - one), 0.38, 0.72)      # scaled flesh well out into the fin: it began as a bare sheet against the scaled tail (build 3769)
    c = np.array(colour, np.float32); r0 = np.array(root if root is not None else colour, np.float32)
    out = _smooth(rho, 0.2, 0.62)[..., None]
    base = r0 * (1 - out) + c * out
    mott = 0.06 * np.sin(phi * 23 + 5 * rho) * np.sin(rho * 17 + 2)
    far = _smooth(rho, 0.75, 1.08)[..., None]
    mem = base * (0.96 + mott[..., None]) + 0.10 * far         # the membrane pales where it thins
    rgb = mem * (1 - 0.42 * (ray * joints * (1 - on))[..., None])      # rays are darker and solid
    rgb = rgb * (1 - on[..., None]) + (base * (0.58 + 0.42 * sc[..., None]) * (1 - 0.42 * edge[..., None])) * on[..., None]
    # All the see-through is in this picture, none in the material's color: a material at 0.78 let the end of the tail show
    # through the root of the fin as a dark V (build 3769).
    alpha = 0.99 - 0.64 * _smooth(rho, 0.46, 0.98)
    alpha = np.maximum(alpha, (0.92 - 0.30 * far[..., 0]) * ray)
    alpha = np.maximum(alpha, 0.99 * on)
    # frayed edge: the membrane stops a little short of the ray tips, unevenly
    short = 1.085 - 0.035 * np.abs(np.sin((g + wob) * np.pi * 2)) - 0.02 * rng.random(rays + 3)[np.clip(np.floor(g), 0, rays + 2).astype(int)]
    alpha = alpha * np.maximum(1 - _smooth(rho, short - 0.03, short), ray * (1 - _smooth(rho, 1.07, 1.1)))
    # the root fades in over the end of the tail, scale by scale, so no cuff shows where the fin begins
    alpha = alpha * _smooth(rho + 0.03 * sc, 0.165, 0.205)
    Image.fromarray((np.dstack([np.clip(rgb, 0, 1), np.clip(alpha, 0, 1)]) * 255).astype(np.uint8), 'RGBA').save(path_col)
    if path_nor:
        hh = 0.9 * ray * (1 - on) * (1 - 0.4 * far[..., 0]) + (0.9 * sc - 0.45 * edge) * on
        dx = np.roll(hh, -1, 1) - np.roll(hh, 1, 1); dy = np.roll(hh, -1, 0) - np.roll(hh, 1, 0)
        n = np.dstack([-dx * 1.3, dy * 1.3, np.ones_like(dx)]); n /= np.linalg.norm(n, axis=2, keepdims=True)
        Image.fromarray(((n * 0.5 + 0.5) * 255).astype(np.uint8), 'RGB').resize((512, 512), Image.LANCZOS).save(path_nor)


def _edge_lines(me, size):
    """The tube top's sheets as they lie in the picture: for each, its columns and, per column, the picture row of its
    upper hem and of its lower hem. u runs across the body and v up or down it in every sheet of this pattern."""
    uv = me.uv_layers.active.data
    key = lambda l: (round(uv[l].uv[0], 4), round(uv[l].uv[1], 4))
    up, edges = {}, {}
    def root(a):
        while up.setdefault(a, a) != a: a = up[a]
        return a
    for p in me.polygons:
        ls = list(p.loop_indices); ks = [key(l) for l in ls]
        for a, b in zip(ks, ks[1:]): up[root(a)] = root(b)
        for a, b, la, lb in zip(ks, ks[1:] + ks[:1], ls, ls[1:] + ls[:1]):
            edges.setdefault(tuple(sorted((a, b))), []).append((la, lb, p))
    sheets = {}
    for (a, b), use in edges.items():
        if len(use) != 1 or abs(a[0] - b[0]) < abs(a[1] - b[1]): continue      # an open edge that runs across: a hem
        la, lb, p = use[0]
        z = sum(me.vertices[me.loops[l].vertex_index].co.z for l in (la, lb)) / 2
        sheets.setdefault(root(a), []).append((a, b, z))
    out = []
    for es in sheets.values():
        zs = [e[2] for e in es]
        if max(zs) - min(zs) < 0.1: continue                                     # the folded rims, a plain strip each
        mid = (max(zs) + min(zs)) / 2
        u0, u1 = min(min(e[0][0], e[1][0]) for e in es), max(max(e[0][0], e[1][0]) for e in es)
        cols = np.arange(max(0, int(u0 * size) - 3), min(size, int(u1 * size) + 4))
        lines = []
        for top in (True, False):
            pts = sorted({q for e in es if (e[2] > mid) == top for q in e[:2]})
            lines.append(np.interp((cols + 0.5) / size, [q[0] for q in pts], [q[1] for q in pts]))
        out.append((cols, (1 - lines[0]) * size, (1 - lines[1]) * size))
    return out


def gathered(path_col, path_nor, colour, me, size=1024, seed=3, per_m=1384.0):
    """Soft cloth for the mermaids' tops (B2050: the basket weave read as a checked tablecloth): a fine plain weave drawn
    into gathers that run down from the upper hem and up from the lower one and stretch smooth over the chest, with a
    turned, stitched hem at both edges and a row of small shell beads along the upper one. per_m: pixels to a meter."""
    rng = np.random.default_rng(seed)
    hgt = np.zeros((size, size), np.float32); bead = np.zeros_like(hgt); dark = np.zeros_like(hgt)
    def noise1(n, wave):                                                         # smooth noise along a line, -1..1
        k = max(4, int(n / wave) + 3); a = rng.uniform(-1, 1, k)
        t = np.arange(n) / wave; i = t.astype(int); f = t - i; f = f * f * (3 - 2 * f)
        return a[i] * (1 - f) + a[i + 1] * f
    for cols, top, bot in _edge_lines(me, size):
        n = len(cols); span = bot - top                                          # signed: some sheets lie upside down
        sgn = np.sign(np.median(span)); L = np.abs(span)
        y0 = int(max(0, min(top.min(), bot.min()) - 4)); y1 = int(min(size, max(top.max(), bot.max()) + 5))
        yy = np.arange(y0, y1)[:, None] + 0.5
        d_top = (yy - top[None]) * sgn                                           # pixels down from the upper hem
        d_bot = L[None] - d_top
        s = np.clip(d_top / np.maximum(L[None], 1), 0, 1)
        folds = np.zeros((y1 - y0, n), np.float32)
        for wave, amp in ((0.030, 1.0), (0.017, 0.8), (0.009, 0.45)):
            a, b = noise1(n + 80, wave * per_m), noise1(n + 80, wave * per_m)     # the gathers at each hem are their own
            drift = 14 * np.sin(s * 2.2 + wave * 90)                              # and wander a little on their way
            x = np.clip(np.arange(n)[None] + 40 + drift, 0, n + 78)
            i = x.astype(int); f = x - i
            at = lambda q: q[i] * (1 - f) + q[np.minimum(i + 1, n + 79)] * f
            fa = np.exp(-(s / 0.34) ** 1.5); fb = np.exp(-((1 - s) / 0.36) ** 1.5)
            folds += amp * (at(a) * (0.38 + 0.8 * fa) * (1 - fb) + at(b) * (0.38 + 0.8 * fb) * (1 - fa))
        h = 5.0 * folds
        hem = 0.011 * per_m
        for d in (d_top, d_bot):                                                 # a turned hem, flat and a little proud, and its stitch line
            flat = np.clip((hem - d) / 3.0 + 0.5, 0, 1)
            h = h * (1 - 0.75 * flat) + 2.0 * flat
            stitch = np.exp(-((d - hem + 3.0) / 1.1) ** 2) * (np.sin(np.arange(n)[None] * 2 * np.pi / 6.5) > -0.2)
            h -= 1.0 * stitch; dark[y0:y1, cols] = np.maximum(dark[y0:y1, cols], 0.3 * stitch + 0.28 * np.exp(-((d - hem - 1.0) / 1.6) ** 2))
        pitch = 0.0095 * per_m; r = 0.0026 * per_m
        bx = (np.arange(n)[None] % pitch) - pitch / 2
        q = np.sqrt(np.clip(1 - (bx ** 2 + (d_top - 0.0062 * per_m) ** 2) / r ** 2, 0, 1))
        ins = (d_top > -4) & (d_bot > -4)
        hgt[y0:y1, cols] = np.where(ins, h + 4.0 * q, hgt[y0:y1, cols]); bead[y0:y1, cols] = np.where(ins, np.clip(q * 2.2, 0, 1), bead[y0:y1, cols])
    y, x = np.mgrid[0:size, 0:size].astype(np.float32)                            # the weave: threads 1.5 mm apart, seen only close up
    weave = 0.5 * np.sin(x * np.pi) * np.cos(y * np.pi) + 0.35 * (rng.random((size, 1)) + rng.random((1, size)) - 1) + 0.3 * (rng.random((size, size)) - 0.5)
    f = np.fft.fftfreq(size)                                                      # the height without its folds (blurred over 9 pixels)
    low = np.fft.ifft2(np.fft.fft2(hgt) * np.exp(-2 * (np.pi * 9) ** 2 * (f[None] ** 2 + f[:, None] ** 2))).real
    shade = 0.86 + 0.045 * np.clip(hgt - low, -5, 4) + 0.07 * weave - dark
    rgb = np.array(colour, np.float32) * np.clip(shade, 0.3, 1.15)[..., None]
    rgb = rgb * (1 - bead[..., None]) + np.array((0.86, 0.80, 0.70), np.float32) * (0.72 + 0.28 * bead[..., None]) * bead[..., None]
    Image.fromarray((np.clip(rgb, 0, 1) * 255).astype(np.uint8), 'RGB').save(path_col, quality=90)
    hh = hgt + 0.25 * weave
    dx, dy = (np.roll(hh, -1, 1) - np.roll(hh, 1, 1)) * 0.5, (np.roll(hh, -1, 0) - np.roll(hh, 1, 0)) * 0.5
    nor = np.dstack([-dx, dy, np.ones_like(dx)])
    nor /= np.linalg.norm(nor, axis=2, keepdims=True)
    Image.fromarray(((nor * 0.5 + 0.5) * 255).astype(np.uint8), 'RGB').save(path_nor)


def weave(path_col, path_nor, colour, size=1024, step=8, seed=3):
    """A basket weave of flat sea-grass strands for the mermaids' tops, `step` pixels a strand (about half a centimeter on the body).
    It looks the same whichever way up a piece of the pattern lies, and it repeats across the edges of the image."""
    rng = np.random.default_rng(seed)
    y, x = np.mgrid[0:size, 0:size].astype(np.float32)
    n = size // step
    cx, cy = (x // step).astype(int), (y // step).astype(int)
    fx, fy = (x % step + 0.5) / step - 0.5, (y % step + 0.5) / step - 0.5      # -0.5..0.5 across each crossing
    flat = (cx + cy) % 2 == 0                                                  # the strand running across lies on top
    along, across = np.where(flat, fx, fy), np.where(flat, fy, fx)
    hgt = np.cos(along * np.pi * 0.9) * (0.45 + 0.55 * np.cos(across * np.pi * 0.92))
    fibre = np.cos(across * np.pi * 4) * 0.05                                  # fine threads along the strand
    strand = np.where(flat, rng.random(n)[cy], rng.random(n)[cx]).astype(np.float32)
    patch = rng.random((n, n)).astype(np.float32)[cy, cx]
    shade = 0.62 + 0.42 * hgt + fibre + 0.16 * (strand - 0.5) + 0.08 * (patch - 0.5)
    rgb = np.clip(np.array(colour, np.float32) * shade[..., None], 0, 1)
    Image.fromarray((rgb * 255).astype(np.uint8), 'RGB').save(path_col, quality=90)
    hh = hgt + fibre
    dx, dy = np.roll(hh, -1, 1) - np.roll(hh, 1, 1), np.roll(hh, -1, 0) - np.roll(hh, 1, 0)
    nor = np.dstack([-dx * 1.4, dy * 1.4, np.ones_like(dx)])
    nor /= np.linalg.norm(nor, axis=2, keepdims=True)
    Image.fromarray(((nor * 0.5 + 0.5) * 255).astype(np.uint8), 'RGB').save(path_nor)
