"""The outside of the barn models (B1984): the ribs of the metal roofs run down the slope, as rain needs them to, and not
along it; the roofs' cut edges are plain metal, not a row of colored squares; and trim boards that lay in one plane with
another no longer share a surface, which flickers.

    python3 -I Tools/blender/barn_shell.py Assets/Ranch/Art        sets it right in the barn and wing models as they are

build_env.py, build_barn_wing.py and build_rundown.py call shell() themselves. A second run changes nothing.
"""
import os, sys

TILE = 2.0                  # meters to the picture: fifteen ribs
PLAIN = 31 / 1024           # a place between two ribs, where the metal is flat


def roof(bm, uv, mats):
    from mathutils import Vector
    up, count = Vector((0, 0, 1)), 0
    for f in bm.faces:
        if f.material_index not in mats:
            continue
        n = f.normal
        P = [l.vert.co for l in f.loops]
        flat = Vector((n.x, n.y, 0))
        if flat.length < .02:
            along = Vector((1, 0, 0))
        else:
            along = up.cross(flat).normalized()
        k = 0 if abs(along.x) > abs(along.y) else 1
        if along[k] < 0:
            along = -along
        hill = n.cross(along).normalized()
        if hill.z < 0:
            hill = -hill
        a, h = [p.dot(along) for p in P], [p.dot(hill) for p in P]
        la, lh = max(a) - min(a), max(h) - min(h)
        count += 1
        if min(la, lh) < .17 < max(la, lh) or abs(n.z) < .2:     # a cut edge
            long = a if la > lh else h
            for l, v in zip(f.loops, long):
                l[uv].uv = (PLAIN, v / TILE)
        else:
            for l, u, v in zip(f.loops, a, h):
                l[uv].uv = (u / TILE, v / TILE)
    return count


def trim(bm, mats, islands):
    """Moves one board of every pair whose faces lie in one plane and overlap, 3 mm out from the other."""
    parts = []
    for part in islands(bm):
        if part[0].material_index not in mats:
            continue
        vs = list({v for f in part for v in f.verts})
        parts.append([vs, [min(v.co[i] for v in vs) for i in range(3)], [max(v.co[i] for v in vs) for i in range(3)]])
    moved = 0
    for _ in range(6):
        again = False
        for i, (vs, lo, hi) in enumerate(parts):
            for _, lo2, hi2 in parts[:i]:
                over = [min(hi[k], hi2[k]) - max(lo[k], lo2[k]) for k in range(3)]
                if min(over) <= .004:
                    continue
                for k in (0, 1):
                    if hi[k] - lo[k] > .1 or hi2[k] - lo2[k] > .1:
                        continue
                    out = 1 if lo[k] + hi[k] > 0 else -1
                    if abs((hi if out > 0 else lo)[k] - (hi2 if out > 0 else lo2)[k]) < .0015:
                        for v in vs:
                            v.co[k] += out * .003
                        lo[k] += out * .003
                        hi[k] += out * .003
                        moved += 1
                        again = True
        if not again:
            break
    return moved


# which of two parts in one plane comes forward
FORWARD = {"trim_white": 3, "trim_worn": 3, "foundation": 2, "stall_boards": 1, "porch_wood": 1, "barn_red": 0, "barn_red_worn": 0, "roof_metal": 0, "roof_rust": 0, "metal_dark": 0}


def measure(bm, names, islands, kinds):
    out = []
    for part in islands(bm):
        kind = names[part[0].material_index]
        if kind in kinds:
            vs = list({v for f in part for v in f.verts})
            out.append([kind, vs, [min(v.co[i] for v in vs) for i in range(3)], [max(v.co[i] for v in vs) for i in range(3)], part])
    return out


def apart(bm, names, islands):
    """Where two materials share one plane (they would flicker), the trim, the stone or the lining comes 3 mm forward."""
    parts, moved = measure(bm, names, islands, FORWARD), 0
    for kind, vs, lo, hi, part in parts:                    # a stall's bar that ends flush with the barn's old boards ends just inside them
        if kind == "metal_dark" and len(part) == 6 and hi[0] - lo[0] > 1 and hi[1] - lo[1] < .04 and hi[2] - lo[2] < .04:
            for end, inward in ((lo, .004), (hi, -.004)):
                if abs(abs(end[0]) - 5.34) < .0012:
                    for v in vs:
                        if abs(v.co.x - end[0]) < .0005:
                            v.co.x += inward
                    end[0] += inward
                    moved += 1
    for _ in range(4):
        again = 0
        for a in parts:
            for b in parts:
                if FORWARD[a[0]] <= FORWARD[b[0]] or any(a[2][k] > b[3][k] + .001 or b[2][k] > a[3][k] + .001 for k in range(3)):
                    continue
                for k in range(3):
                    if any(min(a[3][j], b[3][j]) - max(a[2][j], b[2][j]) < .004 for j in range(3) if j != k):
                        continue
                    for side in (2, 3):
                        if abs(a[side][k] - b[side][k]) > .0012 or (k == 2 and (side == 2 and a[2][2] < .1)):
                            continue
                        out = .003 if side == 3 else -.003
                        for v in a[1]:
                            if abs(v.co[k] - a[side][k]) < .0005:
                                v.co[k] += out
                        a[side][k] += out
                        again += 1
        moved += again
        if not again:
            break
    return moved


def casings(bm, names, islands):
    """Window trim is joined as a carpenter does it: the top and bottom boards run across and the side boards fit between them."""
    boards, cut = measure(bm, names, islands, ("trim_white", "trim_worn")), 0
    size = lambda p, k: p[3][k] - p[2][k]
    flat = [p for p in boards if .10 < size(p, 2) < .14 and min(size(p, 0), size(p, 1)) < .08 and max(size(p, 0), size(p, 1)) > .5]
    for p in boards:
        if not (size(p, 2) > .5 and .10 < max(size(p, 0), size(p, 1)) < .14 and min(size(p, 0), size(p, 1)) < .08):
            continue
        for q in flat:
            if any(min(p[3][k], q[3][k]) - max(p[2][k], q[2][k]) < .02 for k in range(3)):
                continue
            for side, other in ((3, 2), (2, 3)):
                if .02 < (p[side][2] - q[side][2]) * (1 if side == 3 else -1) < .07:
                    for v in p[1]:
                        if abs(v.co.z - p[side][2]) < .002:
                            v.co.z = q[other][2]
                    p[side][2] = q[other][2]
                    cut += 1
    return cut


def battens(bm, uv, names, islands):
    """The wings' wall strips stop on the stone, and the back wall has them above and below its windows too."""
    import bmesh
    wall = [p for p in measure(bm, names, islands, ("barn_red",)) if p[3][2] - p[2][2] > 1 and .04 < p[3][0] - p[2][0] < .08 and .04 < p[3][1] - p[2][1] < .08]
    done = 0

    def cut(part, lo, hi):
        vs, z0, z1 = part[1], part[2][2], part[3][2]
        for f in part[4]:
            f.normal_update()
            ls = list(f.loops)
            a, b = max(ls, key=lambda l: l.vert.co.z), min(ls, key=lambda l: l.vert.co.z)
            slope = (a[uv].uv - b[uv].uv) / (a.vert.co.z - b.vert.co.z) if a.vert.co.z - b.vert.co.z > .5 else None
            same = {l: [m for m in ls if m is not l and abs(m.vert.co.z - l.vert.co.z) > .5] for l in ls}
            if slope is None:
                continue
            new = {}
            for l in ls:
                m = min(same[l], key=lambda m: (m.vert.co.xy - l.vert.co.xy).length)
                g = (m[uv].uv - l[uv].uv) / (m.vert.co.z - l.vert.co.z)
                new[l] = l[uv].uv + g * ((lo if l.vert.co.z < (z0 + z1) / 2 else hi) - l.vert.co.z)
            for l, c in new.items():
                l[uv].uv = c
        for v in vs:
            v.co.z = lo if v.co.z < (z0 + z1) / 2 else hi if hi != z1 else v.co.z
    back = sorted((p for p in wall if p[3][1] > .03), key=lambda p: p[2][0])
    if back:
        half, pitch = 7.94, 3.9
        starts, have = [-7.8 + pitch * i for i in range(4)], [(p[2][0] + p[3][0]) / 2 for p in back]
        x, src = -half + .21, back[0]
        while x < half:
            if min(abs(x - h) for h in have) > .05 and min(abs(x - (s + pitch / 2)) for s in starts) <= .56:
                for lo, hi in ((.2, 1.85), (2.95, src[3][2])):
                    got = bmesh.ops.duplicate(bm, geom=list(src[4]) + list({e for f in src[4] for e in f.edges}) + src[1])
                    vs, fs = [g for g in got["geom"] if isinstance(g, bmesh.types.BMVert)], [g for g in got["geom"] if isinstance(g, bmesh.types.BMFace)]
                    for v in vs:
                        v.co.x += x - have[0]
                    cut([None, vs, list(src[2]), list(src[3]), fs], lo, hi)
                    done += 1
            x += .42
    for p in wall:
        if p[2][2] < .1:
            cut(p, .2, p[3][2])
            done += 1
    return done


def shell(ob):
    import bmesh
    from stall_boards import islands
    names = [m.name.split(".")[0] for m in ob.data.materials]
    bm = bmesh.new()
    bm.from_mesh(ob.data)
    bm.normal_update()
    uv = bm.loops.layers.uv.active
    done = (roof(bm, uv, {i for i, n in enumerate(names) if n in ("roof_metal", "roof_rust")}),
            casings(bm, names, islands) + trim(bm, {i for i, n in enumerate(names) if n in ("trim_white", "trim_worn")}, islands) + apart(bm, names, islands),
            battens(bm, uv, names, islands) if ob.name.startswith("BarnWing") else 0)
    bm.to_mesh(ob.data)
    bm.free()
    return done


if __name__ == "__main__":
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import stall_boards
    models = sys.argv[2:] or stall_boards.BARNS + ("BarnBackDoor",)
    stall_boards.relay(os.path.abspath(sys.argv[1]), shell, "roof faces %d, trim boards moved %d, wall strips %d", models)
