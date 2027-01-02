"""The City Horse Market's stacked hay bales (B1984), which were plain blocks in one seamless picture: every block the size of a
small square bale becomes a packed bale with soft corners, two sunk strings, a slight turn of its own and its own piece of the
picture. Sides pressed against another bale or the floor are left out, and a plain block inside keeps the seams closed, so a stack costs about 24 faces a bale.

    python3 -I Tools/blender/town_bales.py Assets/World/Art/Models/Town/LM_HorseMarket.fbx        changes the model as it is

build_landmarks.py calls soften() for the same model. The light copy for far away keeps its blocks. A second run changes nothing.
"""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

TILE = 1.05


def _blocks(bm, slot):
    """Every block of that material the size of a bale: (its faces, middle, turn, (length, width, height))."""
    from mathutils import Vector
    from stall_boards import islands
    out = []
    todo = {f for f in bm.faces if f.material_index == slot}
    for part in islands(bm):
        if part[0] not in todo or len(part) not in (6, 12):
            continue
        vs = {tuple(round(c, 4) for c in v.co) for f in part for v in f.verts}
        if len(vs) != 8:
            continue
        z0, z1 = min(v[2] for v in vs), max(v[2] for v in vs)
        foot = [Vector(v[:2]) for v in vs if v[2] < (z0 + z1) / 2]
        if len(foot) != 4 or not .36 < z1 - z0 < .46:
            continue
        mid = sum(foot, Vector((0, 0))) / 4
        a = foot[0]
        rest = sorted(foot[1:], key=lambda p: (p - a).length)
        w, l = rest[0] - a, rest[1] - a
        if not (.48 < w.length < .6 and .9 < l.length < 1.2):
            continue
        out.append((part, Vector((mid.x, mid.y, (z0 + z1) / 2)), math.atan2(l.y, l.x), (l.length, w.length, z1 - z0)))
    return out


def soften(ob):
    import bpy, bmesh
    from mathutils import Matrix, Vector, noise
    me = ob.data
    names = [m.name.split(".")[0] for m in me.materials]
    if "t_bale" not in names:
        return 0
    W2, N2 = ob.matrix_world.copy(), ob.matrix_world.inverted()
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.transform(bm, matrix=W2, verts=bm.verts)
    hay = names.index("t_bale")
    bmesh.ops.remove_doubles(bm, verts=list({v for f in bm.faces if f.material_index == hay for v in f.verts if all(g.material_index == hay for g in v.link_faces)}), dist=1e-4)
    found = _blocks(bm, hay)
    if not found:
        bm.free()
        return 0
    if "t_rope" not in names:
        me.materials.append(bpy.data.materials.get("t_rope") or bpy.data.materials.new("t_rope"))
        names.append("t_rope")
    rope = names.index("t_rope")
    uv = bm.loops.layers.uv.active
    frames = [(Matrix.Translation(mid) @ Matrix.Rotation(turn, 4, 'Z')).inverted() for _, mid, turn, _ in found]
    low = min(mid.z - s[2] / 2 for _, mid, _, s in found)
    near = {}
    for i, (_, mid, _, _) in enumerate(found):
        near.setdefault((int(mid.x // 1.3), int(mid.y // 1.3)), []).append(i)

    def covered(p, me_):
        cx, cy = int(p.x // 1.3), int(p.y // 1.3)
        for a in (-1, 0, 1):
            for b in (-1, 0, 1):
                for i in near.get((cx + a, cy + b), ()):
                    if i != me_:
                        q, s = frames[i] @ p, found[i][3]
                        if all(abs(q[k]) < s[k] / 2 + .02 for k in range(3)):
                            return True
        return p.z < low
    made = 0
    for i, (part, mid, turn, (L, W, H)) in enumerate(found):
        rnd = random.Random(i * 7 + 3)
        M = Matrix.Translation(mid + Vector((rnd.uniform(-.008, .008), rnd.uniform(-.008, .008), 0))) @ Matrix.Rotation(turn + rnd.uniform(-.022, .022) + (math.pi if rnd.random() < .5 else 0), 4, 'Z')
        hx, hy, hz, c = L / 2 + .012, W / 2 + .010, H / 2 + .005, .042         # pressed together: no gap to look through
        s = hx * .5
        # stations along the bale: (x, how far the skin is pulled in, rope?)
        at = [(-hx, .03, 0), (-hx + .035, .004, 0), (-s - .007, .012, 0), (-s + .007, .012, 1), (0, -.008, 0), (s - .007, .012, 0), (s + .007, .012, 1), (hx - .035, .004, 0), (hx, .03, 0)]
        sec = [(hy - c, -hz), (hy, -hz + c), (hy, hz - c), (hy - c, hz), (-hy + c, hz), (-hy, hz - c), (-hy, -hz + c), (-hy + c, -hz)]
        shift = (rnd.random(), rnd.random())
        rows = []
        for x, pull, _ in at:
            row = []
            for y, z in sec:
                n = noise.noise(Vector((x * 4 + i, y * 5, z * 5))) * .012
                p = Vector((x + (n if abs(x) == hx else 0), y * (1 - (pull - n) / hy), z if z < 0 else z * (1 - (pull * .6 - n * .4) / hz)))
                row.append((bm.verts.new(M @ p), p))
            rows.append(row)

        def put(ids, mat, axis=None, keep=False):
            co = [v.co for v, _ in ids]
            mid_ = sum(co, Vector()) / len(co)
            nrm = (co[1] - co[0]).cross(co[2] - co[0]).normalized()
            if nrm.dot(mid_ - M.translation) < 0:
                ids, nrm = ids[::-1], -nrm               # out of the bale
            if covered(mid_ + nrm * .055, i) and not keep:
                return 0
            f = bm.faces.new([v for v, _ in ids])
            f.material_index, f.smooth = mat, mat == hay and axis is None
            f.normal_update()
            k = 0 if axis else max((1, 2) if axis is None else (0, 1, 2), key=lambda a: abs((M.to_3x3().inverted() @ f.normal)[a]))
            for lp, (_, p) in zip(f.loops, ids):
                u, v = ((p.y, p.z), (p.x, p.z), (p.x, p.y))[k]
                lp[uv].uv = (u / TILE + shift[0] + k * .31, v / TILE + shift[1] + k * .17)
            return 1
        ends = [put(rows[0], hay, True), put(rows[-1][::-1], hay, True)]
        made += sum(ends)
        for band, ((ra, rb), (_, _, tied)) in enumerate(zip(zip(rows, rows[1:]), at[1:])):
            side = lambda k: [ra[(k + 1) % 8], rb[(k + 1) % 8], rb[k], ra[k]]
            end = band == 0 and ends[0] or band == len(rows) - 2 and ends[1]
            shown = {k: put(side(k), rope if tied else hay, keep=bool(end)) for k in (1, 3, 5, 7)}
            made += sum(shown.values())
            for k in (0, 2, 4, 6):                       # a soft edge shows when either side of it does
                if end or shown[(k - 1) % 8] or shown[(k + 1) % 8]:
                    made += put(side(k), rope if tied else hay, keep=True)
        if sum(ends) < 2 or not all(shown.values()):     # sides are missing: a plain block inside stops anyone looking through the seams
            g = .022
            V = [(bm.verts.new(M @ Vector(p)), Vector(p)) for p in [(x, y, z) for x in (-hx + .034, hx - .034) for y in (-hy + g, hy - g) for z in (-hz + g, hz - g)]]
            for ids in ((0, 1, 3, 2), (4, 6, 7, 5), (0, 4, 5, 1), (2, 3, 7, 6), (1, 5, 7, 3)):
                made += put([V[q] for q in ids], hay, False, keep=True)
    bmesh.ops.delete(bm, geom=[f for part, _, _, _ in found for f in part], context='FACES')
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
    bmesh.ops.transform(bm, matrix=N2, verts=bm.verts)
    bm.to_mesh(me)
    bm.free()
    print("BALES", ob.name, len(found), "blocks,", made, "faces")
    return len(found)


if __name__ == "__main__":
    import bpy
    from town_stall_kit import save
    path = os.path.abspath(sys.argv[1])
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    obs = [o for o in bpy.data.objects if o.type == 'MESH']
    done = sum(soften(o) for o in obs if "_Far" not in o.name)
    print("RESULT", done, "bales")
    if done:
        for o in bpy.data.objects:
            o.select_set(True)
        bpy.context.view_layer.objects.active = obs[0]
        save(path)
