"""One sword fern (B1984): arching fronds, each a bent strip with one frond of world_fern_atlas.png (make_ferns.py) on it.
Shared by the fern WorldGrass.cs grows over the woods' floor and the FernPatch set out beside the roads (build_town_art.py)."""
import math
from mathutils import Vector


def plant(rnd, fronds=14, seg=4, size=1.0):
    """Returns corners, faces, a picture place and a normal for each corner. The fern stands at the origin, about 1.5 m across."""
    V, F, U, N = [], [], [], []
    old = fronds * 10 // 14
    for k in range(fronds):
        turn = math.tau * (k * 0.382 + rnd.uniform(-0.03, 0.03))
        out, across = Vector((math.cos(turn), math.sin(turn), 0)), Vector((-math.sin(turn), math.cos(turn), 0))
        long = size * rnd.uniform(0.62, 0.86) * (1 if k < old else 0.72)          # the young ones in the middle are short and stand up
        rise, fall = (rnd.uniform(0.85, 1.15), rnd.uniform(1.1, 1.5)) if k < old else (rnd.uniform(1.25, 1.4), rnd.uniform(0.7, 1.0))
        wide, twist, tile = long * 0.155, rnd.uniform(-0.25, 0.25), k % 8
        p = out * 0.025 * size + Vector((0, 0, -0.03 * size))
        for s in range(seg + 1):
            t = s / seg
            a = rise - fall * t
            d = out * math.cos(a) + Vector((0, 0, math.sin(a)))
            up = d.cross(across)
            up = up if up.z > 0 else -up
            side = (across + up * twist * t).normalized()
            V += [p - side * wide, p + side * wide]
            u0, v0 = tile % 4 / 4, 0.5 * (1 - tile // 4)
            U += [(u0 + 0.004, v0 + 0.006 + 0.488 * t), (u0 + 0.246, v0 + 0.006 + 0.488 * t)]
            N += [(up + Vector((0, 0, 0.8))).normalized()] * 2
            if s < seg:
                b = len(V) - 2
                F.append((b, b + 1, b + 3, b + 2))
                p = p + d * long / seg
    return V, F, U, N
