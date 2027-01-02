"""Hard edges inside a pale coat (B1984). The gray Arabian's picture was laid over a darker one, so a sharp wavy line ran round
each hind leg below the stifle, with murky patches under it. This takes the broad tone of the coat (its spots and hairs left
out), softens it inside each piece of the picture and lifts the patches, then puts the spots and hairs back.
A finished picture carries "+edges" in its note and is skipped. Run after coat_nostrils.py, from unity/:
python3 Tools/blender/coat_edges.py [--try] [picture ...]      with no names it does the one picture that needs it."""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from coat_joins import SEAMS, even

NEED = ["Assets/Breeds/Art/Textures/horse_coat_arabian_gray.jpg"]


def main(paths, trial):
    for p in paths:
        im = Image.open(p); note = im.info.get("comment", b"")
        if b"+edges" in note: continue
        a = np.asarray(im.convert("RGB"), np.float32) / 255; n = a.shape[0]; k = n / 1024
        ins = np.asarray(SEAMS.resize((n, n), Image.BILINEAR)) > 200; lab = nd.label(ins)[0]; out = a.copy()
        yy, xx = np.mgrid[0:n, 0:n] / k
        base = np.maximum(np.dstack([nd.median_filter(a[..., c], size=int(15 * k)) for c in range(3)]), .03)
        mid = np.median(base[ins], 0); area = np.bincount(lab.ravel())
        for i in range(1, len(area)):
            m = lab == i
            if area[i] < 20000 * k * k: continue                 # the body and the legs; not the eyes, ears and soles
            # Hooves, nostrils and eyes keep their own color: only hair counts, and only hair is changed.
            sat = base.max(2) - base.min(2); hair = m & (sat < .13 + .05 * base.max(2)) & ~((yy < 190) & (xx > 715))
            hair = nd.binary_erosion(hair, iterations=int(3 * k)) | (hair & nd.binary_erosion(m, iterations=2) & nd.binary_opening(hair, iterations=int(4 * k)))
            w = nd.gaussian_filter(hair.astype(np.float32), 24 * k) + 1e-4
            soft = np.dstack([nd.gaussian_filter(np.log(base[..., c]) * hair, 24 * k) / w for c in range(3)])
            low = np.minimum(0, soft - np.log(mid)); soft = soft - .62 * low          # patches come most of the way up to the coat
            keep = nd.gaussian_filter(nd.binary_dilation(hair, iterations=int(2 * k)).astype(np.float32), 1.5 * k)[..., None]
            fine = a / base; fine = np.minimum(fine, 1.04 + .25 * np.maximum(0, fine - 1.04))         # the old edge also had a bright rim
            out = np.where(m[..., None], a * (1 - keep) + fine * np.exp(soft) * keep, out)
        full = nd.distance_transform_edt(~ins, return_distances=False, return_indices=True); far = (~ins) & (nd.distance_transform_edt(~ins) < 8 * k)
        out = np.where(far[..., None], out[full[0], full[1]], out)                 # the rim round each piece, for the small copies
        piece = nd.grey_dilation(lab, size=(9, 9)); out, was = even(np.clip(out, 0, 1), ins.astype(np.float32), piece); out, now = even(out, ins.astype(np.float32), piece)
        Image.fromarray((out * 255 + .5).astype(np.uint8)).save("/tmp/bn/" + p[7:] if trial else p, quality=93, comment=note + b"+edges")
        print(os.path.basename(p), "done; step at the joins %.1f%% -> %.1f%%" % (was * 100, now * 100))


if __name__ == "__main__":
    main([x for x in sys.argv[1:] if x != "--try"] or NEED, "--try" in sys.argv)
