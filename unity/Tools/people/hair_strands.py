"""Strand detail for the townsfolk's MakeHuman hair (B1450, user: "Cityfolk looks odd").

The MakeHuman hair meshes are a few solid shells, and their textures are almost all opaque with soft gray streaks,
so in the game the hair read as a smooth brown hood. This pass works on the textures only (same size, same UVs):

- Finds the way the strands run at every texel (structure tensor of the existing streaks).
- Draws fine strand noise along that way (line integral convolution of white noise).
- Deepens the streaks in the color with it, so single strands read, and writes a matching normal map
  (<name>_nor.png, 512) so each strand catches the light.
- Writes a flow map for the hair shader (<name>_flow.png, 256, Art/Hair.shader): which way the strands run (rg, as a
  doubled angle, so it filters cleanly), how near the root a texel is (b) and the depth of its lock (a).
- Cuts the ends of the hair into strand tips: in a band before the edge where the strands run out (down the map),
  the alpha keeps only the strands long enough to reach it, so the cutout (alpha clip 0.4 in PeopleBuilder) shows
  strand-cut ends instead of a smooth line. The sides and roots of each piece (its seams on the head) stay whole.

- Gathers the strands into locks (locks()): clumps about a finger wide that run the length of the hair with a groove
  between them, in the color, the relief and the flow map, so long hair does not read as one smooth sheet.

The townsfolk's color textures are changed (TOWNSFOLK_HAIR). The rider's and the merfolk's (OWN_COLOR) keep theirs,
and only get the relief and flow maps; a merfolk's shell in FRAY has its ends cut into tips as well. Every run starts again from the untouched textures, read from git at SOURCE_REV
(the last commit before this pass), so it can be rerun and tuned without stacking.

Usage: python3 -I unity/Tools/people/hair_strands.py unity/Assets/People/Art/Textures [name ...]
Needs numpy and pillow.
"""
import os
import io
import multiprocessing
import subprocess
import sys

import numpy as np
from PIL import Image

SOURCE_REV = "bcfc118e4d9fc3bcd8abcd56c0dadf8b806b55e4"
TOWNSFOLK_HAIR = [
    "Cast_Hair_ponytail01_col.png", "Cast_Hair_short04_col.png", "Cast_Hair_elvs_unkempt_french_braid_col.png",
    "Cast_Hair_toigo_inverted_bob_col.png", "Cast_Hair_long01_col.png", "Cast_Hair_short01_col.png",
    "Cast_Hair_toigo_blunt_bob_col.png", "Frank_Hair_col.png", "Rosa_Hair_col.png", "Juan_Hair_col.png",
    "Mary_Hair_col.png", "Gary_Hair_col.png", "Ray_Hair_col.png", "Mark_Hair_col.png",
]
OWN_COLOR = [
    "RiderF_Hair_long_col.png", "RiderF_Hair_shortBob_col.png", "RiderF_Hair_wavyLong_col.png", "RiderF_Hair_wavyBob_col.png",
    "RiderF_Hair_braid_col.png", "RiderF_Hair_pigtails_col.png", "RiderF_Hair_ponytail_col.png", "RiderF_Hair_bun_col.png",
    "RiderM_Hair_prettyShort_col.png", "RiderM_Hair_shortPonytail_col.png",
    "Cast_Hair_culturalibre_hair_01_col.png",
]
# Long or smooth hair, which needs the grooves between locks most (0 to 1). The rest already breaks up on its own.
LOCKS = {"Cast_Hair_long01_col.png": 1.0, "Cast_Hair_toigo_inverted_bob_col.png": 1.0, "Cast_Hair_toigo_blunt_bob_col.png": 1.0,
         "RiderF_Hair_long_col.png": 0.8, "RiderF_Hair_shortBob_col.png": 0.9, "RiderF_Hair_wavyBob_col.png": 0.9, "RiderF_Hair_wavyLong_col.png": 0.8}

# Hair whose strands run out to an airbrushed edge on every side: its ends are cut into single tips there (B2050). Only merfolk
# wear it. Each part: where its strands come from (x, y of the map, 0 to 1), which texels it has, its deepest cut (at 1024).
LINING = lambda x: np.interp(x, [0.10, 0.145, 0.244, 0.40, 0.53, 0.56, 0.78, 0.88, 0.95, 0.99], [0.60, 0.572, 0.513, 0.488, 0.468, 0.468, 0.517, 0.555, 0.59, 0.61])
FRAY = {"Cast_Hair_culturalibre_hair_01_col.png": [
    ("across", lambda x, y: (y > 0.40) & (y < LINING(x)), 210),                      # the shell's plain lining: it runs across the map
    ((0.55, 0.53), lambda x, y: (y > 0.44) & ~((y > 0.74) & (x < 0.365)), 125),      # the shell, out from the crown
    ((0.5, -9.0), lambda x, y: y <= 0.415, 105),                                     # loose locks, root up
    ((-9.0, 0.85), lambda x, y: (y > 0.74) & (x < 0.365), 105)]}                     # loose locks, root to the left


def box(a, r):
    """Box blur of radius r along both axes (cumulative sums, edge clamped)."""
    if r < 1:
        return a
    for ax in (0, 1):
        p = np.pad(a, [(r + 1, r)] * 1 + [(0, 0)] if ax == 0 else [(0, 0), (r + 1, r)], mode="edge")
        c = np.cumsum(p, axis=ax, dtype=np.float64)
        if ax == 0:
            a = (c[2 * r + 1:] - c[:-2 * r - 1]) / (2 * r + 1)
        else:
            a = (c[:, 2 * r + 1:] - c[:, :-2 * r - 1]) / (2 * r + 1)
    return a.astype(np.float32)


def blur(a, r):
    return box(box(box(a, r), r), r)        # three box passes: close to a gaussian


def strands(gray, alpha, rng, scale):
    h, w = gray.shape
    # Strand direction: perpendicular to the mean gradient of the streaks (structure tensor).
    gy, gx = np.gradient(blur(gray, max(1, int(scale))))
    jxx, jyy, jxy = blur(gx * gx, int(6 * scale)), blur(gy * gy, int(6 * scale)), blur(gx * gy, int(6 * scale))
    ang = 0.5 * np.arctan2(2 * jxy, jxx - jyy) + np.pi / 2      # along the strands
    coh = np.sqrt((jxx - jyy) ** 2 + 4 * jxy ** 2) / (jxx + jyy + 1e-6)
    # Where the texture has no clear streaks (flat or masked), let the strands run down the map (v).
    weak = coh < 0.15
    ang[weak] = np.pi / 2
    dx, dy = np.cos(ang), np.sin(ang)
    noise = rng.random((h, w), dtype=np.float32)
    noise = box(noise, 1)
    ys, xs = np.mgrid[0:h, 0:w].astype(np.float32)
    acc = np.zeros((h, w), np.float32)
    L = int(20 * scale)
    for k in range(-L, L + 1):
        xi = np.clip((xs + dx * k).round().astype(np.int32), 0, w - 1)
        yi = np.clip((ys + dy * k).round().astype(np.int32), 0, h - 1)
        acc += noise[yi, xi]
    acc /= 2 * L + 1
    acc = (acc - acc.mean()) / (acc.std() + 1e-6)          # zero mean, unit spread
    return acc, dx, dy


def along(a, dx, dy, reach, times, step=None):
    """Smooth a along the strands only, again and again, so it follows their bends: long locks, no blotches."""
    h, w = a.shape
    ys, xs = np.mgrid[0:h, 0:w].astype(np.float32)
    ks = range(-reach, reach + 1, step or max(1, reach // 8))
    idx = [(np.clip((ys + dy * k).round().astype(np.int32), 0, h - 1), np.clip((xs + dx * k).round().astype(np.int32), 0, w - 1)) for k in ks]
    for _ in range(times):
        a = sum(a[i] for i in idx) / len(idx)
    return a


def locks(gray, rng, scale):
    """Height of the hair gathered into locks: round-topped clumps about 24 texels wide (at 1024) with narrow grooves
    between them, 0 in a groove to 1 on top. They follow a broader strand direction than the single strands do, so the
    swirls painted into some textures don't break them up."""
    gy, gx = np.gradient(blur(gray, max(1, int(scale))))
    r = max(4, int(26 * scale))
    jxx, jyy, jxy = blur(gx * gx, r), blur(gy * gy, r), blur(gx * gy, r)
    ang = 0.5 * np.arctan2(2 * jxy, jxx - jyy) + np.pi / 2
    dx, dy = np.cos(ang), np.sin(ang)
    a = blur(rng.random(gray.shape, dtype=np.float32), max(2, int(5 * scale)))
    a = along(a, dx, dy, max(8, int(64 * scale)), 5)
    a = a - blur(a, max(8, int(22 * scale)))
    a = a / (a.std() + 1e-6)
    return np.clip(np.abs(a) * 1.5, 0.0, 1.0) ** 0.6            # the zero lines of the noise are the grooves


def root_band(alpha, dx, dy, r):
    """1 at the root of a strand (where walking back along it, up the map, leaves the hair), fading to 0 at r texels."""
    # The edge of the map counts as the end of the hair too (a shell whose roots lie on the map's top row).
    pad = lambda m, v: np.pad(m, 1, mode="constant", constant_values=v) if v is not None else np.pad(m, 1, mode="edge")
    return tip_band(pad(alpha, 0.0)[::-1], pad(dx, None)[::-1], -pad(dy, None)[::-1], r, 4)[::-1][1:-1, 1:-1]


def tip_band(alpha, dx, dy, r, step=1):
    """1 near the end of a strand (where walking on along the strand, down the map, leaves the hair), 0 elsewhere.
    Only the tips are cut: the sides and the roots of each piece (seams on the head) stay whole."""
    h, w = alpha.shape
    sgn = np.where(dy < 0, -1.0, 1.0).astype(np.float32)       # point the strands down the map, to their tips
    ux, uy = dx * sgn, dy * sgn
    ys, xs = np.mgrid[0:h, 0:w].astype(np.float32)
    solid = alpha > 0.5
    band = np.zeros((h, w), np.float32)
    for k in range(1, r + 1, step):
        xi = np.clip((xs + ux * k).round().astype(np.int32), 0, w - 1)
        yi = np.clip((ys + uy * k).round().astype(np.int32), 0, h - 1)
        out = ~solid[yi, xi]
        band = np.maximum(band, np.where(out, 1.0 - (k - 1) / r, 0.0))
    return band * solid


def fray(alpha, dx, dy, crown, where, rng, scale, long):
    """The alpha with its ends cut into tips: locks that stop at different heights, and in each of them single strands of their
    own length. long is the deepest cut in texels at 1024."""
    h, w = alpha.shape
    ys, xs = np.mgrid[0:h, 0:w].astype(np.float32)
    if crown == "across":                                                    # no streaks to follow there, and no edge to find
        dx, dy, crown = np.ones_like(dx), np.zeros_like(dy), None
    sgn = 1.0 if crown is None else np.where(dx * (xs - crown[0] * w) + dy * (ys - crown[1] * h) < 0, -1.0, 1.0).astype(np.float32)
    ux, uy = dx * sgn, dy * sgn
    area = where(xs / w, ys / h)
    left, r = np.full((h, w), 1e6, np.float32), int(long * scale)            # how far on its strand ends
    px, py = xs.copy(), ys.copy()
    for k in range(1, r + 1):                                                # walk on along the bends of the strand
        xi, yi = np.clip(px.round().astype(np.int32), 0, w - 1), np.clip(py.round().astype(np.int32), 0, h - 1)
        px += ux[yi, xi]
        py += uy[yi, xi]
        gone = alpha[np.clip(py.round().astype(np.int32), 0, h - 1), np.clip(px.round().astype(np.int32), 0, w - 1)] < 0.4
        left = np.where(gone & (left > 1e5), k, left)

    if crown is None:
        left = np.maximum(0.0, np.minimum(xs - 0.11 * w, 0.975 * w - xs))

    def streaks(width, seed):
        a = along(box(seed, width), dx, dy, max(8, int(36 * scale)), 7, 1)     # every texel, or the tips come out as combs
        a = a - blur(a, max(8, int(40 * scale)))
        rank = a.ravel().argsort().argsort().reshape(a.shape) / a.size        # even from 0 to 1, whatever the noise
        return rank.astype(np.float32)
    lock = streaks(max(2, int(5 * scale)), rng.random((h, w), dtype=np.float32))
    hair = streaks(1, rng.random((h, w), dtype=np.float32))
    need = r * (0.50 * lock + 0.50 * hair ** 1.5)
    keep = np.clip((left - need) / (10 * scale) + 0.5, 0.0, 1.0)
    return np.where(area, alpha * keep, alpha)


def process(src, dst, seed, own_color=False):
    im = Image.open(io.BytesIO(src)).convert("RGBA")
    a = np.asarray(im).astype(np.float32) / 255.0
    rgb, alpha = a[..., :3], a[..., 3]
    gray = rgb.mean(axis=2)
    scale = im.size[0] / 1024.0
    rng = np.random.default_rng(seed)
    n, dx, dy = strands(gray, alpha, rng, max(0.5, scale))
    much = LOCKS.get(os.path.basename(dst), 0.35)
    clump = locks(gray, np.random.default_rng(seed + 7000), max(0.5, scale))
    # Broad light and dark patches painted into the texture read as blotches on the head: even them out.
    solid = (alpha > 0.4).astype(np.float32)
    broad = blur(gray * solid, int(28 * scale)) / np.maximum(blur(solid, int(28 * scale)), 0.05)
    mean = float((gray * solid).sum() / max(1.0, solid.sum()))
    rgb = rgb * np.clip(mean / np.maximum(broad, 0.05), 0.75, 1.5)[..., None] ** (0.7 * much)
    # Color: deeper streaks, so single strands read (darker gaps between lighter strands).
    shade = np.clip(1.0 + 0.12 * n, 0.7, 1.25)[..., None]
    groove = 1.0 - 0.5 * much * (1.0 - clump)
    shade = shade * (groove / float((groove * solid).sum() / max(1.0, solid.sum())))[..., None]     # same overall color
    rgb2 = np.clip(rgb * shade, 0.0, 1.0)
    # Alpha: a band inside every edge of the opaque regions keeps only the strands long enough to reach it.
    band = tip_band(alpha, dx, dy, max(2, int(40 * scale)))
    tips = np.clip(0.5 + 0.35 * n - band * 0.75, 0.0, 1.0)      # strand length left at this depth
    cut = np.clip((tips - 0.12) * 3.0, 0.0, 1.0)
    alpha2 = np.where(band > 0.02, np.minimum(alpha, alpha * (0.35 + 0.65 * cut) + 0.0), alpha)
    out = np.dstack([rgb2, alpha2])
    if not own_color:
        Image.fromarray((out * 255.0 + 0.5).astype(np.uint8), "RGBA").save(dst)
    elif os.path.basename(dst) in FRAY:
        ends = alpha
        for crown, where, long in FRAY[os.path.basename(dst)]:
            ends = np.minimum(ends, fray(alpha, dx, dy, crown, where, np.random.default_rng(seed + 9000), scale, long))
        Image.fromarray((np.dstack([a[..., :3], ends]) * 255.0 + 0.5).astype(np.uint8), "RGBA").save(dst)
    # Strand relief (second pass): a normal map from the same strands, so each one catches the light on its own.
    hgt = blur(n, 1) + blur(clump, max(1, int(2 * scale))) * 5.0 * much
    gy_i, gx_i = np.gradient(hgt)
    k = 0.9
    nx, ny, nz = -gx_i * k, gy_i * k, np.ones_like(hgt)       # image rows run down the map, v runs up
    ln = np.sqrt(nx * nx + ny * ny + nz * nz)
    nrm = np.dstack([nx / ln, ny / ln, nz / ln]) * 0.5 + 0.5
    nor = Image.fromarray((nrm * 255.0 + 0.5).astype(np.uint8), "RGB").resize((512, 512), Image.LANCZOS)
    nor.save(dst.replace("_col.png", "_nor.png"))
    # Flow for the hair shader. v runs up the map while image rows run down, so the angle is mirrored.
    ang = np.arctan2(-dy, dx)
    # Locks a few strands wide that run the length of the hair. Short ones read as blotches on light hair.
    lock = along(blur(rng.random(n.shape, dtype=np.float32), max(1, int(1.5 * scale))), dx, dy, max(8, int(48 * scale)), 4)
    lock = lock - blur(lock, max(8, int(24 * scale)))           # no broad patches
    lock = np.clip(0.5 + 0.18 * lock / (lock.std() + 1e-6), 0.0, 1.0)
    lock = np.clip(lock - 0.4 * much * (1.0 - clump), 0.0, 1.0)
    # Smoothed inside the hair only, so the value is 1 right at the hairline and falls steadily inward: the shader
    # opens the hairline strand by strand from it (Art/Hair.shader, _Hairline).
    rb, inside = root_band(alpha, dx, dy, max(8, int(130 * scale))), (alpha > 0.5).astype(np.float32)
    root = blur(rb * inside, max(2, int(8 * scale))) / np.maximum(blur(inside, max(2, int(8 * scale))), 0.05)
    flow = np.dstack([blur(np.cos(2 * ang).astype(np.float32), 2) * 0.5 + 0.5, blur(np.sin(2 * ang).astype(np.float32), 2) * 0.5 + 0.5,
                      np.clip(root, 0, 1), lock])
    small = [Image.fromarray((np.clip(flow[..., c], 0, 1) * 255.0 + 0.5).astype(np.uint8)).resize((256, 256), Image.LANCZOS) for c in range(4)]
    Image.merge("RGBA", small).save(dst.replace("_col.png", "_flow.png"))
    kept = float((alpha2 > 0.4).mean()) / max(1e-6, float((alpha > 0.4).mean()))
    print(f"{os.path.basename(dst)}: {im.size[0]}px, opaque kept {kept:.2f}")


def one(job):
    tex, i, f = job
    root = subprocess.run(["git", "-C", tex, "rev-parse", "--show-toplevel"], capture_output=True, text=True, check=True).stdout.strip()
    rel = os.path.relpath(os.path.abspath(tex), root).replace(os.sep, "/")
    src = subprocess.run(["git", "-C", root, "show", f"{SOURCE_REV}:{rel}/{f}"], capture_output=True)
    if src.returncode != 0:
        print("missing", f)
        return
    process(src.stdout, os.path.join(tex, f), 1450 + i, f in OWN_COLOR)


def main():
    """All the textures, or only those whose name holds one of the words after the folder."""
    tex, words = sys.argv[1], sys.argv[2:]
    jobs = [(tex, i, f) for i, f in enumerate(TOWNSFOLK_HAIR + OWN_COLOR) if not words or any(w in f for w in words)]
    with multiprocessing.Pool() as pool:
        pool.map(one, jobs, chunksize=1)


if __name__ == "__main__":
    main()
