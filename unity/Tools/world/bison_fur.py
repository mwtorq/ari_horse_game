"""The bison's own coat (B1984): a fur picture painted over its body, and a sheet of woolly tufts for its cape.

The bison used the game's buckskin horse coat darkened, which read near black in the game, and hair cards cut from the
solid root half of a horse's mane, which read as flat planks. Both are painted here instead, from nothing but noise.
Used by build_bison.py."""
import math, os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

TILES = 4                                                    # tufts side by side on the sheet, tips down
SHADES = np.array([[0.53, 0.375, 0.245], [0.44, 0.31, 0.205], [0.34, 0.235, 0.16], [0.25, 0.17, 0.118]])   # one shade each, tan to near black


def _noise(p, seed=0):
    """Smooth value noise in -1..1 at points p (n, 3)."""
    i = np.floor(p).astype(np.int64)
    f = p - i
    f = f * f * (3 - 2 * f)
    out = np.zeros(len(p))
    for dx in (0, 1):
        for dy in (0, 1):
            for dz in (0, 1):
                h = ((i[:, 0] + dx) * 374761393 + (i[:, 1] + dy) * 668265263 + (i[:, 2] + dz) * 2147483647 + seed * 1274126177) & 0xFFFFFFFF
                h = ((h ^ (h >> 13)) * 1274126177) & 0xFFFFFFFF
                h = (h ^ (h >> 16)) & 0xFFFF
                w = (f[:, 0] if dx else 1 - f[:, 0]) * (f[:, 1] if dy else 1 - f[:, 1]) * (f[:, 2] if dz else 1 - f[:, 2])
                out += w * (h / 32767.5 - 1)
    return out


def sheet(path, seed=1984):
    """Four tufts of crimped wool, each a few locks that taper to points, roots across the top. Each tuft has its own shade."""
    rng = np.random.default_rng(seed)
    W, H, S = 1024, 512, 2
    col = Image.new("RGB", (W * S, H * S), (116, 92, 70))
    al = Image.new("L", (W * S, H * S), 0)
    dc, da = ImageDraw.Draw(col), ImageDraw.Draw(al)
    cw = W * S / TILES
    for k in range(TILES):
        # Matted curls (B1984): strands that start at their own heights, so no straight root edge shows, kink as wool does and end
        # loose. Each lock has its own shade and each strand its own, or the tuft is one smooth wedge, a wood chip on a hide.
        # Build 3770: nine locks as wide as the card ran into one solid board with straight sides. Now each tuft is seven or eight
        # thin locks side by side, close at the root and apart below, every one its own length, twisting as it hangs.
        n = 7 + k % 2
        locks = [((i + 0.5 + rng.uniform(-0.3, 0.3)) / n * 0.70 + 0.15, rng.uniform(0.50, 0.97) * (1 - 0.30 * abs((i + 0.5) / n * 2 - 1) ** 2), rng.uniform(-0.16, 0.16),
                  rng.uniform(0.74, 1.18), rng.uniform(0, 6.28), rng.uniform(1.3, 2.4)) for i in range(n)]
        strands = []
        for s in range(900):
            lk = locks[rng.integers(len(locks))]
            strands.append((rng.random(), lk, lk[1] * rng.uniform(0.60, 1.06), rng.normal(0, 1)))
        strands.sort(key=lambda q: q[0])
        for depth, (lx, _, lean, tone, lph, lfr), ln, off in strands:
            ph, am, fr = lph + rng.normal(0, 0.5), rng.uniform(0.018, 0.045), lfr + rng.normal(0, 0.25)
            t0 = min(0.6, 0.36 * rng.random() + 0.42 * abs(lx + 0.06 * off - 0.5) ** 1.5 / 0.35 + abs(0.05 * rng.normal()))      # the root edge is a ragged arch, never a straight cut
            pts = []
            for q in range(49):
                t = t0 + (1 - t0) * q / 48
                spread = 0.050 * max(0.0, 1 - t) ** 0.8 + 0.013 * (1 + 0.5 * math.sin(lph + t * 9))      # a lock narrows, swelling where its curl turns to the light
                x = lx + lean * t * t + off * spread + 0.026 * math.sin(lph + t * lfr * 6.28) * t + 0.5 * am * math.sin(ph + t * fr * 6.28) * (0.35 + t)
                x = min(max(x, 0.02), 0.98)
                pts.append(((k + x) * cw, t * min(ln, 0.98) * H * S))
            g = tone * (0.42 + 0.74 * depth ** 0.8 + rng.uniform(-0.16, 0.16))
            warm = rng.uniform(-0.05, 0.05)
            c = tuple(int(max(0, min(255, 255 * g * v * (1 + w_ * warm)))) for v, w_ in zip(SHADES[k], (1, 0, -1)))
            w = 3 if depth < 0.6 else 2
            dc.line(pts, fill=c, width=w, joint="curve")
            da.line(pts, fill=255, width=w, joint="curve")
    # the color runs on past the cut edge, so no pale or dark line shows round a strand
    a = np.asarray(al, float) / 255
    c = np.asarray(col, float)
    blur = np.stack([np.asarray(Image.fromarray((c[..., i] * a).astype(np.uint8)).filter(ImageFilter.GaussianBlur(9)), float) for i in range(3)], -1)
    wa = np.asarray(Image.fromarray((a * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(9)), float)[..., None] / 255
    fill = np.where(wa > 0.02, blur / np.maximum(wa, 0.02), np.array([90, 64, 44]))
    c = c * a[..., None] + np.clip(fill, 0, 255) * (1 - a[..., None])
    # darker at the roots, where the wool is deep
    yy = np.linspace(0, 1, H * S)[:, None, None]
    c = c * (0.72 + 0.36 * np.clip(yy * 1.6, 0, 1))
    out = Image.fromarray(np.dstack([np.clip(c, 0, 255), a * 255]).astype(np.uint8), "RGBA").resize((W, H), Image.LANCZOS)
    out.save(path, optimize=True)


def paint(tris, uvs, zones, dpath, npath, size=2048):
    """tris (n, 3, 3) posed points, uvs (n, 3, 2), zones(points) -> color (n, 3) 0..1, wool 0..1. Writes color and relief."""
    P = np.full((size, size, 3), np.nan)
    px = uvs * np.array([size, -size]) + np.array([0, size])
    for t, q in zip(tris, px):
        x0, y0 = np.floor(q.min(0) - 2).astype(int); x1, y1 = np.ceil(q.max(0) + 2).astype(int)
        x0, y0, x1, y1 = max(x0, 0), max(y0, 0), min(x1, size - 1), min(y1, size - 1)
        if x1 < x0 or y1 < y0:
            continue
        d = (q[1, 0] - q[0, 0]) * (q[2, 1] - q[0, 1]) - (q[2, 0] - q[0, 0]) * (q[1, 1] - q[0, 1])
        if abs(d) < 1e-9:
            continue
        X, Y = np.meshgrid(np.arange(x0, x1 + 1) + 0.5, np.arange(y0, y1 + 1) + 0.5)
        b = ((X - q[0, 0]) * (q[2, 1] - q[0, 1]) - (q[2, 0] - q[0, 0]) * (Y - q[0, 1])) / d
        c = ((q[1, 0] - q[0, 0]) * (Y - q[0, 1]) - (X - q[0, 0]) * (q[1, 1] - q[0, 1])) / d
        a = 1 - b - c
        m = 2.0 / max(1.0, math.sqrt(abs(d)))                 # a couple of pixels past the edge, against seams
        inside = (a > -m) & (b > -m) & (c > -m)
        full = (a >= 0) & (b >= 0) & (c >= 0)
        sub = P[y0:y1 + 1, x0:x1 + 1]
        pts = a[..., None] * t[0] + b[..., None] * t[1] + c[..., None] * t[2]
        put = inside & (full | np.isnan(sub[..., 0]))
        sub[put] = pts[put]
    ok = ~np.isnan(P[..., 0])
    p = P[ok]
    p = np.stack([np.abs(p[:, 0]), p[:, 1], p[:, 2]], 1)
    col, wool = zones(p)
    # short hair lies back and down; wool lies down and curls
    fl = np.array([0.1, 0.62, -0.78]); fl /= np.linalg.norm(fl)
    fw = np.array([0.12, 0.2, -0.97]); fw /= np.linalg.norm(fw)

    def frame(f):
        b = np.cross(f, [1.0, 0, 0]); b /= np.linalg.norm(b)
        return b, np.cross(f, b)

    def hair(f, crimp, wide):
        b, c = frame(f)
        A, B, C = p @ f, p @ b, p @ c
        wob = _noise(np.stack([A * 9, B * 14, C * 14], 1), 5)
        B = B + crimp * np.sin(A * 75 + wob * 5) + 0.02 * wob
        C = C + crimp * np.cos(A * 70 + wob * 5)
        s1 = _noise(np.stack([A * 16, B * wide, C * wide], 1), 1)
        s2 = _noise(np.stack([A * 30, B * wide * 2.3, C * wide * 2.3], 1), 2)
        cl = _noise(np.stack([A * 9, B * wide * 0.3, C * wide * 0.3], 1), 3)
        return 0.5 * s1 + 0.35 * s2, cl
    s_s, s_c = hair(fl, 0.0008, 150.0)
    w_s, w_c = hair(fw, 0.006, 95.0)
    strand = s_s * (1 - wool) + w_s * wool
    clump = 0.35 * s_c * (1 - wool) + w_c * wool
    broad = _noise(p * 3.3, 9) * 0.6 + _noise(p * 8.0, 10) * 0.4
    curl = np.clip(-w_c - 0.25, 0, 1.2) * wool                          # the shade down between the matted locks
    lum = 1 + (0.20 + 0.14 * wool) * strand + (0.07 + 0.20 * wool) * clump - 0.16 * curl + 0.10 * broad
    rgb = np.clip(col * lum[:, None], 0, 1)
    img = np.tile(np.array([0.30, 0.21, 0.14]), (size, size, 1))
    img[ok] = rgb
    Image.fromarray((img * 255).astype(np.uint8)).save(dpath, quality=88)
    h = np.zeros((size, size)); h[ok] = (0.6 + 0.25 * wool) * strand + (0.4 + 1.5 * wool) * clump
    gx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)); gy = (np.roll(h, -1, 0) - np.roll(h, 1, 0))
    edge = ok & np.roll(ok, 1, 0) & np.roll(ok, -1, 0) & np.roll(ok, 1, 1) & np.roll(ok, -1, 1)
    gx, gy = np.where(edge, gx, 0) * 0.9, np.where(edge, gy, 0) * 0.9
    n = np.stack([-gx, gy, np.ones_like(h)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    Image.fromarray(((n * 0.5 + 0.5) * 255).astype(np.uint8)).save(npath, quality=88)
    print("painted", dpath, "covered %.0f%%" % (100 * ok.mean()))
