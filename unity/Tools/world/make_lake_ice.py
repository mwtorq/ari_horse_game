"""The Frozen Lake's ice, drawn from noise (B1984, Jan 1, 2027: in build 3743 the lake read as a blank white sheet).

Writes into Assets/World/Art/Textures/Town:
  - lake_ice_diff.jpg (2048 px): the whole lake in one picture, 200 m across, which is the builder's UVS for
    t_lake_ice (build_town_art.py, c_frozenlake). About 10 cm to a pixel.
  - lake_ice_mask.png (512 px): how shiny each part is, in the alpha channel (red, the metal channel, is 0), used
    the way the shop goods' mask is (WorldTown.cs, Mat()).
  - lake_ice_grain.jpg (512 px, seamless): fine frost grain, laid over the picture 40 times across (5 m to a tile,
    about 1 cm to a pixel) as the material's detail map, so the ice under the feet is not a blur. Its average is the
    detail map's neutral gray and it holds nothing broader than half a meter, so it shows no repeat from far off.
Drawn here from noise, so it carries no license. What is on the ice:
  - wind-packed snow lying in long drifts down the wind's line, with feathered edges, thicker toward the shore;
  - frosted gray blue ice between the drifts, rimed whiter in broad patches;
  - windows of clear dark ice where the wind swept the lake bare, with hairline cracks and specks of trapped air;
  - long white pressure cracks with side cracks;
  - trails trodden from the shore to the four ice-fishing huts and between them, slush around each fishing hole,
    and a few old holes frozen over.
The picture is laid out so that it wraps at the lake's middle (the model's UVs are its own x and y over 200 m), and
the huts and holes sit where make_world.py and c_frozenlake put them: keep HUTS and hole_spots() in step with both.

Run:  python3 -I unity/Tools/world/make_lake_ice.py   (numpy and pillow; about 15 s)
"""
import math
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

N = 2048
SIZE = 200.0                          # meters across the picture
PX = N / SIZE                         # pixels per meter
R = 100.0                             # the lake's radius
WIND = 0.44                           # the wind's line, as in c_frozenlake
# make_world.py's four ice huts, in the model's own x and y (the world's x and z turned half around)
HUTS = ((40.0, -10.0), (12.0, 35.0), (-25.0, -20.0), (-48.0, 18.0))
ENTRY = (99.0, -12.0)                 # where the trail from the tundra comes onto the ice
HERE = os.path.dirname(os.path.abspath(__file__))
TEX = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town"))


def hole_spots():
    """A fishing hole 2.6 m from each hut, on the side toward the lake's middle."""
    out = []
    for x, y in HUTS:
        d = math.hypot(x, y)
        out.append((x - 2.6 * x / d, y - 2.6 * y / d))
    return out


def main():
    rng = np.random.default_rng(750)
    jj, ii = np.mgrid[0:N, 0:N]
    X = ((ii + 0.5) / PX - R).astype(np.float32)          # the model's x: columns
    Y = (R - (jj + 0.5) / PX).astype(np.float32)          # the model's y: rows run down
    rad = np.hypot(X, Y)
    fr = np.fft.fftfreq(N) * N
    KX, KY = np.meshgrid(fr, fr)

    def noise(kmin, kmax, power, stretch=1.0):
        """Noise of waves kmin to kmax across the picture; stretch > 1 draws it out along the wind's line."""
        ca, sa = math.cos(WIND), -math.sin(WIND)          # rows run down, so the wind's line turns over
        ku, kv = KX * ca + KY * sa, -KX * sa + KY * ca
        k = np.sqrt((ku * stretch) ** 2 + kv ** 2)
        band = (k >= kmin) & (k <= kmax)
        amp = np.zeros_like(k)
        amp[band] = k[band] ** -power
        spec = amp * (rng.normal(size=k.shape) + 1j * rng.normal(size=k.shape))
        h = np.real(np.fft.ifft2(spec)).astype(np.float32)
        return (h - h.mean()) / (h.std() + 1e-9)

    def step(e0, e1, x):
        t = np.clip((x - e0) / (e1 - e0), 0.0, 1.0)
        return t * t * (3 - 2 * t)

    def mix(a, b, t):
        return a + (b - a) * t[..., None]

    def rgb(r, g, b):
        return np.array([r, g, b], dtype=np.float32)

    def xy(p):                                            # a model point on the double-size drawing sheet
        return ((p[0] + R) * PX * 2, (R - p[1]) * PX * 2)

    def sheet():
        return Image.new("L", (N * 2, N * 2), 0)

    def shrink(im, blur=0.0):
        if blur:
            im = im.filter(ImageFilter.GaussianBlur(blur))
        return np.asarray(im.resize((N, N), Image.LANCZOS), dtype=np.float32) / 255.0

    # where the snow lies: long streaks down the wind, feathered at small scale, deep along the shore
    S = noise(2.5, 40, 1.5, 3.0) + 0.30 * noise(30, 260, 1.0, 2.2) + 0.10 * noise(200, 900, 0.6, 1.5)
    inner = S[rad < 84]
    t_clear, t_snow = np.percentile(inner, 23), np.percentile(inner, 69)
    S = S + 2.6 * (t_snow - t_clear) * step(84.0, 97.0, rad)
    snow = step(t_snow - 0.05, t_snow + 0.07, S)
    clear = 1 - step(t_clear - 0.10, t_clear + 0.12, S)

    frost = step(-0.5, 0.9, noise(3, 90, 1.25))
    ice = mix(rgb(0.53, 0.69, 0.81), rgb(0.76, 0.85, 0.91), frost)
    ice *= (1 + 0.03 * noise(150, 900, 0.5))[..., None]
    deep = mix(rgb(0.09, 0.21, 0.31), rgb(0.19, 0.35, 0.46), step(-1.0, 1.0, noise(4, 60, 1.3)))
    col = mix(ice, deep, clear)

    # hairline cracks, which show in the clear ice, and specks of air frozen into it
    im = sheet()
    d = ImageDraw.Draw(im)
    for _ in range(620):
        a = rng.uniform(0, math.tau)
        p = (rng.uniform(-92, 92), rng.uniform(-92, 92))
        for _s in range(int(rng.integers(2, 5))):
            a += rng.uniform(-0.7, 0.7)
            ln = rng.uniform(1.5, 5.5)
            q = (p[0] + ln * math.cos(a), p[1] + ln * math.sin(a))
            d.line([xy(p), xy(q)], fill=255, width=3)
            if rng.random() < 0.35:
                b = a + rng.choice((-1, 1)) * rng.uniform(0.6, 1.2)
                ln2 = rng.uniform(0.8, 2.4)
                d.line([xy(q), xy((q[0] + ln2 * math.cos(b), q[1] + ln2 * math.sin(b)))], fill=255, width=2)
            p = q
    hair = shrink(im)
    col = mix(col, rgb(0.80, 0.90, 0.95), hair * clear * 0.8)
    air = step(2.1, 2.9, noise(300, 1000, 0.0))
    col = mix(col, rgb(0.72, 0.84, 0.90), air * clear * 0.55)

    # pressure cracks: a few long kinked lines with side cracks, white where the ice is bare
    im = sheet()
    d = ImageDraw.Draw(im)
    for _ in range(9):
        a = rng.uniform(0, math.tau)
        p = (rng.uniform(-60, 60), rng.uniform(-60, 60))
        for s in range(int(rng.integers(4, 8))):
            a += rng.uniform(-0.5, 0.5)
            ln = rng.uniform(7.0, 16.0)
            q = (p[0] + ln * math.cos(a), p[1] + ln * math.sin(a))
            if math.hypot(*q) > 96:
                break
            mid = ((p[0] + q[0]) / 2 + rng.uniform(-0.5, 0.5), (p[1] + q[1]) / 2 + rng.uniform(-0.5, 0.5))
            d.line([xy(p), xy(mid), xy(q)], fill=255, width=5)
            if s % 2:
                b = a + rng.choice((-1, 1)) * rng.uniform(0.6, 1.1)
                ln2 = rng.uniform(2.0, 5.0)
                d.line([xy(q), xy((q[0] + ln2 * math.cos(b), q[1] + ln2 * math.sin(b)))], fill=255, width=3)
            p = q
    press = shrink(im)
    edge = np.roll(press, (2, 2), axis=(0, 1)) * (1 - press)          # a faint shadow along one side
    col *= (1 - 0.14 * edge * (1 - snow))[..., None]
    col = mix(col, rgb(0.90, 0.95, 0.98), press * (1 - 0.8 * snow) * 0.9)

    # the snow, with low ripples shaded blue down the wind
    ripple = step(0.1, 1.8, noise(120, 700, 0.7, 3.0))
    white = mix(rgb(0.945, 0.96, 0.985), rgb(0.85, 0.895, 0.96), ripple * 0.6)
    white *= (1 + 0.012 * noise(6, 60, 1.0))[..., None]
    col = mix(col, white, snow)

    # trails trodden from the shore to the huts and between them, and the trampled ground at each hut
    im = sheet()
    d = ImageDraw.Draw(im)

    def trail(a, b):
        n = max(2, int(math.hypot(b[0] - a[0], b[1] - a[1]) / 5.0))
        nx, ny = -(b[1] - a[1]), b[0] - a[0]
        nl = math.hypot(nx, ny)
        pts = []
        for k in range(n + 1):
            t = k / n
            off = rng.uniform(-0.9, 0.9) * math.sin(math.pi * t)
            pts.append(xy((a[0] + (b[0] - a[0]) * t + nx / nl * off, a[1] + (b[1] - a[1]) * t + ny / nl * off)))
        d.line(pts, fill=255, width=15, joint="curve")

    trail(ENTRY, HUTS[0])
    trail(HUTS[0], HUTS[1])
    trail(HUTS[0], HUTS[2])
    trail(HUTS[2], HUTS[3])
    for h in HUTS:
        c = xy(h)
        r_ = 2.7 * PX * 2
        d.ellipse([c[0] - r_, c[1] - r_, c[0] + r_, c[1] + r_], fill=255)
    trod = shrink(im, 5.0) * (0.75 + 0.25 * step(-1.0, 1.0, noise(200, 800, 0.4)))
    col = mix(col, mix(np.broadcast_to(rgb(0.88, 0.92, 0.96), col.shape), np.broadcast_to(rgb(0.81, 0.86, 0.93), col.shape), snow), trod * 0.8)   # packed gray blue on snow, scuffed white on ice

    # slush and chipped ice around each fishing hole, and a few old holes frozen over
    im = sheet()
    d = ImageDraw.Draw(im)
    holes = hole_spots()
    for h in holes:
        c = xy(h)
        r_ = 1.15 * PX * 2
        d.ellipse([c[0] - r_, c[1] - r_, c[0] + r_, c[1] + r_], fill=255)
    slush = shrink(im, 4.0)
    col = mix(col, rgb(0.90, 0.94, 0.97), slush * 0.9)
    old_ring, old_fill = sheet(), sheet()
    d1, d2 = ImageDraw.Draw(old_ring), ImageDraw.Draw(old_fill)
    for k, h in enumerate(holes + holes[:2]):
        a = 1.3 + 2.1 * k
        o = (h[0] + math.cos(a) * (4.0 + k), h[1] + math.sin(a) * (4.0 + k))
        c = xy(o)
        for dr, rr, w in ((d2, 0.40, 0), (d1, 0.46, 3)):
            r_ = rr * PX * 2
            if w:
                dr.ellipse([c[0] - r_, c[1] - r_, c[0] + r_, c[1] + r_], outline=255, width=w)
            else:
                dr.ellipse([c[0] - r_, c[1] - r_, c[0] + r_, c[1] + r_], fill=255)
    col = mix(col, rgb(0.40, 0.57, 0.70), shrink(old_fill, 1.0) * 0.85)
    col = mix(col, rgb(0.92, 0.95, 0.98), shrink(old_ring, 1.0) * 0.9)

    # how shiny: clear ice like glass, frosted ice dull, snow and trodden snow matte
    shine = 0.70 + (0.40 - 0.70) * frost
    shine = shine + (0.93 - shine) * clear
    shine *= 1 - 0.5 * np.maximum(press, hair * 0.6)
    shine = shine + (0.16 - shine) * snow
    shine = shine + (0.22 - shine) * np.clip(trod * 0.8 + slush, 0, 1)

    out = np.clip(col, 0, 1)
    out = np.roll(out, (N // 2, N // 2), axis=(0, 1))     # wrap at the lake's middle, where the model's UVs pass 0
    os.makedirs(TEX, exist_ok=True)
    Image.fromarray((out * 255 + 0.5).astype(np.uint8), "RGB").save(os.path.join(TEX, "lake_ice_diff.jpg"), quality=88)
    m = 512
    sm = np.roll(shine, (N // 2, N // 2), axis=(0, 1)).reshape(m, N // m, m, N // m).mean(axis=(1, 3))
    mask = np.zeros((m, m, 4), dtype=np.uint8)
    mask[..., 3] = np.clip(sm * 255 + 0.5, 0, 255).astype(np.uint8)
    Image.fromarray(mask, "RGBA").save(os.path.join(TEX, "lake_ice_mask.png"), optimize=True)
    # the grain: fine frost crystals and pits, nothing broader than half a meter (10 waves to the 5 m tile)
    G = 512
    fg = np.fft.fftfreq(G) * G
    GX, GY = np.meshgrid(fg, fg)
    gk = np.hypot(GX, GY)

    def grain(kmin, kmax, power):
        band = (gk >= kmin) & (gk <= kmax)
        amp = np.zeros_like(gk)
        amp[band] = gk[band] ** -power
        hh = np.real(np.fft.ifft2(amp * (rng.normal(size=gk.shape) + 1j * rng.normal(size=gk.shape))))
        return (hh - hh.mean()) / (hh.std() + 1e-9)

    lin = 0.5 * (1 + 0.10 * grain(10, 60, 0.8) + 0.09 * grain(60, 256, 0.2))
    lin += 0.16 * step(2.0, 3.0, grain(40, 200, 0.3))                 # scattered frost crystals catching the light
    lin *= 0.5 / lin.mean()                                           # the detail map's neutral is 0.5 in linear light
    lin = np.clip(lin, 0.0, 1.0)
    enc = np.where(lin <= 0.0031308, lin * 12.92, 1.055 * lin ** (1 / 2.4) - 0.055)
    g8 = (enc * 255 + 0.5).astype(np.uint8)
    Image.fromarray(np.stack([g8, g8, g8], axis=-1), "RGB").save(os.path.join(TEX, "lake_ice_grain.jpg"), quality=90)
    inside = rad < 84
    print("lake ice: %d px; inside the shore snow %.0f%%, clear ice %.0f%%, frosted ice %.0f%%" % (
        N, 100 * snow[inside].mean(), 100 * clear[inside].mean(), 100 * (1 - snow[inside].mean() - clear[inside].mean())))


if __name__ == "__main__":
    main()
