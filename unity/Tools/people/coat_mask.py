"""Show coat details (B434), step 2: from coat_uv_dump.py's triangles, rasterize each rider's Shirt_Button
texture into 3D positions and paint the coat's tailoring as masks for make_wardrobe.py (data/coat_*_{F,M}.png):
  coat_open:    the V opening of the lapels at the chest (the shirt shows there)
  coat_lines:   the lapel edges and the front closure below them (sewn edges)
  coat_buttons: two buttons on the closure
  coat_lapel:   the face of the lapels (they roll toward the light)

  python3 coat_mask.py <dump.pkl>
"""
import os, sys, pickle
import numpy as np
from PIL import Image, ImageFilter

S = 1024
d = pickle.load(open(sys.argv[1], 'rb'))
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data'); os.makedirs(OUT, exist_ok=True)


def posmap(tris):
    pos = np.zeros((S, S, 3), np.float32); nrm = np.zeros((S, S, 3), np.float32); cov = np.zeros((S, S), bool)
    for P, N, U in tris:
        P = np.array(P, np.float32); U = np.array(U, np.float32) * [S, S]; U[:, 1] = S - U[:, 1]
        x0, y0 = np.maximum(np.floor(U.min(0)).astype(int), 0); x1, y1 = np.minimum(np.ceil(U.max(0)).astype(int), S - 1)
        if x1 < x0 or y1 < y0: continue
        ys, xs = np.mgrid[y0:y1 + 1, x0:x1 + 1]; px, py = xs + 0.5, ys + 0.5
        (ax, ay), (bx, by), (cx, cy) = U
        den = (by - cy) * (ax - cx) + (cx - bx) * (ay - cy)
        if abs(den) < 1e-9: continue
        w0 = ((by - cy) * (px - cx) + (cx - bx) * (py - cy)) / den; w1 = ((cy - ay) * (px - cx) + (ax - cx) * (py - cy)) / den
        w2 = 1 - w0 - w1
        m = (w0 >= -0.02) & (w1 >= -0.02) & (w2 >= -0.02)
        p = w0[..., None] * P[0] + w1[..., None] * P[1] + w2[..., None] * P[2]
        pos[ys[m], xs[m]] = p[m]; nrm[ys[m], xs[m]] = N; cov[ys[m], xs[m]] = True
    return pos, nrm, cov


def save(a, name, blur):
    Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(blur)).save(os.path.join(OUT, name))


for tag, tris in d.items():
    pos, nrm, cov = posmap(tris)
    x, y, z = pos[..., 0], pos[..., 1], pos[..., 2]
    zt = z[cov].max()                                    # the collar
    ymid = np.median(y[cov])
    front = cov & (nrm[..., 1] < -0.2) & (np.abs(x) < 0.16) & (y < ymid)
    zb = zt - 0.25                                       # where the lapels meet, mid chest
    top = zt - 0.035
    u = np.clip((z - zb) / (top - zb), 0, 1)
    v = 0.012 + 0.05 * u                                 # half width of the V opening at this height
    inV = front & (z > zb) & (z < top + 0.03)
    opening = inV & (np.abs(x) < v)
    edge = inV & (np.abs(np.abs(x) - v) < 0.0045)
    lapel_out = inV & (np.abs(np.abs(x) - (v + 0.045 * (0.4 + 0.6 * u))) < 0.004) & (z > zb + 0.06)
    lapel = inV & (np.abs(x) > v) & (np.abs(x) < v + 0.045 * (0.4 + 0.6 * u)) & (z > zb + 0.02)
    closure = front & (z <= zb) & (np.abs(x - 0.006) < 0.003)
    buttons = np.zeros_like(z, bool)
    for bz in (zb - 0.05, zb - 0.13):
        buttons |= front & ((x - 0.006) ** 2 + (z - bz) ** 2 < 0.0095 ** 2)
    save(opening.astype(np.float32), f'coat_open_{tag}.png', 1.2)
    save((edge | lapel_out | closure).astype(np.float32), f'coat_lines_{tag}.png', 0.8)
    save(buttons.astype(np.float32), f'coat_buttons_{tag}.png', 0.8)
    save(lapel.astype(np.float32), f'coat_lapel_{tag}.png', 1.5)
    print('RESULT', tag, int(opening.sum()), int(edge.sum()), int(buttons.sum()))
