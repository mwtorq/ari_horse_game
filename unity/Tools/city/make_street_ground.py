"""The city streets' asphalt and the cracks, tar seams and patches on it (B2125). The asphalt photo covers 3 m of road but
was laid over 6 m, so its stones were twice too big, and its one long crack came back every 6 m across the whole city. It was
also tinted as dark as a road laid last week.
  city_asphalt_diff/_nor.jpg   6 m of aged gray asphalt at its true scale, without the cracks (Town textures, 2048)
  Street_Cracks.png            eight pieces of wear, 6 x 3 m each, two across and four up, for CityLifeBuild.RoadWear. A gray
                               multiplier (middle gray = no change), drawn by World/StreetWear:
                               0 a crack across, 1 a tar-sealed seam, 2 a patch of crazed cracks, 3 a dark utility patch,
                               4 an older pale patch, 5 a long trench patch, 6 oil drips, 7 a raw joint crack
Run from unity/: python3 -I Tools/city/make_street_ground.py <folder with asphalt_02_diff_2k.jpg and _nor_gl_2k.jpg>
The photo is asphalt_02 from Poly Haven (CC0). Then remake the bright look's copy: paint_textures.rich on city_asphalt_diff.jpg.
"""
import os, sys
import numpy as np
from PIL import Image
from scipy.ndimage import binary_dilation, distance_transform_edt, gaussian_filter

HERE = os.path.dirname(os.path.abspath(__file__))
TOWN = os.path.join(HERE, "../../Assets/World/Art/Textures/Town/")
ART = os.path.join(HERE, "../../Assets/CityLife/Art/")
N = 2048
ALBEDO = 0.165          # the picture's mean, linear; the material's 0.8 tint takes it to 0.10, a road a few years old


def noise(rng, shape, s, mode="wrap"):
    a = gaussian_filter(rng.standard_normal(shape), s, mode=mode)
    return (a - a.mean()) / a.std()


def asphalt(src):
    half = N // 2                                                                       # 3 m
    d = np.asarray(Image.open(os.path.join(src, "asphalt_02_diff_2k.jpg")).convert("RGB").resize((half, half), Image.LANCZOS), np.float32) / 255
    n = np.asarray(Image.open(os.path.join(src, "asphalt_02_nor_gl_2k.jpg")).convert("RGB").resize((half, half), Image.LANCZOS), np.float32) / 127.5 - 1
    g = d.mean(2)
    # the cracks: well darker than the road around them over more than a stone's width
    dark = gaussian_filter(g, 2.5, mode="wrap") - gaussian_filter(g, 40, mode="wrap")
    crack = binary_dilation(dark < -0.045, iterations=9)
    print("cracks cover %.1f%%" % (crack.mean() * 100))
    low = gaussian_filter(d, (60, 60, 0), mode="wrap")
    d = d - low + low.mean((0, 1))                                                      # level the big stains
    for dy, dx in ((311, 437), (620, 233), (157, 691), (811, 509), (433, 97)):          # fill them from elsewhere in the photo
        if not crack.any():
            break
        other, om = np.roll(d, (dy, dx), (0, 1)), np.roll(crack, (dy, dx), (0, 1))
        use = crack & ~om
        w = np.clip(gaussian_filter(use.astype(np.float32), 3, mode="wrap") * 2, 0, 1) * ~om
        w = np.where(use, 1, w)[..., None]
        d = d * (1 - w) + other * w
        n = n * (1 - w) + np.roll(n, (dy, dx), (0, 1)) * w
        crack &= om
    print("left over %.2f%%" % (crack.mean() * 100))

    def turned(k, roll):
        """The photo turned k quarter turns and slid, over 6 m, with its relief turned the same way."""
        dd, nn = np.rot90(d, k), np.rot90(n, k).copy()
        x, y = nn[..., 0].copy(), nn[..., 1].copy()
        for _ in range(k):
            x, y = -y, x
        nn[..., 0], nn[..., 1] = x, y
        return [np.roll(np.tile(a, (2, 2, 1)), roll, (0, 1)) for a in (dd, nn)]
    # four turns of it in patches about a meter across, so the 3 m photo does not show as a repeat
    rng = np.random.default_rng(2124)
    f = np.stack([noise(rng, (N, N), 110) for _ in range(4)])
    w = np.exp(f * 14 - (f * 14).max(0))
    w /= w.sum(0)
    D, R = np.zeros((N, N, 3), np.float32), np.zeros((N, N, 3), np.float32)
    for k in range(4):
        a, b = turned(k, (k * 307, k * 449))
        D += a * w[k][..., None]
        R += b * w[k][..., None]
    lin = np.clip(D, 0, 1) ** 2.2
    lum = lin.mean(2, keepdims=True)
    lin = lum * (1 + (lin / np.maximum(lum, 1e-4) - 1) * 0.5)                           # a grayer road, still a little warm
    wide = gaussian_filter(lin.mean(2), 45, mode="wrap")
    lin *= (wide.mean() / wide * (1 + 0.035 * noise(rng, (N, N), 24) + 0.02 * noise(rng, (N, N), 8)))[..., None]                 # even from afar: no tile shows
    lin = np.maximum(lin.mean() + (lin - lin.mean()) * 0.92, 0.01)                         # as strong as in the photo, worn a little flatter (B2335; 1.35 was set before true color)
    lin *= ALBEDO / lin.mean()
    Image.fromarray((np.clip(lin, 0, 1) ** (1 / 2.2) * 255 + 0.5).astype(np.uint8)).save(TOWN + "city_asphalt_diff.jpg", quality=90)
    R /= np.linalg.norm(R, axis=2, keepdims=True)
    Image.fromarray((R * 127.5 + 127.5).clip(0, 255).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(TOWN + "city_asphalt_nor.jpg", quality=92)


CW, CH = 1024, 512               # a cell, 6 x 3 m
PX = CW / 6.0


def walk(rng, a, b, sway, step=0.02):
    """A wandering line of points from a to b (meters)."""
    a, b = np.array(a, float), np.array(b, float)
    n = max(4, int(np.hypot(*(b - a)) / step))
    t = np.linspace(0, 1, n)
    side = np.array([-(b - a)[1], (b - a)[0]]) / np.hypot(*(b - a))
    # every size of wander at once, as a real crack runs: it was two smooth sways, which drew a few round kinks (B2200)
    w = sum(gaussian_filter(rng.standard_normal(n), q) * q ** 0.5 * (q * step) ** 0.75 * 1.5 for q in (n / 9, n / 20, n / 45, 1.2, 0.6))
    w -= np.interp(t, [0, 1], [w[0], w[-1]])
    return a + (b - a) * t[:, None] + side * (w * sway)[:, None]


def near(lines):
    """Distance in meters from each pixel of a cell to the nearest of the lines."""
    m = np.ones((CH * 2, CW * 2), bool)
    for p in lines:
        for q0, q1 in zip(p[:-1], p[1:]):
            for t in np.linspace(0, 1, 12):
                x, y = ((q0 + (q1 - q0) * t) * PX * 2).astype(int)
                if 0 <= x < CW * 2 and 0 <= y < CH * 2:
                    m[y, x] = False
    d = distance_transform_edt(m) / (PX * 2)
    return d.reshape(CH, 2, CW, 2).mean((1, 3))


def cracks():
    rng = np.random.default_rng(21240)
    yy, xx = (np.mgrid[0:CH, 0:CW] + 0.5) / PX
    fine, mid = noise(rng, (CH, CW), 1.2, "nearest"), noise(rng, (CH, CW), 9, "nearest")
    broad, small = noise(rng, (CH, CW), 45, "nearest"), noise(rng, (CH, CW), 3, "nearest")
    def raw(d, w, depth):
        """An open crack: black in its gap, a few crumbled edges, a little dirt either side."""
        gap = np.clip((w * (1 + 0.55 * mid + 0.3 * small) - d) / 0.007 + 0.5, 0, 1)
        return gap * depth * np.clip(0.85 + 0.3 * broad, 0.35, 1) + np.exp(-(d / 0.06) ** 2) * 0.09
    def box(x0, x1, y0, y1, soft=0.012, wob=0.005):
        """How far inside a rectangle with slightly uneven sides: 0 out, 1 in, and the distance to its edge."""
        e = np.minimum(np.minimum(xx - x0, x1 - xx), np.minimum(yy - y0, y1 - yy)) + wob * (mid * 0.6 + small)
        return np.clip(e / soft + 0.5, 0, 1), np.abs(e)
    out = []
    # 0 a crack across the lane, with two branches
    main = walk(rng, (0.3, 1.5), (5.7, 1.6), 0.13)
    q = len(main)
    d = near([main, walk(rng, main[int(q * 0.37)], (3.1, 2.35), 0.2), walk(rng, main[int(q * 0.64)], (4.9, 0.75), 0.2), walk(rng, main[int(q * 0.2)], (1.75, 1.05), 0.16)])
    out.append(-raw(d, 0.008, 0.5) * np.clip(np.minimum(xx - 0.2, 5.8 - xx) / 0.8, 0, 1))
    # 1 a seam sealed with poured tar: a smooth black band that wanders with the crack
    # (B2200: it was 12 cm wide and near black, a marker line across the road. Tires wear it gray, thin and broken.)
    main = walk(rng, (0.25, 1.4), (5.75, 1.7), 0.16)
    d = near([main, walk(rng, main[int(len(main) * 0.5)], (3.7, 0.6), 0.22)])
    worn = np.clip(0.72 + 0.34 * broad + 0.16 * mid, 0.12, 1) * np.clip(1 + 0.1 * fine, 0.7, 1.2)
    ends = np.clip(np.minimum(xx - 0.25, 5.75 - xx) / 0.9, 0, 1)
    out.append(-np.clip((0.033 * (1 + 0.3 * mid + 0.12 * small) - d) / 0.016 + 0.5, 0, 1) * 0.42 * worn * ends)
    # 2 crazed asphalt in a wheel path: cells a hand wide, the cracks thinning outward
    pts = []
    for p in np.stack([rng.uniform(0.2, 5.8, 1500), rng.uniform(0.1, 2.9, 1500)], 1):
        if all(np.hypot(*(p - q)) > 0.13 for q in pts):
            pts.append(p)
    best, second = np.full((CH, CW), 9.0), np.full((CH, CW), 9.0)
    for px, py in pts:
        e = np.hypot(xx - px + 0.012 * mid, yy - py + 0.012 * small)
        second = np.where(e < best, best, np.minimum(second, e))
        best = np.minimum(best, e)
    mask = np.clip(1.25 - np.hypot((xx - 3) / 2.3, (yy - 1.5) / 1.05) + 0.16 * broad, 0, 1)
    out.append(-(np.clip((0.016 - (second - best)) / 0.01 + 0.5, 0, 1) * 0.58 + 0.1) * np.clip(mask * 2.2, 0, 1) * 0.8)
    # 3 a utility patch: newer, darker asphalt inside a tar-sealed cut
    inn, e = box(1.1, 4.9, 0.55, 2.45)
    out.append(-inn * (0.24 + 0.035 * fine + 0.03 * broad) - np.exp(-(e / 0.03) ** 2) * 0.18)
    # 4 an older one, worn paler than the road, its edges cracked open
    inn, e = box(0.9, 4.6, 0.5, 2.5, wob=0.009)
    out.append(inn * (0.2 + 0.03 * fine + 0.045 * broad) - np.clip((0.011 * (1 + mid) - e) / 0.008 + 0.5, 0, 1) * 0.45)
    # 5 a trench along the lane
    inn, e = box(0.12, 5.88, 1.08, 1.92)
    out.append(-inn * (0.2 + 0.03 * fine + 0.05 * broad) - np.exp(-(e / 0.028) ** 2) * 0.18)
    # 6 oil where cars stand: a soft stain and a scatter of drips
    s = np.exp(-(((xx - 3.0) / 0.9) ** 2 + ((yy - 1.5) / 0.42) ** 2) * np.clip(1 + 0.3 * mid, 0.3, 2)) * 0.3
    for _ in range(46):
        x, y, r = rng.normal(3.0, 0.9), rng.normal(1.5, 0.3), rng.uniform(0.015, 0.07)
        s = np.maximum(s, np.clip(1.3 - np.hypot(xx - x, yy - y) / r + 0.15 * fine, 0, 1) * rng.uniform(0.2, 0.5))
    out.append(-s)
    # 7 the open joint between two lanes of paving
    d = near([walk(rng, (0.1, 1.5), (5.9, 1.5), 0.035)])
    out.append(-raw(d, 0.010, 0.5) * np.clip(0.75 + 0.35 * broad, 0.2, 1))
    margin = np.clip(np.minimum(np.minimum(xx, 6 - xx), np.minimum(yy, 3 - yy)) / 0.1, 0, 1)        # no wear at a cell's border
    sheet = np.zeros((4 * CH, 2 * CW), np.float32)
    for k, c in enumerate(out):
        row, col = divmod(k, 2)
        sheet[(3 - row) * CH:(4 - row) * CH, col * CW:(col + 1) * CW] = (c * margin)[::-1]           # v runs up in Unity
    Image.fromarray((np.clip(0.502 + sheet * 0.5, 0.02, 1) * 255).round().astype(np.uint8)).save(ART + "Street_Cracks.png", optimize=True)


if __name__ == "__main__":
    if len(sys.argv) > 1:
        asphalt(sys.argv[1])
    cracks()
