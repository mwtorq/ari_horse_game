"""Carries a piece of head tack (a bridle) from one horse model to another by matching head landmarks:
the poll (between the ear bases), the eyes and the tip of the muzzle."""
import numpy as np
def unit(v): return v / np.linalg.norm(v)
def head_frame(coat, eyes, poll, muzzle0):
    """coat: Nx3 world points of the body; eyes: Mx3 points of the eye meshes; poll: point between the ear
    bases; muzzle0: a point near the mouth. Returns the frame used to carry a bridle between heads."""
    eye_mid = eyes.mean(axis=0)
    left, right = eyes[eyes[:, 0] > eye_mid[0]].mean(axis=0), eyes[eyes[:, 0] <= eye_mid[0]].mean(axis=0)
    a0 = unit(muzzle0 - poll)
    rel = coat - poll
    t = rel @ a0
    perp = np.linalg.norm(rel - np.outer(t, a0), axis=1)
    head = coat[(t > -0.05) & (perp < 0.3) & (t < np.linalg.norm(muzzle0 - poll) + 0.25)]
    length = float(((head - poll) @ a0).max())
    a = a0
    l = unit((left - right) - ((left - right) @ a) * a)
    n = np.cross(a, l)
    mid = head[(((head - poll) @ a) > 0.3 * length) & (((head - poll) @ a) < 0.7 * length)]
    w = (mid - poll) @ l
    d = (mid - poll) @ n
    # where the eyes sit along the face, so the cheek pieces and browband land in the same place
    eye_t = float((eye_mid - poll) @ a) / length
    return dict(poll=poll, a=a, l=l, n=n, length=length, width=float(w.max() - w.min()), depth=float(d.max() - d.min()),
                dmid=float((d.max() + d.min()) / 2), eye_t=eye_t)
def carry(points, src, dst, grow=1.04):
    rel = points - src["poll"]
    ca = (rel @ src["a"]) / src["length"]
    # piecewise along the face: poll..eye and eye..muzzle keep their own proportions
    ca2 = np.where(ca < src["eye_t"], ca / src["eye_t"] * dst["eye_t"],
                   dst["eye_t"] + (ca - src["eye_t"]) / (1 - src["eye_t"]) * (1 - dst["eye_t"]))
    cl = (rel @ src["l"]) / src["width"] * grow
    cn = ((rel @ src["n"]) - src["dmid"]) / src["depth"] * grow
    return (dst["poll"] + np.outer(ca2 * dst["length"], dst["a"]) + np.outer(cl * dst["width"], dst["l"]) +
            np.outer(cn * dst["depth"] + dst["dmid"], dst["n"]))
