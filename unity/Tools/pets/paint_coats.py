"""Paints the coats of the adoptable dogs and cats (B1718): one 1024 px picture for each body, breed and color.

  python -I Tools/pets/paint_coats.py -- <work folder with the body maps> <output folder> [body:breed:coat ...]

build_pets.py's body step writes, for every texel, where it lies on the animal, its bones and the source model's own color.
A coat keeps the source's eyes, nose, mouth and hair detail and changes the hair's color; markings (saddle, blaze, socks,
points, stripes, spots) are drawn in 3D on the body, so they run across the seams of the layout.
"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pet_bodies import SOURCES  # noqa: E402

# half the distance between the eyes, y, z and radius of each eye; the nose leather: y in front of, and z between
FACE = {
    "corgi": ((.065, -.575, .795, .034), (-.685, .655, .745)),
    "jack": ((.066, -.515, .892, .022), (-.632, .81, .878)),
    "dane": ((.042, -.527, .905, .017), (-.632, .825, .89)),
    "bernese": ((.050, -.580, .92, .024), (-.690, .83, .90)),
    "labrador": ((.056, -.835, .886, .021), (-.935, .77, .85)),
    "puppy": ((.070, -.632, .932, .025), (-.715, .83, .94)),
    "british": ((.075, -.968, .815, .034), (-.975, .755, .79)),
    "shepherd": ((.058, -.815, .765, .028), (-.945, .64, .72)),
    "yorkie": ((.066, -.56, .748, .03), (-.64, .65, .71)),
    "collie": ((.066, -1.075, .832, .024), (-1.150, .67, .725)),
}


def hexc(h):
    return np.array([int(h[i:i + 2], 16) for i in (0, 2, 4)], np.float32) / 255


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def lerp(a, b, t):
    return a + (b - a) * (t[:, None] if np.ndim(t) == 1 and (max(np.ndim(a), np.ndim(b)) == 2 or np.shape(a) == (3,)) else t)


def lattice(P, seed):
    """Smooth random values over 3D points."""
    I = np.floor(P).astype(np.int64)
    F = (P - I).astype(np.float32)
    F = F * F * (3 - 2 * F)
    out = 0
    for k in range(8):
        d = np.array([k & 1, k >> 1 & 1, k >> 2 & 1])
        J = I + d
        h = (J[:, 0] * 73856093) ^ (J[:, 1] * 19349663) ^ (J[:, 2] * 83492791) ^ (seed * 2654435761)
        h = (h ^ (h >> 13)) * 1274126177 & 0x7fffffff
        h = ((h ^ (h >> 16)) & 0xffff) / 65535.0
        w = np.prod(np.where(d == 1, F, 1 - F), 1)
        out = out + h.astype(np.float32) * w
    return out


def fbm(P, f, seed, n=3):
    a, s, t = .5, 0, 0
    for k in range(n):
        s = s + a * lattice(P * f * 2 ** k, seed + k)
        t += a
        a *= .5
    return s / t


class Body:
    def __init__(self, work, name):
        self.name = name
        z = np.load(os.path.join(work, name + "_maps.npz"))
        self.on = z["on"]
        on = self.on
        self.P, self.N = z["pos"][on].astype(np.float32), z["nrm"][on]
        self.C = np.clip(z["src"][on], 0, 1).astype(np.float32)
        self.ao = z["ao"][on]
        names = list(z["names"])
        w = z["wt"][on].astype(np.float32)
        self.w = lambda *ns: sum(w[:, i] for i, n in enumerate(names) if any(q in n for q in ns))
        S = SOURCES[name]
        self.S = S
        self.head = self.w("Head", "Muzzle", "Ear")
        self.ear = self.w("Ear")
        self.legs = self.w("FL", "FR", "HL", "HR")
        self.fore, self.hind = self.w("FL", "FR"), self.w("HL", "HR")
        self.paws = self.w("Toe", "Paw", "Hock")
        self.tail = self.w("Tail")
        self.tip = self.w("Tail3")
        x, y, zz = self.P.T
        self.x, self.y, self.z = x, y, zz
        hd = self.w("Head", "Muzzle") > .6
        front = hd & (y < S["nose"][0] + .06)
        self.nx = float((x[front].min() + x[front].max()) / 2) if name in ("yorkie", "bernese") else float((x[hd].min() + x[hd].max()) / 2)
        if name == "british":                                                  # it holds its head a little to one side
            self.nx = -.060
        self.cx = float(z["mid"])
        self.strand = self._strand()
        L = self.C @ np.array([.3, .59, .11], np.float32)
        self.L = L
        self.det = self._detail(L)
        (ex, ey, ez, er), (ny, n0, n1) = FACE[name]
        self.eyec = [np.array([self.nx + s * ex, ey, ez]) for s in (-1, 1)]
        if name == "british":                                                  # each eye as deep as the face is there
            for e in self.eyec:
                at = hd & (np.hypot(x - e[0], zz - e[2]) < er * .3)
                e[1] = np.percentile(y[at], 20)
        self.er = er
        self.eyed = np.min([np.linalg.norm((self.P - c) * np.array([1, .8, 1.15]), axis=1) for c in self.eyec], 0)
        self.eye = 1 - smooth(er * .95, er * 1.45, self.eyed)
        self.eye[self.head < .5] = 0
        self.nose = (1 - smooth(ny - .012, ny + .008, y)) * smooth(n0 - .01, n0 + .005, zz) * (1 - smooth(n1 - .004, n1 + .008, zz))
        if name in ("puppy", "labrador"):
            self.nose = self.nose * (1 - smooth(.30, .42, L))
        r, g, b = self.C.T
        self.pink = smooth(.10, .20, r - (g + b) / 2) * smooth(.02, .07, b - g + .03) * (self.head > .5) * (y < S["nose"][0] + .30)

    def _strand(self):
        """Fur: random values drawn out along the way the hair lies."""
        leg = np.clip(self.legs * 1.3, 0, 1)[:, None]
        d = (1 - leg) * np.array([0, 1, -.30], np.float32) + leg * np.array([0, .15, -1], np.float32)
        d = d - (d * self.N).sum(1, keepdims=True) * self.N
        d /= np.maximum(np.linalg.norm(d, axis=1, keepdims=True), 1e-5)
        s = 0
        for k in range(-7, 8):
            s = s + lattice((self.P + d * (k * .0028)) / .0032, 5) * (1 - abs(k) / 9)
        s = s - s.mean()
        return s / s.std()

    def _blur(self, a, s):
        g, k = np.zeros(self.on.shape, np.float32), np.zeros(self.on.shape, np.float32)
        g[self.on], k[self.on] = a, 1
        return (ndimage.gaussian_filter(g, s) / np.maximum(ndimage.gaussian_filter(k, s), 1e-4))[self.on]

    def _detail(self, L):
        b = self._blur(L, 9)
        return np.clip((L + .04) / (b + .04), .45, 1.7)


def paint(c, img_mask, col):
    return lerp(c, np.broadcast_to(col, c.shape), np.clip(img_mask, 0, 1))


def tone(B, c, strands=.05, detail=.8, ao=.45):
    """Hair detail and soft shade over flat colors."""
    k = B.det ** detail * (1 + strands * B.strand) * (1 - ao + ao * smooth(.1, .9, B.ao))
    return np.clip(c * k[:, None], 0, 1)


def ragged(B, amp=.03, f=16, seed=11):
    """Unevenness for the edge of a marking, so it follows the hair."""
    return (fbm(B.P, f, seed) - .5) * 2 * amp + B.strand * amp * .16


def eyes(B, c, iris, pupil=.45, slit=False):
    """New eyes: iris, pupil, dark rim and a small light."""
    iris = hexc(iris)
    for s, e in zip((-1, 1), B.eyec):
        q = B.P - e
        # seen along the eye's own outlook, forward and a little outward
        out = np.array([s * (.42 if not B.S.get("cat") else .30), -1, .06])
        out /= np.linalg.norm(out)
        flat = q - (q @ out)[:, None] * out
        r = np.linalg.norm(flat, axis=1) / B.er
        k = (np.linalg.norm(q, axis=1) < B.er * 2.2) & (B.head > .5)
        ring = lerp(iris * .45, iris * 1.15, 1 - smooth(.5, 1.0, r))
        p = r if not slit else np.sqrt((flat[:, 0] / B.er * 2.0) ** 2 + (flat[:, 2] / B.er) ** 2)
        ring = lerp(ring, np.broadcast_to(np.array([.012, .011, .012], np.float32), ring.shape), 1 - smooth(pupil - .08, pupil + .05, p))
        lit = np.linalg.norm(flat / B.er - np.array([-.22, 0, .34]), axis=1)
        ring = lerp(ring, np.ones_like(ring) * .92, 1 - smooth(.07, .17, lit))
        c = np.where(k[:, None], lerp(lerp(c, np.broadcast_to(np.array([.03, .025, .025], np.float32), c.shape), 1 - smooth(1.02, 1.28, r)), ring, 1 - smooth(.92, 1.05, r)), c)
    return c


def keep(B, c, mouth=True, eye=True, nose=True, lum=.5):
    """The source's own eyes, nose and open mouth back over the paint."""
    k = np.zeros(len(c), np.float32)
    if eye:
        k = np.maximum(k, B.eye * (1 - smooth(lum, lum + .15, B.L)))
    if nose:
        k = np.maximum(k, B.nose)
    if mouth:
        k = np.maximum(k, B.pink)
    return lerp(c, B.C, k)


def dark(B, lo=.16, hi=.30):
    """The dark parts of a light source's face: lips, nose, rims."""
    return (1 - smooth(lo, hi, B.L)) * (B.w("Head", "Muzzle") > .5) * (B.y < B.S["nose"][0] + .24)


# ------------------------------------------------------------------ dogs
def corgi(B, coat):
    r, g, b = B.C.T
    fur = smooth(.10, .24, r - b)                                              # its colored parts, against white
    fur = np.maximum(fur, (1 - smooth(B.er * 2.0, B.er * 2.8, B.eyed)) * (np.abs(B.x - B.nx) > .035))
    fur *= 1 - dark(B, .25, .45)
    white = B.C
    back = smooth(.40, .54, B.z + ragged(B, .05) + .10 * (B.N[:, 2] - .3) - .35 * B.legs)
    body = 1 - np.clip(B.head * 1.2, 0, 1)
    deep = {"red": "b5682c", "fawn": "e0b27c", "sable": "b06a33", "tri": "a86030"}[coat]
    c = np.broadcast_to(hexc(deep), white.shape) * (B.L / .72)[:, None] ** .8
    if coat == "sable":
        t = np.clip(back * body * .75 + smooth(.55, .9, B.z) * body * .1 + .35 * B.ear, 0, 1) * smooth(-1.0, 1.1, B.strand + .4)
        c = lerp(c, np.broadcast_to(hexc("2a1d15"), c.shape), t * .85)
        mask = np.exp(-((B.eyed - .05) / .05) ** 2) * .35
        c = lerp(c, np.broadcast_to(hexc("33231a"), c.shape), mask)
    if coat == "tri":
        blk = np.maximum(smooth(.30, .36, B.z + ragged(B, .05) - .30 * B.legs - .12 * B.fore) * body, 0)
        crown = smooth(.79, .83, B.z + ragged(B, .02) - .02) * B.w("Head", "Ear") * smooth(-.60, -.52, B.y)
        nape = smooth(.56, .63, B.z + ragged(B, .03)) * (B.y > -.42) * (1 - B.head)
        blk = np.clip(np.maximum(np.maximum(blk, crown), nape), 0, 1)
        dot = np.min([np.linalg.norm(B.P - (e + np.array([0, -.005, .055])), axis=1) for e in B.eyec], 0)
        blk *= smooth(.022, .034, dot)
        c = lerp(c, np.broadcast_to(hexc("1d1a1a"), c.shape) * (B.det[:, None]) , blk)
    c = lerp(white, c, fur)
    c = np.clip(c * (1 + .045 * B.strand)[:, None], 0, 1)
    return keep(B, c, nose=False)


def jack(B, coat):
    r, g, b = B.C.T
    fur = smooth(.16, .30, (r - b) / np.maximum(r, .05)) * (1 - dark(B, .10, .20))
    fur = smooth(.35, .6, B._blur(fur, 2.5)) * (1 - dark(B, .10, .20))
    k = (B.L / .42)[:, None] ** .8
    hd = np.clip(B.head * 1.4, 0, 1)
    if coat == "tan":
        c = B.C
    elif coat == "lemon":
        c = np.broadcast_to(hexc("d9a968"), B.C.shape) * np.minimum(k, 1.08)       # no bright line where it meets the white
    elif coat == "black":
        c = np.broadcast_to(hexc("201d1d"), B.C.shape) * k
    else:
        c = lerp(np.broadcast_to(hexc("201d1d"), B.C.shape) * k, np.broadcast_to(hexc("a35a2a"), B.C.shape) * k, hd)
    c = lerp(B.C, c, fur)
    if coat in ("black", "lemon"):                                              # a white blaze down the face
        bl = (1 - smooth(.012, .026, np.abs(B.x - B.nx) + ragged(B, .008))) * hd * smooth(.80, .84, B.z) * (1 - B.nose) * smooth(-.63, -.60, B.y)
        c = lerp(c, np.broadcast_to(hexc("ece6df"), c.shape), bl)
    c = np.clip(c * (1 + .04 * B.strand)[:, None], 0, 1)
    c = keep(B, c, nose=False, lum=.95)
    r, g, b = B.C.T
    white = (1 - smooth(B.er * 1.7, B.er * 2.0, B.eyed)) * (B.head > .5) * smooth(.22, .42, np.minimum(np.minimum(r, g), b))
    return paint(c, white * .93, hexc("3a2414"))                                 # a dog shows hardly any white of the eye


def shepherd(B, coat):
    r, g, b = B.C.T
    tan = smooth(.12, .30, (r - b) / np.maximum(r, .08)) * (1 - B.pink)
    c = B.C.copy()
    if coat == "tan":
        pass
    elif coat == "red":
        c = lerp(c, np.clip(c * np.array([1.0, .80, .62]), 0, 1), tan)
    elif coat == "sable":
        base = np.broadcast_to(hexc("9c8062"), c.shape) * (.35 + B.L[:, None] * 1.5)
        t = np.clip((1 - smooth(.10, .34, B.L)) * .9, 0, 1) * smooth(-1.3, .9, B.strand + .2)
        c = lerp(np.clip(base, 0, 1), c * .9, np.clip(t * .8 + .15, 0, 1))
    elif coat == "black":
        c = np.broadcast_to(hexc("1b1a1c"), c.shape) * (B._detail(B.L) ** 1.4 * (.75 + .5 * B.L))[:, None]
    elif coat == "white":
        c = np.broadcast_to(hexc("efe7da"), c.shape) * (np.clip(B._detail(B.L) ** .45, .72, 1.1) * (.90 + .1 * B.ao))[:, None]
        c = lerp(c, np.broadcast_to(hexc("e6c9a4"), c.shape), .35 * B.ear)
        lips = dark(B, .05, .12) * (B.z < .66) * (B.z > .52) * .8
        c = lerp(c, B.C, lips)
    c = np.clip(c * (1 + .03 * B.strand)[:, None], 0, 1)
    if coat in ("black", "white", "sable"):
        c = keep(B, c)
    return c


def yorkie(B, coat):
    r, g, b = B.C.T
    collar = smooth(.18, .28, r - g) * (1 - smooth(-.02, .12, np.abs(g - b))) * (B.y > -.40) * (B.y < .05)
    tan = smooth(.12, .28, (r - b) / np.maximum(r, .08)) * (1 - collar)
    gray = (1 - tan) * (1 - collar) * (B.y > -.40) * (1 - smooth(.42, .62, B.L))
    c = B.C.copy()
    if coat.startswith("blue"):
        c = lerp(c, np.clip(np.array([.43, .46, .51]) * (.42 + B.L[:, None] * 1.45), 0, 1), gray * .9)
    else:
        c = lerp(c, np.clip(np.array([.13, .125, .13]) * (.5 + B.L[:, None] * 2.0), 0, 1), gray * .9)
    if coat.endswith("gold"):
        c = lerp(c, np.clip(c * np.array([1.04, .98, .86]) + .02, 0, 1), tan)
    else:
        c = lerp(c, np.clip(c * np.array([.98, .82, .66]), 0, 1), tan)
    return keep(B, np.clip(c, 0, 1))


def spots(B, seed, size, fill, grow=0.0):
    """Round, uneven spots over the skin: true where a spot is."""
    rng = np.random.default_rng(seed)
    n = int(fill / (size * size))
    pick = B.P[rng.integers(0, len(B.P), n * 6)]
    got = []
    for p in pick:
        if all(np.sum((p - q) ** 2) > (size * 1.25) ** 2 for q in got[-900:]):
            got.append(p)
        if len(got) >= n:
            break
    from scipy.spatial import cKDTree
    got = np.array(got)
    rad = size * rng.uniform(.20, .50, len(got))
    W = B.P + (np.stack([fbm(B.P, 22, seed + k, 2) for k in (1, 7, 13)], 1) - .5) * size * .9
    d, i = cKDTree(got).query(W, k=3)
    return np.max(1 - smooth(-.0035, .0045, d - rad[i] * (1 + grow) + B.strand[:, None] * .0012), 1)


def dalmatian(B, coat):
    ink = {"black": "1b191b", "liver": "5a3320", "lemon": "d3a45c"}[coat]
    c = np.broadcast_to(hexc("f1ede7"), B.C.shape).copy()
    c = lerp(c, np.broadcast_to(hexc("e8cfc4"), c.shape), .25 * (1 - smooth(-.5, .1, B.N[:, 2])) * (1 - B.legs))
    k = .046 if B.name == "labrador" else .050
    s = spots(B, 4, k, 1.05 if B.name == "labrador" else 1.0)
    fine = spots(B, 9, k * .55, .55)
    s = lerp(s, fine, np.clip(np.maximum(B.head * 1.1, B.paws), 0, 1))
    earp = smooth(.45, .6, fbm(B.P, 26, 3)) * B.ear
    s = np.clip(np.maximum(s, earp), 0, 1)
    c = tone(B, lerp(c, np.broadcast_to(hexc(ink), c.shape), s), .035, .55, .35)
    leather = np.array(hexc("1a1719") if coat != "liver" else hexc("4a2b20"))
    d = np.maximum(dark(B, .12, .26) * (B.name == "labrador"), B.nose)
    c = lerp(c, np.broadcast_to(leather, c.shape) * np.clip(B.det, .8, 1.3)[:, None], d)
    c = lerp(c, B.C, B.pink)
    return eyes(B, c, {"black": "3b2114", "liver": "96622e", "lemon": "6b421f"}[coat], .5)


def dane(B, coat):
    hd = np.clip(B.head * 1.3, 0, 1)
    blk, wht = hexc("1a191b"), hexc("ece8e2")
    c = np.broadcast_to({"fawn": hexc("c08d57"), "brindle": hexc("b07a42"), "blue": hexc("59616c"), "black": blk, "harlequin": wht, "mantle": blk,
                         "merle": hexc("8b9097")}[coat], B.C.shape).copy()
    rag = ragged(B, .02)
    S = B.S
    if coat in ("fawn", "brindle"):
        if coat == "brindle":                                                   # dark stripes down the ribs and round the legs
            along = B.y * (1 - B.legs) + B.z * B.legs
            w = (along - .55 * np.abs(B.x - B.cx) * (1 - B.legs)) * 120 + fbm(B.P * np.array([1, 1.2, .5]), 9, 21) * 20 + B.z * 14 * (1 - B.legs)
            st = smooth(.1, 1.0, np.sin(w) + (fbm(B.P, 26, 23) - .5) * 3.4 + B.strand * .22)
            c = paint(c, st * .74 * (1 - .6 * hd), hexc("2b1d15"))
        belly = (1 - smooth(-.8, -.2, B.N[:, 2])) * (1 - B.legs) * .3
        c = paint(c, belly, hexc("dcbc92"))
        n = S["nose"]
        mask = (1 - smooth(.08, .16, B.y - n[0] + rag)) * np.clip(B.w("Head", "Muzzle") * 1.3, 0, 1)
        rim = (1 - smooth(B.er * 1.2, B.er * 3.0, B.eyed)) * .85
        c = paint(c, np.maximum(np.maximum(mask, rim), .72 * B.ear), hexc("231b18"))
    if coat in ("harlequin", "merle"):
        big = fbm(B.P, 9 if B.name == "dane" else 8, 31) + (fbm(B.P, 40, 35) - .5) * .28 + B.strand * .006
        t = np.quantile(big, .70)
        c = paint(c, smooth(t - .006, t + .010, big) * (1 - .5 * B.nose), blk)
        if coat == "merle":
            pale = fbm(B.P, 14, 41)
            c = paint(c, smooth(.55, .7, pale) * .35, hexc("b9bdc1"))
    if coat in ("mantle", "merle"):                                             # white chest, collar, socks, blaze and tail tip
        chest = smooth(.35, .62, -B.N[:, 1]) * (1 - smooth(-.02, .05, B.y - S["chest"][0] + rag)) * (1 - hd) * (B.z < S["neck"][1] + .02)
        neck = (1 - smooth(.045, .06, np.abs((B.y - S["neck"][0]) * .8 + (B.z - S["neck"][1]) * .55) + rag)) * (1 - hd) if coat == "mantle" else 0
        sock = np.maximum(1 - smooth(.20, .24, B.z + rag), 0) * smooth(.4, .7, B.legs)
        fore = (1 - smooth(.36, .41, B.z + rag)) * smooth(.4, .7, B.fore)
        blaze = (1 - smooth(.010, .020, np.abs(B.x - B.nx) + rag * .4)) * hd * smooth(S["nose"][1] - .03, S["nose"][1], B.z)
        muz = (1 - smooth(.07, .11, B.y - S["nose"][0] + rag)) * B.w("Head", "Muzzle") * (B.z < S["nose"][1] + .03)
        tip = smooth(.6, .9, B.tip) * .9
        c = paint(c, np.max([np.broadcast_to(q, B.x.shape) for q in (chest, neck, sock, fore if coat == "mantle" else 0 * sock, blaze, muz, tip)], 0), wht)
    if coat in ("blue", "black"):
        c = paint(c, .6 * smooth(.3, .7, -B.N[:, 1]) * (1 - hd) * (1 - smooth(.7, 1.1, np.hypot((B.x - B.cx) / .028, (B.z - S["chest"][1] + .06) / .055) + rag * 8)), wht)
    if B.name == "puppy":
        c = tone(B, c, .045, .55, .4)
    else:
        c = np.clip(c * (1 + .05 * B.strand)[:, None] * (.55 + .45 * smooth(.1, .9, B.ao))[:, None], 0, 1)
    leather = hexc("151314") if coat != "blue" else hexc("33373d")
    c = lerp(c, np.broadcast_to(leather, c.shape) * np.clip(B.det, .75, 1.4)[:, None], B.nose)
    c = lerp(c, B.C, B.pink if B.name == "puppy" else B.pink * 0)
    if B.name == "dane":                                                        # inside the ears
        ins = smooth(.45, .7, B.L) * B.ear
        c = lerp(c, np.broadcast_to(hexc("a5766a"), c.shape), ins * .8)
    return eyes(B, c, {"blue": "8a8468", "merle": "5a7fa0", "harlequin": "4a2c18"}.get(coat, "4a2c18"), .5)


def bernese(B, coat):
    r, g, b = B.C.T
    rust = smooth(.22, .40, (r - b) / np.maximum(r, .08)) * smooth(.12, .25, r) * (1 - B.pink)
    k = {"rust": (1.02, .86, .72), "tan": (1.25, 1.22, 1.12)}[coat]
    c = lerp(B.C, np.clip(B.C * np.array(k), 0, 1), rust)
    return np.clip(c * (1 + .03 * B.strand)[:, None], 0, 1)


def collie(B, coat):
    S = B.S
    hd = np.clip(B.w("Head", "Muzzle", "Ear") * 1.3, 0, 1)
    rag = ragged(B, .035, 14)
    x = np.abs(B.x - B.cx)
    blaze = (1 - smooth(.016, .034, np.abs(B.x - B.nx) + rag * .25)) * hd
    muz = (1 - smooth(.085, .125, B.y - S["nose"][0] + rag * .4 + .35 * np.maximum(0, B.z - .74))) * np.clip(B.w("Head", "Muzzle") * 1.4, 0, 1)
    jaw = (1 - smooth(.66, .71, B.z + rag * .3)) * hd
    # the white ruff goes right round the neck
    ruff = (1 - smooth(.075, .13, np.abs((B.y + .73) * .85 + (B.z - .76) * .5) + rag)) * (1 - hd)
    chest = (1 - smooth(-.60, -.52, B.y + rag)) * (1 - smooth(.62, .72, B.z + rag)) * (1 - hd)
    fore = smooth(.35, .65, B.fore) * (1 - smooth(.42, .47, B.z + rag))
    hind = smooth(.35, .65, B.hind) * smooth(.52, .62, B.y + rag) * (1 - smooth(.34, .40, B.z + rag))
    belly = (1 - smooth(.44, .49, B.z + rag)) * (1 - B.legs) * (B.y < .4) * smooth(.1, .5, -B.N[:, 2])
    tip = smooth(1.02, 1.09, B.y + rag)
    white = np.clip(np.max([blaze, muz, jaw * .95, ruff, chest, fore, hind, belly, tip], 0), 0, 1)
    main = {"black": "1b1a1c", "tri": "1b1a1c", "red": "6e3b20", "merle": "7d8894", "sable": "b7803f"}[coat]
    c = np.broadcast_to(hexc(main), B.C.shape).copy()
    if coat == "merle":
        big = fbm(B.P, 11, 51) + (fbm(B.P, 34, 55) - .5) * .3
        c = paint(c, smooth(.50, .53, big) * .92, hexc("232428"))
        c = paint(c, smooth(.56, .66, fbm(B.P, 18, 61)) * .5, hexc("a9b2ba"))
    if coat == "sable":
        t = smooth(.60, .78, B.z + rag) * (1 - hd) * smooth(-1.2, .8, B.strand) * .7
        c = paint(c, np.maximum(t, .3 * B.ear), hexc("3a2417"))
    if coat in ("tri", "merle"):
        cheek = np.exp(-((B.z - .745) / .035) ** 2) * hd * (B.y < -.90) * (B.y > -1.12)
        dot = np.exp(-(np.min([np.linalg.norm(B.P - (e + np.array([0, .0, .045])), axis=1) for e in B.eyec], 0) / .018) ** 4)
        c = paint(c, np.clip(cheek + dot, 0, 1) * .9, hexc("a4622f"))
    c = paint(c, white, hexc("efebe5"))
    k = (1 + .085 * B.strand) * (.52 + .48 * smooth(.1, .9, B.ao)) * (1 + .35 * (fbm(B.P * np.array([1, .5, .6]), 45, 71) - .5))
    c = np.clip(c * k[:, None], 0, 1)
    leather = hexc("171415") if coat != "red" else hexc("4d2c20")
    c = lerp(c, np.broadcast_to(leather, c.shape) * np.clip(B.det, .75, 1.3)[:, None], B.nose)
    inside = np.maximum(B.pink, dark(B, .10, .2) * (B.z < .70) * (B.z > .60))
    c = lerp(c, B.C, inside)
    return eyes(B, c, {"merle": "7fa9c9", "red": "8a5a2c", "sable": "5c3a1c"}.get(coat, "4d2d17"), .45)


# ------------------------------------------------------------------ cats
def cat(B, coat):
    S = B.S
    P = B.P
    hd = np.clip(B.w("Head", "Muzzle", "Ear") * 1.3, 0, 1)
    face = np.clip(B.w("Head", "Muzzle") * 1.4, 0, 1)
    rag = ragged(B, .025, 15)
    x = B.x - (B.cx * (1 - hd) + B.nx * hd)
    under = smooth(.0, .55, -B.N[:, 2])
    n = S["nose"]
    wht = hexc("f0ece6")
    base = {"black": "1a181a", "white": "f1eee9", "russian": "6f7986", "british": "68707c", "britishwhite": "68707c", "calico": "f0ece6",
            "tabbybrown": "9a7a55", "tabbygray": "93918d", "tabbyorange": "be7a45", "siameseseal": "e6d6bf", "siameseblue": "e4e0da"}[coat]
    c = np.broadcast_to(hexc(base), B.C.shape).copy()
    nose, iris = "c98a80", "c8902a"
    if coat.startswith("tabby"):
        ink = hexc({"tabbybrown": "2a1f18", "tabbygray": "2f2e30", "tabbyorange": "8f4620"}[coat])
        light = hexc({"tabbybrown": "cbb08a", "tabbygray": "c9c7c2", "tabbyorange": "ecd0ae"}[coat])
        muzzle = (1 - smooth(.035, .075, B.y - n[0])) * (1 - smooth(n[1] - .035, n[1] + .015, B.z + rag * 1.2 + .5 * np.abs(x))) * face
        c = paint(c, np.maximum(under * .8 * (1 - B.legs), np.maximum(muzzle, face * (1 - smooth(.62, .68, B.z)))), light)
        wob = (fbm(P, 9, 81) - .5)
        ribs = np.sin(B.y * 46 + wob * 9 + 5 * (B.z - .5))
        s = smooth(.15, .6, ribs + rag * 6) * (1 - hd) * (1 - B.legs) * (1 - under * .8) * (1 - B.tail)
        spine = (1 - smooth(.020, .040, np.abs(x) + rag * .4)) * smooth(.2, .6, B.N[:, 2]) * (1 - hd) * (1 - B.tail)
        bars = smooth(.2, .65, np.sin(B.z * 74 + wob * 6) + rag * 5) * smooth(.4, .7, B.legs) * (B.z > .07)
        ax = np.array([S["tail"][0][0], S["tail"][0][1]])
        rings = smooth(.1, .5, np.sin(np.hypot(B.y - ax[0], B.z - ax[1]) * 62) + rag * 4) * smooth(.5, .8, B.tail)
        rings = np.maximum(rings, smooth(.5, .8, B.tip))
        # the M over the eyes, and the lines from the eyes back over the cheeks
        brow = face * smooth(.845, .87, B.z) * smooth(.0, .5, np.cos(x * 118) + rag * 3 - .1)
        ck = face * smooth(-.955, -.93, B.y) * smooth(.35, .75, np.sin((B.z - .30 * (B.y + 1)) * 88 + wob * 3)) * (B.z < .80) * (B.z > .64)
        m = np.max([s, spine, bars, rings, brow, ck * .8], 0)
        c = paint(c, np.clip(m, 0, 1) * (.88 if coat != "tabbyorange" else .75), ink)
        tick = smooth(.4, 1.6, B.strand) * .25
        c = paint(c, tick, light)
        iris = {"tabbybrown": "a9a13c", "tabbygray": "9fae52", "tabbyorange": "c98a26"}[coat]
        nose = "b0675a"
    if coat == "calico":
        a = fbm(P, 5.2, 101) + (fbm(P, 24, 105) - .5) * .16 + .05 * (B.N[:, 2]) - .10 * B.legs * (B.z < .3) - .12 * under
        a = a + .06 * hd * (B.z > .80)
        q = np.quantile(a, .56)
        patch = smooth(q - .006, q + .008, a + B.strand * .002)
        two = fbm(P, 6.5, 111) + (fbm(P, 26, 115) - .5) * .14
        qq = np.quantile(two, .5)
        col = lerp(np.broadcast_to(hexc("cf7f38"), c.shape), np.broadcast_to(hexc("1e1b1c"), c.shape), smooth(qq - .006, qq + .008, two))
        patch = np.maximum(patch, .95 * smooth(.5, .8, B.tail) * smooth(.46, .5, two + .08))
        blaze = (1 - smooth(.012, .03, np.abs(x) + rag * .3 - .22 * np.maximum(0, .84 - B.z))) * face
        c = lerp(c, col, patch * (1 - blaze))
        iris = "b99a35"
    if coat == "britishwhite":
        blaze = (1 - smooth(.010, .026, np.abs(x) + rag * .25 - .55 * np.maximum(0, .85 - B.z))) * face * (B.z < .90)
        chest = (1 - smooth(-.52, -.44, B.y + rag)) * (1 - hd) * (1 - smooth(.60, .68, B.z + rag))
        chin = face * (1 - smooth(.66, .70, B.z + rag * .4)) * (np.abs(x) < .12)
        socks = smooth(.4, .7, B.legs) * (1 - smooth(.17, .20, B.z + rag))
        c = paint(c, np.max([blaze, chest, chin, socks], 0), wht)
        iris = "d08a22"
    if coat == "british":
        iris, nose = "d5841c", "5a606b"
    if coat == "russian":
        iris, nose = "7fae5a", "5f6772"
        c = paint(c, smooth(.6, 1.8, B.strand) * .13, hexc("b9c1ca"))
    if coat == "black":
        iris, nose = "c4ae34", "211d1e"
    if coat == "white":
        iris, nose = "6fa3c4", "dda49b"
    if coat.startswith("siamese"):
        ink = hexc("3b2a22" if coat.endswith("seal") else "74777f")
        mask = (1 - smooth(.075, .165, np.sqrt((x * .85) ** 2 + ((B.z - .765) * 1.0) ** 2 + (np.maximum(0, B.y + .97) * .8) ** 2) + rag * .5)) * face
        pts = np.max([mask * .95, smooth(.25, .75, B.ear), smooth(.2, .7, B.tail), smooth(.35, .75, B.legs) * (1 - smooth(.10, .30, B.z + rag))], 0)
        c = paint(c, .22 * smooth(.45, .75, B.z) * (1 - hd), hexc("b59a7c" if coat.endswith("seal") else "aeb0b3"))
        c = paint(c, pts, ink)
        iris, nose = "4f94d6", "2b1f1b" if coat.endswith("seal") else "6a6a70"
    inner = smooth(.10, .22, B.C[:, 0] - B.C[:, 1]) * B.ear                      # the bare skin inside the ears
    c = paint(c, inner * .75, hexc("c58f84") if coat not in ("black", "russian", "british", "siameseseal") else hexc("6d5250"))
    c = np.clip(c * ((1 + .045 * B.strand) * (.60 + .40 * smooth(.1, .9, B.ao)))[:, None], 0, 1)
    c = lerp(c, np.broadcast_to(hexc(nose), c.shape) * np.clip(B.det, .5, 1.2)[:, None], B.nose * (1 - smooth(0, .004, np.abs(x) - .007 - .020 * np.clip((B.z - .757) / .033, 0, 1))))
    line = (1 - smooth(.18, .32, B.L)) * face * (B.z < n[1]) * (np.abs(x) < .06) * (B.y < n[0] + .05)      # the mouth
    c = paint(c, line * .7, hexc("2a1c1a"))
    # the model's own eyes, with the iris in this cat's color and the pupil black
    r, g, b = B.C.T
    ring = smooth(.22, .50, (r - b) / np.maximum(r, .05))
    shine = smooth(.62, .85, B.L) * (1 - ring)
    own = lerp(B.C * .22, np.broadcast_to(hexc(iris), c.shape) * np.clip(B.L / .48, .15, 1.5)[:, None], ring)
    own = lerp(own, np.broadcast_to(np.array([.9, .9, .92], np.float32), c.shape), shine)
    return lerp(c, own, (1 - smooth(B.er * .78, B.er * .98, B.eyed)) * (B.head > .5))


# breed -> (painter, bodies that wear it, coats); the first coat is the breed's best known
COATS = {
    "corgi": (corgi, ("corgi",), ("red", "sable", "tri", "fawn")),
    "shepherd": (shepherd, ("shepherd",), ("tan", "red", "sable", "black", "white")),
    "jackrussell": (jack, ("jack",), ("tan", "black", "tri", "lemon")),
    "yorkie": (yorkie, ("yorkie",), ("bluetan", "bluegold", "blacktan", "blackgold")),
    "greatdane": (dane, ("dane", "puppy"), ("fawn", "brindle", "blue", "black", "harlequin", "mantle", "merle")),
    "dalmatian": (dalmatian, ("labrador", "puppy"), ("black", "liver", "lemon")),
    "bernese": (bernese, ("bernese",), ("rust", "tan")),
    "bordercollie": (collie, ("collie",), ("black", "red", "merle", "tri", "sable")),
    "cat": (cat, ("british",), ("black", "tabbybrown", "tabbygray", "tabbyorange", "calico", "siameseseal", "siameseblue", "british", "britishwhite", "russian", "white")),
}


def picture(B, c):
    g = np.zeros(B.on.shape + (3,), np.float32)
    g[B.on] = c
    i = ndimage.distance_transform_edt(~B.on, return_distances=False, return_indices=True)   # color runs past every seam
    return (np.clip(g[i[0], i[1]], 0, 1)[::-1] * 255 + .5).astype(np.uint8)


def main():
    a = sys.argv[sys.argv.index("--") + 1:]
    work, out, want = a[0], a[1], a[2:]
    os.makedirs(out, exist_ok=True)
    jobs = {}
    for breed, (fn, bodies, coats) in COATS.items():
        for i, body in enumerate(bodies):
            for coat in coats:
                if not want or any(w in (body, breed, breed + ":" + coat) for w in want):
                    jobs.setdefault(body, []).append((fn, breed, coat, "" if i == 0 else "_young"))
    for body, js in jobs.items():
        B = Body(work, body)
        for fn, breed, coat, tail in js:
            Image.fromarray(picture(B, fn(B, coat))).save(os.path.join(out, "%s_%s%s.jpg" % (breed, coat, tail)), quality=92, subsampling=0)
            print("COAT", breed, coat, body, flush=True)


if __name__ == "__main__":
    main()
