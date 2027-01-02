"""Build the merfolk of the hidden underwater city (docs/build-handoff.md, mer systems: Marina, Nereus, Coralyn).

  python3 -I build_merfolk.py -- <mpfb_src_dir> <makehuman_data_dir> <unity/Assets/People> [Name ...]

Name "looks" rebuilds no body: it only writes the LOOKS (the same bodies with other hair, tops and tails).

A MakeHuman/MPFB2 (CC0) upper body on the game_engine rig; below the hips the legs are replaced by a scaled fish
tail with a horizontal fluke, built here procedurally and skinned to a new chain of tail bones (the leg bones are
removed, so these import as Generic, not Humanoid). Clips: Idle (upright, treading water with slow tail beats) and
Swim (body horizontal, strong tail strokes, arms swept back). Textures: tail scales and fins are drawn by
mer_textures.py (original, CC0); everything else is MakeHuman CC0.
"""
import bpy, bmesh, sys, os, json, math
import numpy as np
from mathutils import Vector, Matrix, Quaternion, noise
from PIL import Image
argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
MPFB_SRC, MHDATA, PEOPLE = argv[:3]
ONLY = set(argv[3:])
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import people_common as pc
import mer_textures as mt

# name: sex, phenotype, skin, hair (asset, colour), top (asset, colour) or None, tail colours (waist, fluke, belly), fin
CAST = {
    'Marina': dict(sex='f', age=0.45, weight=0.42, muscle=0.5, height=0.58, race=(0, 1, 0), skin='young_caucasian_female',
                   hair=('long01', [0.62, 0.36, 0.16]), top=('skalldyrssuppe_tube_top_funky_colors', [0.12, 0.42, 0.42]),
                   tail=([0.1, 0.42, 0.44], [0.05, 0.2, 0.32], [0.55, 0.72, 0.62]), fin=[0.2, 0.5, 0.55]),
    'Nereus': dict(sex='m', age=0.6, weight=0.5, muscle=0.7, height=0.6, race=(0, 0.4, 0.6), skin='middleage_african_male',
                   hair=('culturalibre_hair_01', [0.15, 0.12, 0.1]), top=None,
                   tail=([0.12, 0.26, 0.3], [0.06, 0.12, 0.22], [0.45, 0.55, 0.5]), fin=[0.16, 0.3, 0.42]),
    'Coralyn': dict(sex='f', age=0.38, weight=0.4, muscle=0.5, height=0.55, race=(0.5, 0.5, 0), skin='young_asian_female',
                    hair=('culturalibre_hair_01', [0.16, 0.12, 0.1]), top=('skalldyrssuppe_tube_top_funky_colors', [0.75, 0.36, 0.3]),
                    tail=([0.78, 0.38, 0.3], [0.55, 0.16, 0.24], [0.92, 0.74, 0.6]), fin=[0.9, 0.5, 0.45]),
    # More merpeople (B1574). Their skins and hair are ones the townsfolk already use, so they add no such textures.
    'Thalassa': dict(sex='f', age=0.42, weight=0.45, muscle=0.55, height=0.6, race=(0, 0, 1), skin='young_african_female',
                     hair=('long01', [0.14, 0.11, 0.095]), top=('skalldyrssuppe_tube_top_funky_colors', [0.62, 0.48, 0.2]),
                     tail=([0.36, 0.22, 0.5], [0.16, 0.1, 0.34], [0.66, 0.56, 0.74]), fin=[0.5, 0.34, 0.66]),
    'Delphine': dict(sex='f', age=0.72, weight=0.52, muscle=0.45, height=0.5, race=(0, 1, 0), skin='middleage_caucasian_female',
                     hair=('elvs_unkempt_french_braid', [0.66, 0.64, 0.6]), top=('skalldyrssuppe_tube_top_funky_colors', [0.34, 0.38, 0.46]),
                     tail=([0.5, 0.56, 0.6], [0.26, 0.34, 0.44], [0.82, 0.84, 0.82]), fin=[0.6, 0.68, 0.74]),
    'Ondine': dict(sex='f', age=0.36, weight=0.38, muscle=0.45, height=0.52, race=(0, 1, 0), skin='toigo_light_skin_female_ginger',
                   hair=('toigo_inverted_bob', [0.5, 0.2, 0.09]), top=('skalldyrssuppe_tube_top_funky_colors', [0.2, 0.36, 0.22]),
                   tail=([0.26, 0.46, 0.2], [0.1, 0.27, 0.16], [0.7, 0.74, 0.48]), fin=[0.4, 0.58, 0.3]),
    'Triton': dict(sex='m', age=0.5, weight=0.5, muscle=0.75, height=0.64, race=(0, 1, 0), skin='young_caucasian_male',
                   hair=('short04', [0.4, 0.27, 0.16]), top=None,
                   tail=([0.1, 0.24, 0.48], [0.05, 0.1, 0.28], [0.5, 0.6, 0.72]), fin=[0.18, 0.34, 0.6]),
    'Caspian': dict(sex='m', age=0.4, weight=0.42, muscle=0.62, height=0.56, race=(0, 0, 1), skin='young_african_male',
                    hair=('short01', [0.13, 0.11, 0.1]), top=None,
                    tail=([0.52, 0.36, 0.14], [0.3, 0.16, 0.08], [0.78, 0.66, 0.42]), fin=[0.66, 0.46, 0.2]),
}
# Second looks on the same bodies (B1574): name: (body, hair colour, tail and fin of, top of). Only the three PALETTES add
# textures; everything else is shared, so ten more people cost next to no memory.
PALETTES = {
    'Rose': dict(tail=([0.62, 0.3, 0.38], [0.36, 0.13, 0.26], [0.88, 0.7, 0.68]), fin=[0.74, 0.42, 0.5]),
    'Sky': dict(tail=([0.36, 0.56, 0.68], [0.16, 0.32, 0.5], [0.78, 0.84, 0.82]), fin=[0.5, 0.7, 0.8]),
    'Copper': dict(tail=([0.5, 0.24, 0.12], [0.26, 0.1, 0.09], [0.76, 0.56, 0.42]), fin=[0.62, 0.32, 0.18]),
}
LOOKS = {
    'Nerissa': ('Marina', [0.2, 0.12, 0.07], 'Rose', 'Coralyn'),
    'Isla': ('Marina', [0.16, 0.13, 0.11], 'Caspian', 'Ondine'),
    'Naia': ('Coralyn', [0.26, 0.13, 0.07], 'Triton', 'Delphine'),
    'Galene': ('Thalassa', [0.16, 0.09, 0.05], 'Marina', 'Marina'),
    'Lorelei': ('Delphine', [0.42, 0.17, 0.08], 'Thalassa', 'Thalassa'),
    'Melia': ('Ondine', [0.7, 0.52, 0.28], 'Sky', 'Delphine'),
    'Proteus': ('Nereus', [0.5, 0.49, 0.47], 'Ondine', None),
    'Finn': ('Nereus', [0.18, 0.1, 0.06], 'Copper', None),
    'Glaucus': ('Triton', [0.17, 0.135, 0.11], 'Nereus', None),
    'Morgan': ('Caspian', [0.3, 0.28, 0.26], 'Delphine', None),
}
TEX = os.path.join(PEOPLE, 'Art', 'Textures'); MODELS = os.path.join(PEOPLE, 'Art', 'Models')
os.makedirs(TEX, exist_ok=True); os.makedirs(MODELS, exist_ok=True)
pc.install_mpfb(MPFB_SRC, MHDATA)
LEG_BONES = ('thigh_l', 'calf_l', 'foot_l', 'ball_l', 'thigh_r', 'calf_r', 'foot_r', 'ball_r')
N_TAIL = 6
FIRST = ('Marina', 'Nereus', 'Coralyn')
done = {}


def tex_out(rel, name, size, recolor=None, gray=False, alpha=False):
    im = Image.open(os.path.join(MHDATA, rel)).convert('RGBA' if alpha else 'RGB')
    if max(im.size) > size: im = im.resize((size, size * im.size[1] // im.size[0]), Image.LANCZOS)
    a = np.asarray(im, np.float32) / 255
    if recolor is not None or gray:
        g = a[..., :3].mean(-1); m = g[g > 0.03].mean() if (g > 0.03).any() else 0.5
        sh = np.clip(g / max(m, 1e-3), 0, 1.6) if not gray else np.clip(0.8 * (g / max(m, 1e-3)) ** 0.3, 0, 1.1)
        a[..., :3] = sh[..., None] * (np.array(recolor, np.float32) if recolor is not None else 1.0)
    out = Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8), 'RGBA' if alpha else 'RGB')
    fn = name + ('_col.png' if alpha else '_col.jpg')
    out.save(os.path.join(TEX, fn), quality=88)
    return fn


def slice_extent(body, z, band=0.012):
    """Half width, front and back of the body's cross-section at height z (world)."""
    mw = body.matrix_world
    arm_g = {g.index for g in body.vertex_groups
             if any(k in g.name for k in ('arm', 'hand', 'index', 'thumb', 'middle', 'ring', 'pinky'))}
    s = []
    for v in body.data.vertices:
        p = mw @ v.co
        if abs(p.z - z) >= band: continue
        if any(g.group in arm_g and g.weight > 0.05 for g in v.groups): continue   # hands hang at hip height
        s.append(p)
    xs = [p.x for p in s]; ys = [p.y for p in s]
    return (max(xs) - min(xs)) / 2, (min(xs) + max(xs)) / 2, min(ys), max(ys)


def torso_bvh(body):
    """BVH of the body without the arms and hands (they hang at hip height and would catch the rays)."""
    from mathutils.bvhtree import BVHTree
    mw = body.matrix_world
    arm_g = {g.index for g in body.vertex_groups
             if any(k in g.name for k in ('arm', 'hand', 'index', 'thumb', 'middle', 'ring', 'pinky'))}
    bad = {v.index for v in body.data.vertices if any(g.group in arm_g and g.weight > 0.05 for g in v.groups)}
    verts = [mw @ v.co for v in body.data.vertices]
    polys = [list(p.vertices) for p in body.data.polygons if not any(i in bad for i in p.vertices)]
    return BVHTree.FromPolygons(verts, polys)


def build_tail(body, z_top, z_cut, length, F):
    """Tube from z_top (overlapping the hips) down to the fluke root; returns (object, z of its end, end centre)."""
    bvh = torso_bvh(body)
    a0, cx, y0, y1 = slice_extent(body, z_cut + 0.01)
    b0 = (y1 - y0) / 2; cy = (y0 + y1) / 2
    ring_n, rings = 28, 34
    bm = bmesh.new()
    uv = bm.loops.layers.uv.new('UVMap')
    grid = []
    build_tail.back = []                 # (z, x, y of the back line, half width) down the free tail, for the fins
    z_end = z_cut - length
    for k in range(rings + 1):
        t = k / rings
        z = z_top + (z_end - z_top) * t
        if z >= z_cut:                       # overlap: hug the hips a little outside the skin
            a, ccx, ya, yb = slice_extent(body, z)
            b = (yb - ya) / 2; cc = (ya + yb) / 2
            # the top edge tucks just under the skin so the open rim never shows; below it the scales sit on top
            off = -0.012 if k == 0 else (0.008 if k == 1 else 0.011)      # B2050: deeper under and further out, so the rim is one clean line without slits
            a += off; b += off
        else:                                # below the cut
            off = 0.006                      # taper from the hips to a slim peduncle
            s = (z_cut - z) / length       # 0 at the cut, 1 at the fluke root
            # B1984 (merfolk pass): the tail was a straight cone. It now keeps its fullness over the "thighs", draws in
            # at the "knees" and runs out in a slim stalk, as a seal's or dolphin's body does.
            ease = s * s * (3 - 2 * s)
            shape = 1 - 0.80 * (0.5 * s + 0.5 * ease)
            bulge = 1 + 0.07 * math.sin(math.pi * min(s / 0.4, 1.0)) - 0.05 * math.exp(-((s - 0.52) / 0.09) ** 2)
            a = (a0 + 0.006) * shape * bulge * (0.96 if F else 1.0)
            b = (b0 + 0.006) * (1 - 0.70 * (0.4 * s + 0.6 * ease)) * bulge
            # closes inside the root of the fluke, flat before it is narrow: closed evenly, its tip stood out of the thinning
            # sleeve as a dark, sharp V (B2050, build 3769)
            q = max(0.0, (s - 0.875) / 0.125)
            a *= 1 - 0.94 * q ** 0.85; b *= 1 - 0.97 * q ** 0.38
            ccx = cx
            cc = cy - 0.075 * math.sin(math.pi * min(s / 0.75, 1.0)) + 0.06 * max(0.0, (s - 0.55) / 0.45) ** 1.5   # a relaxed S: knees forward, the stalk trailing back
        if z < z_cut: build_tail.back.append((z, ccx, cc + b, a, cc))
        ring = []
        for i in range(ring_n):
            th = 2 * math.pi * i / ring_n
            # th = 0 at the back (+y in Blender is the back of a -Y facing character)
            zz = z
            if z >= z_cut:                   # B1984: the waistline is not a level belt: it dips in front and behind and rides up over the hips
                up = (z - z_cut) / max(z_top - z_cut, 1e-6)
                zz = z + up * 0.045 * math.sin(th) ** 2      # B2050: no dip in front: the body ends 2 cm under the tail's top, and a 1 cm dip left a dark slit there, seen from below
            p = Vector((ccx + a * math.sin(th), cc + b * math.cos(th), zz))
            if z >= z_top - 0.04:
                # over the hips (above the hip joints, where the body is one piece) the tail follows the real body shape (shrink-wrapped), not an ellipse
                d = Vector((math.sin(th), math.cos(th), 0)).normalized()
                hit, nrm, _, _ = bvh.ray_cast(Vector((ccx, cc, zz)) + d * 0.6, -d, 0.8)
                if hit is not None:
                    p = hit + d * off
                    # never inside the measured ellipse by much (keeps the wrap from following small dents)
                    e = Vector((ccx + a * math.sin(th), cc + b * math.cos(th), zz))
                    if k > 0 and (p - Vector((ccx, cc, zz))).length < (e - Vector((ccx, cc, zz))).length - 0.012:
                        p = e
            ring.append(bm.verts.new(p))
        grid.append(ring)
    # B2050: the ring at the old leg cut stood 7 mm proud of its neighbors (it was measured on the thighs, the rings under it
    # are drawn from a formula), which showed as a dimple on each hip. Rings 2 to 7 are evened out; the two that wrap the skin stay.
    for _ in range(3):
        old = [[v.co.copy() for v in ring] for ring in grid]
        for k in range(2, 8):
            for i in range(ring_n):
                q = old[k - 1][i] * 0.25 + old[k][i] * 0.5 + old[k + 1][i] * 0.25
                grid[k][i].co.x, grid[k][i].co.y = q.x, q.y
    # B2050: where the tail's top comes out of the skin (it starts 12 mm under it and is 8 mm outside one ring down), for hip_scales()
    build_tail.rim = [grid[0][i].co.lerp(grid[1][i].co, 0.6) for i in range(ring_n)]
    build_tail.ring_step = [grid[0][i].co.z - grid[1][i].co.z for i in range(ring_n)]      # less over the hips, where the waistline rides up
    build_tail.rings = rings
    for k in range(rings):
        for i in range(ring_n):
            j = (i + 1) % ring_n
            f = bm.faces.new((grid[k][i], grid[k][j], grid[k + 1][j], grid[k + 1][i]))
            for lp, (ii, kk) in zip(f.loops, ((i, k), (i + 1, k), (i + 1, k + 1), (i, k + 1))):
                lp[uv].uv = (ii / ring_n, 1 - kk / rings)
    # close the end of the tube (the fluke attaches over it)
    bm.faces.new(list(reversed(grid[-1])))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    end_c = (sum(v.co.x for v in grid[-1]) / ring_n, sum(v.co.y for v in grid[-1]) / ring_n)
    me = bpy.data.meshes.new('Tail'); bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new('Tail', me); bpy.context.scene.collection.objects.link(o)
    for p in me.polygons: p.use_smooth = True
    return o, z_end, end_c


SLEEVE = 0.10                                 # how far the fluke's scaled root runs up over the end of the tail


def build_fluke(z_root, cx, cy, span, drop, back):
    """Two-lobed fluke (spread left-right, hanging down in the rest pose). Its root is a sleeve that fits round the end of
    the tail, so scales run on into it (B2050: it was a wedge set into the tail's tip). From there it thins to a soft edge,
    each lobe a long curve back to a point, with the trailing edge rippling between the rays."""
    top = min(back, key=lambda q: abs(q[0] - (z_root + SLEEVE)))
    w, dp, sx, sy = top[3] * 1.03, max(0.02, top[2] - top[4]) * 1.05, top[1], top[4]
    across, along = 52, 16
    bm = bmesh.new(); uv = bm.loops.layers.uv.new('UVMap')
    for face in (-1, 1):                     # front and back sheet; they meet along the rim
        grid = []
        for i in range(across + 1):
            s = -1 + 2 * i / across; m = abs(s)
            start = Vector((w * math.sin(s * math.pi / 2), SLEEVE))
            lobe = 0.52 + 0.48 * math.sin(min(1.0, m / 0.7) * math.pi / 2) ** 1.6 - 0.30 * max(0.0, (m - 0.7) / 0.3) ** 1.7
            end = Vector((span * math.sin(s * math.pi / 2) ** (1 if s >= 0 else 1), -drop * lobe))
            neck = Vector((start.x * 0.80, -0.01))                       # down the tail first, then out into the lobe
            bend = Vector((start.x * 0.35 + end.x * 0.62, end.y * 0.16))
            row = []
            for k in range(along + 1):
                t = k / along
                x, z = start * (1 - t) ** 3 + neck * 3 * t * (1 - t) ** 2 + bend * 3 * t * t * (1 - t) + end * t ** 3
                thick = dp * math.cos(s * math.pi / 2) * (1 - t) ** 1.3 + 0.0012
                tuck = 0.84 + 0.16 * min(1.0, t / 0.11)          # the sleeve starts inside the tail and comes out between its scales: its open rim stood off like a cuff
                if t < 0.11: x *= tuck; thick *= tuck
                ripple = t ** 3 * (0.011 * math.sin(s * 19 + 0.6) + 0.006 * math.sin(s * 37 + 2.0))
                y = (sy - cy) * (1 - t) ** 2 + t * t * 0.06 * s * s + ripple
                if k == along or i in (0, across): thick = 0.0      # the sheets meet, each with its own shading
                phi = s * 0.41; rho = 0.15 + 0.95 * t
                row.append((bm.verts.new((cx + (sx - cx) * (1 - t) ** 2 + x, cy + y + face * thick, z_root + z)),
                            (0.5 + rho * math.sin(phi), min(0.999, 1.0 - (rho * math.cos(phi) - 0.15)))))
            grid.append(row)
        for i in range(across):
            for k in range(along):
                q = (grid[i][k], grid[i][k + 1], grid[i + 1][k + 1], grid[i + 1][k])
                q = q if face < 0 else q[::-1]
                f = bm.faces.new([c_[0] for c_ in q]); f.smooth = True
                for lp, c_ in zip(f.loops, q):
                    lp[uv].uv = c_[1]
    me = bpy.data.meshes.new('Fluke'); bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new('Fluke', me); bpy.context.scene.collection.objects.link(o)
    return o


def tail_fins(back, z_cut, length):
    """B1984: a pair of pelvic fins at the "knees", thin two-sided sheets in the fluke's own fin texture. `back` is
    build_tail.back. (A low dorsal fin down the back of the tail is gone: seen edge-on it was a pale slit, build 3766.)"""
    bm = bmesh.new(); uv = bm.loops.layers.uv.new('UVMap')
    knee = min(back, key=lambda r: abs((z_cut - r[0]) / length - 0.42))
    z, x, y, a, yc = knee
    # B2050: each pelvic fin is a fan of rays from a short root on the flank, cupped a little, with the membrane
    # dipping between the ray tips (they were flat five-cornered paddles).
    N, L = 16, 0.2
    down = sorted(back, key=lambda r: -r[0])

    def flank(pz):
        """Middle, half width and half depth of the tail at a height: the fin's inner edge follows the tail as it narrows
        (it ran straight down from the root and stood 2 to 3 cm off the tail)."""
        for p_, q_ in zip(down, down[1:]):
            if p_[0] >= pz >= q_[0]:
                t = (p_[0] - pz) / max(p_[0] - q_[0], 1e-6)
                return [p_[i] + (q_[i] - p_[i]) * t for i in (1, 3, 4)] + [p_[2] - p_[4] + (q_[2] - q_[4] - p_[2] + p_[4]) * t]
        e_ = down[0] if pz > down[0][0] else down[-1]
        return [e_[1], e_[3], e_[4], e_[2] - e_[4]]
    for side in (-1, 1):
        rings = []
        for rr in (0.0, 0.34, 0.68, 1.0):               # from the root out to the trailing edge
            ring = []
            for k in range(N + 1):
                s = k / N
                # build 3748: fans that opened level with the water read as two shells stuck to the tail. They now hang
                # down and out like a fish's pelvic fins, longest in their lower half.
                th = math.radians(-14 - 84 * s)
                reach = L * (0.5 + 0.5 * math.sin(math.pi * s ** 0.85)) * (0.88 + 0.3 * s)
                if rr == 1.0 and k % 2 == 1: reach *= 0.935         # the membrane between two rays
                d = rr * reach
                pz = z + 0.035 - 0.07 * s + d * math.sin(th)
                fx, fa, fy, fb = flank(pz)
                py = fy - 0.02 - 0.28 * d + 0.035 * math.sin(math.pi * s) * rr ** 1.5      # swept a little forward, cupped
                # out from the tail's own side at this depth (it is narrower in front of its widest line)
                px = fx + side * (fa * 0.9 * math.sqrt(max(0.15, 1 - ((py - fy) / max(fb, 0.02)) ** 2)) + d * math.cos(th))
                v = bm.verts.new((px, py, pz))
                phi = (s - 0.5) * 0.46; rho = 0.26 + 0.84 * rr      # the fin texture's rays fan out from (0.5, -0.15)
                ring.append((v, (0.5 + side * rho * math.sin(phi), min(0.99, 1.15 - rho * math.cos(phi)))))
            rings.append(ring)
        for j in range(len(rings) - 1):
            for k in range(N):
                quad = (rings[j][k], rings[j][k + 1], rings[j + 1][k + 1], rings[j + 1][k])
                f = bm.faces.new([q[0] for q in (quad if side > 0 else quad[::-1])])
                for lp in f.loops:
                    lp[uv].uv = next(q[1] for q in quad if q[0] is lp.vert)
    bmesh.ops.triangulate(bm, faces=[f for f in bm.faces if len(f.verts) > 4])
    print('RESULT fins: faces', len(bm.faces))
    me = bpy.data.meshes.new('Fins'); bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new('Fins', me); bpy.context.scene.collection.objects.link(o)
    for p in me.polygons: p.use_smooth = True
    return o


SCALE_ROWS, SCALE_ACROSS = 72, 34          # mer_textures.scales(): rows down the tail and scales around it

# One scale as the tail's texture shows it (the part the row above leaves free): fx across (-0.55..0.55), fy from its root (0) to its tip (1.45)
SCALE_EDGE = [(0.0, 0.03), (0.11, 0.2), (0.33, 0.41), (0.54, 0.58), (0.50, 0.9), (0.40, 1.16), (0.20, 1.38), (0.0, 1.45),
              (-0.20, 1.38), (-0.40, 1.16), (-0.50, 0.9), (-0.54, 0.58), (-0.33, 0.41), (-0.11, 0.2)]


def hip_scales(body, tail, seed):
    """B2050: the tail no longer ends in a belt line. Single scales carry on above its top edge onto the hips and the
    small of the back, on the same lattice as the tail's own scales, fewer and smaller the higher they sit. Each is a
    small fan lying 1 to 3 mm off the skin, drawn from one scale of the tail's texture, and moves with the skin under it."""
    import random
    from mathutils.bvhtree import BVHTree
    from mathutils.interpolate import poly_3d_calc
    rng = random.Random(seed)
    mw = body.matrix_world
    arm_g = {g.index for g in body.vertex_groups
             if any(k in g.name for k in ('arm', 'hand', 'index', 'thumb', 'middle', 'ring', 'pinky'))}
    bad = {v.index for v in body.data.vertices if any(g.group in arm_g and g.weight > 0.05 for g in v.groups)}
    verts = [mw @ v.co for v in body.data.vertices]
    polys = [list(q.vertices) for q in body.data.polygons if not any(i in bad for i in q.vertices)]
    bvh = BVHTree.FromPolygons(verts, polys)
    gname = {g.index: g.name for g in body.vertex_groups}
    rim = build_tail.rim; n = len(rim)
    ax = sum((q for q in rim), Vector()) / n
    row_h = [dz * build_tail.rings / SCALE_ROWS for dz in build_tail.ring_step]      # metres of tail per row of scales, around the waist
    edge_row = 0.6 / build_tail.rings * SCALE_ROWS                       # where the top edge cuts the texture, in rows
    bm = bmesh.new(); bm.from_mesh(tail.data)
    tail_bvh = BVHTree.FromBMesh(bm)                                     # the tail itself: scales at its edge lie on whichever is outermost

    def surf(u, rows_up):
        """Point `rows_up` texture rows above the tail's edge at u (0..1 around, 0 = the back) on the skin, or on the
        tail where that is outside the skin; its normal, and the skin polygon there (None on the tail)."""
        f = (u % 1.0) * n; i = int(f) % n; t = f - int(f); e = rim[i].lerp(rim[(i + 1) % n], t)
        d = Vector((e.x - ax.x, e.y - ax.y, 0)).normalized()
        z = e.z + rows_up * (row_h[i] * (1 - t) + row_h[(i + 1) % n] * t)
        o = Vector((ax.x, ax.y, z)) + d * 0.6
        hit, nrm, idx, dist = bvh.ray_cast(o, -d, 0.8)
        th, tn, _, td = tail_bvh.ray_cast(o, -d, 0.8)
        if th is not None and (hit is None or td < dist): hit, nrm, idx = th, tn, None
        if hit is None: return None
        if nrm.dot(d) < 0: nrm = -nrm
        return hit, nrm, idx

    uv = bm.loops.layers.uv.active; dl = bm.verts.layers.deform.verify()
    groups = {}
    def weights(idx, at):
        if idx is None: return [('pelvis', 1.0)]                         # on the tail's top, which is the pelvis's alone
        q = polys[idx]; ws = poly_3d_calc([verts[i] for i in q], at); out = {}
        for i, w in zip(q, ws):
            for g in body.data.vertices[i].groups:
                if g.weight > 0: out[gname[g.group]] = out.get(gname[g.group], 0.0) + w * g.weight
        top = sorted(out.items(), key=lambda kv: -kv[1])[:4]; tot = sum(w for _, w in top) or 1.0
        return [(k, w / tot) for k, w in top]

    made = 0
    # Row 1 is the tail's own second row: its scales lie across the edge, half on the tail and half on the skin, so no
    # hem line shows. Row 0 sits just above the edge; rows -1, -2 .. climb the skin, thinning out.
    # They climb as a few tongues, low on the belly and high over the hips, and each sits on one below it: scales scattered
    # by chance read as confetti on the skin (B2050, build 3766).
    waves = [(rng.uniform(0, 2 * math.pi), a, k) for k, a in ((3, 0.5), (5, 0.55), (8, 0.5), (13, 0.35))]
    laid = set()
    for r in (-1, 0, 1, 2, 3, 4, 5):
        row = -r; tex_row = row if r <= 0 else (2 if r % 2 == 0 else 1)
        for c in range(SCALE_ACROSS):
            u0 = (c + 0.5 - 0.5 * (row % 2)) / SCALE_ACROSS
            side = math.sin(2 * math.pi * u0) ** 2                       # 1 over the hips, 0 in front and behind
            front = math.exp(-((u0 % 1.0 - 0.5) / 0.09) ** 2)            # the belly keeps fewer
            spine = abs((u0 + 0.5) % 1.0 - 0.5) < 0.04 and r <= 3        # always covered: the skin picture has a dark line there
            back = math.exp(-(((u0 + 0.5) % 1.0 - 0.5) / 0.085) ** 2)    # a broad tongue up the small of the back: the covered strip alone stood there as three lone spikes
            climb = 1.0 + 2.1 * side + 2.7 * back - 0.7 * front + sum(a * math.sin(k * 2 * math.pi * u0 + o) for o, a, k in waves) + rng.uniform(-0.35, 0.35)
            at = round(u0 * SCALE_ACROSS * 2) % (2 * SCALE_ACROSS)
            under = [(r - 1, (at + d) % (2 * SCALE_ACROSS)) in laid for d in (-1, 1)]
            if r > 0 and not spine and (r > climb or not (all(under) or any(under) and rng.random() < 0.6)): continue
            laid.add((r, at))
            sz = (1.0 if spine or r <= 0 else min(1.0, 0.66 + 0.17 * (climb - r))) * rng.uniform(0.94, 1.0)
            tcol = round(u0 * SCALE_ACROSS - 0.5 + 0.5 * (tex_row % 2))
            pts = []
            for fx, fy in [(0.0, 0.78)] + SCALE_EDGE:
                got = surf(u0 + fx * sz / SCALE_ACROSS, edge_row - (row + 0.75 + (fy - 0.75) * sz))
                if got is None: pts = None; break
                hit, nrm, idx = got
                lift = 0.0012 + 0.0022 * fy / 1.45 + (0.0007 if not pts else 0.0)      # tips lie over the roots of the row below, as on the tail
                pts.append((hit + nrm * lift, idx, hit,
                            ((tcol + 0.5 + fx * 0.96 - 0.5 * (tex_row % 2)) / SCALE_ACROSS, 1 - (tex_row + 0.75 + (fy - 0.75) * 0.96) / SCALE_ROWS)))
            if pts is None: continue
            vs = []
            for co, idx, at, _ in pts:
                v = bm.verts.new(co)
                for gn, w in weights(idx, at):
                    if gn not in groups: groups[gn] = (tail.vertex_groups.get(gn) or tail.vertex_groups.new(name=gn)).index
                    v[dl][groups[gn]] = w
                vs.append(v)
            m = len(SCALE_EDGE)
            for k in range(m):
                a, b = 1 + k, 1 + (k + 1) % m
                f = bm.faces.new((vs[0], vs[a], vs[b])); f.smooth = True
                nf = (vs[a].co - vs[0].co).cross(vs[b].co - vs[0].co)
                if nf.dot(pts[0][0] - Vector((ax.x, ax.y, pts[0][0].z))) < 0:
                    f.normal_flip()
                for lp in f.loops: lp[uv].uv = pts[vs.index(lp.vert)][3]
            made += 1
    bm.to_mesh(tail.data); bm.free()
    return made


def side_fins(body, z, F):
    """Two small soft fins at the hips (where the tail meets the body), like a mer's pelvic fins."""
    a, cx, y0, y1 = slice_extent(body, z)
    obs = []
    for side in (-1, 1):
        bm = bmesh.new(); uv = bm.loops.layers.uv.new('UVMap')
        L, H = 0.2, 0.13
        outline = [(0, 0), (L * 0.55, -H * 0.2), (L, -H * 0.9), (L * 0.6, -H), (L * 0.15, -H * 0.55)]
        vs = [bm.verts.new((cx + side * (a + 0.004 + x * 0.35), (y0 + y1) / 2 + x * 0.25, z + zz)) for x, zz in outline]
        f = bm.faces.new(vs if side > 0 else list(reversed(vs)))
        bmesh.ops.triangulate(bm, faces=[f])
        for face in bm.faces:
            for lp in face.loops:
                lp[uv].uv = (0.3 + 0.4 * (lp.vert.co.y - y0) / max(y1 - y0, 1e-3), 1 + (lp.vert.co.z - z) / H)
        me = bpy.data.meshes.new('HipFin'); bm.to_mesh(me); bm.free()
        o = bpy.data.objects.new('HipFin', me); bpy.context.scene.collection.objects.link(o)
        obs.append(o)
    return obs


def rig_tail(arm, body, z_cut, z_end, fluke_drop, cx, cy):
    """Swap the leg bones for a tail chain; legs' skin weights go to the pelvis."""
    bpy.context.view_layer.objects.active = arm
    for o in bpy.context.selected_objects: o.select_set(False)
    arm.select_set(True)
    # body: fold leg weights into the pelvis (the remaining hip skin follows the pelvis)
    pel = body.vertex_groups.get('pelvis') or body.vertex_groups.new(name='pelvis')
    for v in body.data.vertices:
        w = 0.0
        for g in v.groups:
            if body.vertex_groups[g.group].name in LEG_BONES: w += g.weight; g.weight = 0.0
        if w > 0: pel.add([v.index], w, 'ADD')
    for n in LEG_BONES:
        g = body.vertex_groups.get(n)
        if g: body.vertex_groups.remove(g)
    bpy.ops.object.mode_set(mode='EDIT')
    eb = arm.data.edit_bones
    for n in LEG_BONES:
        if n in eb: eb.remove(eb[n])
    inv = arm.matrix_world.inverted()
    levels = [z_cut + 0.06] + [z_cut - (z_cut - z_end) * (k / (N_TAIL - 1)) for k in range(1, N_TAIL)] + [z_end - fluke_drop]
    parent = eb['pelvis']
    names = []
    for k in range(N_TAIL):
        b = eb.new(f'tail_{k + 1:02d}')
        b.head = inv @ Vector((cx, cy, levels[k])); b.tail = inv @ Vector((cx, cy, levels[k + 1]))
        b.roll = 0.0
        b.parent = parent; b.use_connect = k > 0
        parent = b; names.append(b.name)
    bpy.ops.object.mode_set(mode='OBJECT')
    return names, levels


def soft_elbows(arm, body):
    """B2050: the whole bend of the elbow fell within 2 cm of skin, so a floating forearm stuck out of the upper arm as
    out of a sleeve. The bend now runs over 11 cm, halfway at the joint."""
    mw = body.matrix_world
    for s_ in ('l', 'r'):
        up, lo = body.vertex_groups[f'upperarm_{s_}'], body.vertex_groups[f'lowerarm_{s_}']
        a, e, h = (pc.bone_head_world(arm, n) for n in (f'upperarm_{s_}', f'lowerarm_{s_}', f'hand_{s_}'))
        ax = ((h - e).normalized() + (e - a).normalized()).normalized()
        for v in body.data.vertices:
            d = mw @ v.co - e
            t = d.dot(ax)
            if abs(t) > 0.085 or (d - ax * t).length > 0.09: continue
            w = {g.group: g.weight for g in v.groups}
            both = w.get(up.index, 0.0) + w.get(lo.index, 0.0)
            if both < 0.5: continue
            k = min(1.0, max(0.0, (t + 0.055) / 0.11)); k = k * k * (3 - 2 * k)
            up.add([v.index], both * (1 - k), 'REPLACE'); lo.add([v.index], both * k, 'REPLACE')


def weight_by_height(o, names, levels, z_top, z_cut):
    """Linear blend between tail bones by height; the overlap above the cut stays on the pelvis."""
    for n in ['pelvis'] + names:
        if o.vertex_groups.get(n) is None: o.vertex_groups.new(name=n)
    mw = o.matrix_world
    heads = levels[:-1]
    for v in o.data.vertices:
        z = (mw @ v.co).z
        if z >= z_cut + 0.06:
            o.vertex_groups['pelvis'].add([v.index], 1.0, 'REPLACE'); continue
        if z >= heads[0]:
            o.vertex_groups['pelvis'].add([v.index], 1.0, 'REPLACE'); continue
        for k in range(len(heads)):
            hi = heads[k]; lo = heads[k + 1] if k + 1 < len(heads) else levels[-1]
            if z <= hi and z >= lo or k == len(heads) - 1:
                t = 0.0 if hi == lo else min(max((hi - z) / (hi - lo), 0), 1)
                if k + 1 < len(heads):
                    o.vertex_groups[names[k]].add([v.index], 1 - t, 'REPLACE')
                    o.vertex_groups[names[k + 1]].add([v.index], t, 'REPLACE')
                else:
                    o.vertex_groups[names[k]].add([v.index], 1.0, 'REPLACE')
                break
    # smooth the hip join: the top tail rings blend pelvis -> tail_01
    for v in o.data.vertices:
        z = (mw @ v.co).z
        if heads[1] < z < z_cut + 0.06:
            t = (z_cut + 0.06 - z) / (z_cut + 0.06 - heads[1])
            o.vertex_groups['pelvis'].add([v.index], 1 - t, 'REPLACE')
            o.vertex_groups[names[0]].add([v.index], t, 'REPLACE')
    mod = o.modifiers.new('Armature', 'ARMATURE'); mod.object = bpy.data.objects[ARM_NAME]
    o.parent = bpy.data.objects[ARM_NAME]
    o.matrix_parent_inverse = bpy.data.objects[ARM_NAME].matrix_world.inverted()


# ------------------------------------------------------------------ animation
def rot_arm(arm, name, axis, deg):
    """Local pose rotation equal to a rotation about an armature-space axis, in the bone's rest frame."""
    b = arm.data.bones[name]
    R = b.matrix_local.to_3x3()
    q = Matrix.Rotation(math.radians(deg), 3, axis)
    return (R.inverted() @ q @ R).to_quaternion()


def pose(arm, rots):
    for pb in arm.pose.bones:
        pb.rotation_mode = 'QUATERNION'; pb.rotation_quaternion = Quaternion()
    for name, turns in rots.items():         # one (axis, degrees), or a list of them, the first applied last
        if name in arm.pose.bones:
            pb = arm.pose.bones[name]
            for axis, deg in (turns if isinstance(turns, list) else [turns]):
                pb.rotation_quaternion = pb.rotation_quaternion @ rot_arm(arm, name, axis, deg)


def key_all(arm, frame):
    for pb in arm.pose.bones:
        pb.keyframe_insert('rotation_quaternion', frame=frame)


X, Y, Z = Vector((1, 0, 0)), Vector((0, 1, 0)), Vector((0, 0, 1))


FINGER_CURL = (('index', 10), ('middle', 15), ('ring', 20), ('pinky', 24), ('thumb', 6))


THUMB_IN = 24


def finger_axes(arm):
    """Per side, the armature-space axis that curls straight fingers toward the palm (thumb side = palm side)."""
    B, axes = arm.data.bones, {}
    for side in 'lr':
        along = (B[f'middle_01_{side}'].head_local - B[f'hand_{side}'].head_local).normalized()
        across = (B[f'index_01_{side}'].head_local - B[f'pinky_01_{side}'].head_local).normalized()
        palm = along.cross(across).normalized()
        mid = (B[f'index_01_{side}'].head_local + B[f'hand_{side}'].head_local) / 2
        if palm.dot(B[f'thumb_03_{side}'].tail_local - mid) < 0: palm = -palm
        thumb = (B[f'thumb_03_{side}'].tail_local - B[f'thumb_01_{side}'].head_local).normalized()
        axes[side] = along.cross(palm).normalized()
        axes[side + 'thumb'] = thumb.cross(along).normalized()      # swings the thumb in beside the hand
    return axes


def relaxed_hands(axes, amount, sway, ph, open_=''):
    """Loosely curled fingers, more toward the little finger, that open and close a little with the water.
    The hand `open_` is the one that sculls: its fingers lie straighter."""
    r = {}
    for side in 'lr':
        axis = axes[side]
        for i, (f, deg) in enumerate(FINGER_CURL):
            d = deg * amount * (0.55 if side == open_ else 1) + sway * math.sin(ph - 0.5 * i + (0.8 if side == 'r' else 0))
            for joint, k in (('01', 1.0), ('02', 1.2), ('03', 0.7)):
                r[f'{f}_{joint}_{side}'] = (axis, d * k)
        # B2050: the rest hand holds its thumb out at 50 degrees, which reads as a claw on a hand that only floats
        r[f'thumb_01_{side}'] = [(axes[side + 'thumb'], THUMB_IN), (axis, 4 * amount)]
    return r


# How each body rests (degrees): the lean of the back, the turn of the chest, then for the left and right arm how near the upper arm
# hangs to the ribs, how far the elbow goes forward, the bend of the elbow, and how far the forearm turns in across the body.
# Eight people who float alike, arm for arm, look like one doll in eight colors, and two arms at one height look like a doll's.
REST = {'Marina': (4, 7, (8, 10, 18, 8), (25, -6, 4, 14)), 'Nereus': (-4, -6, (25, -4, 2, 14), (10, 12, 14, 10)),
        'Coralyn': (-5, -8, (22, 2, 12, 30), (6, 6, 26, 14)), 'Caspian': (5, 8, (16, 14, 20, 36), (26, -8, 2, 12)),
        'Delphine': (4, 9, (14, 10, 22, 30), (18, 4, 18, 30)), 'Ondine': (-4, -5, (2, 2, 8, 4), (26, -4, 8, 16)),
        'Thalassa': (5, 6, (20, 8, 26, 42), (6, 2, 12, 6)), 'Triton': (-5, -9, (24, -8, 4, 10), (18, 14, 28, 34))}


# How the tail rests, bone by bone down from the hips (degrees): out to one side and back again, knees forward and the stalk behind, and a slow turn
REST_SIDE = (11, 8, -4, -14, -16, -10)
REST_BACK = (-7, -2, 6, 9, 7, 5)
REST_TURN = (4, 4, 3, 3, 2, 0)


def make_mer_actions(arm, tail, F, rest=REST['Marina']):
    axes = finger_axes(arm)
    sweep = 19 if F else 26                  # how far the swimming arms close: the hands pass 2 to 5 cm outside the hips
    arm.animation_data_create()
    acts = []
    # Idle: upright, slow tail beats (2 s), arms floating out a little, hands sculling
    act = bpy.data.actions.new('Idle'); act.use_fake_user = True; arm.animation_data.action = act
    for fr in range(1, 62, 4):
        ph = 2 * math.pi * (fr - 1) / 60
        # B2050: both arms hung straight and moved as one, like a doll's. The elbows now bend so the forearms float forward,
        # and the right arm sculls a beat behind the left; the head turns a little as the body sways.
        pr = ph + 1.4
        # each body rests its own way (`rest`): one arm sculls out to the side or in front, the other hangs by the hip. The chest turns
        # a little over the hips, the shoulder of the working arm rides higher, and that arm moves more than the one at rest
        lean, turn, (nl, ol, bl, il), (nr, or_, br, ir) = rest
        hip = 1 if lean > 0 else -1
        wl, wr = (1.5, 0.6) if nl < nr else (0.6, 1.5)
        r = {'clavicle_l': (Y, -3.5 * (wl - 0.6) - 1.5 * wl * math.sin(ph - 0.3)), 'clavicle_r': (Y, 3.5 * (wr - 0.6) + 1.5 * wr * math.sin(pr - 0.3)),
             'upperarm_l': [(Y, nl + 4 * wl * math.sin(ph)), (X, -ol - 3 * wl * math.sin(ph + 0.8))],
             'upperarm_r': [(Y, -nr - 4 * wr * math.sin(pr)), (X, -or_ - 3 * wr * math.sin(pr + 0.8))],
             'lowerarm_l': [(X, -bl + 7 * wl * math.sin(ph - 0.8)), (Z, -il - 6 * wl * math.sin(ph - 0.5))],
             'lowerarm_r': [(X, -br + 7 * wr * math.sin(pr - 0.8)), (Z, ir + 6 * wr * math.sin(pr - 0.5))],
             'hand_l': [(Y, 9 * wl * math.sin(ph - 1.6)), (X, 12 - 6 * wl + 6 * wl * math.sin(ph - 1.8))],
             'hand_r': [(Y, -9 * wr * math.sin(pr - 1.6)), (X, 12 - 6 * wr + 6 * wr * math.sin(pr - 1.8))],
             'spine_01': [(Y, lean), (Z, 0.4 * turn)], 'spine_03': (Z, 0.6 * turn + 1.5 * math.sin(ph - 0.5)), 'neck_01': [(Y, -0.7 * lean), (Z, -0.5 * turn)],
             'spine_02': (X, -1.5 * math.sin(ph)), 'head': [(X, 2 * math.sin(ph + 0.5)), (Z, -0.4 * turn + 4 * math.sin(ph - 0.9))],
             'pelvis': (X, 3 * math.sin(ph - 0.6)), **relaxed_hands(axes, 1.5, 3, ph, 'l' if wl > wr else 'r')}
        for k, n in enumerate(tail):
            # B2050: from the front the tail hung as straight as a plumb line, and every body was its own mirror picture. It now
            # lies in a long, lazy S to one side, trails back below the knees, turns a little, and the beat runs down it slantwise
            r[n] = [(X, REST_BACK[k] + (5 + 2 * k) * math.sin(ph - 0.7 * (k + 1))),
                    (Y, hip * (REST_SIDE[k] + (1.5 + 0.8 * k) * math.sin(ph - 0.7 * (k + 1) - 1.0))), (Z, hip * REST_TURN[k])]
        pose(arm, r); key_all(arm, fr)
    acts.append(act)
    # Swim: body pitched horizontal (head forward, -Y), strong strokes (1.2 s), arms swept back along the body
    act = bpy.data.actions.new('Swim'); act.use_fake_user = True; arm.animation_data.action = act
    for fr in range(1, 38, 3):
        ph = 2 * math.pi * (fr - 1) / 36
        # +X tips the head toward -Y (forward) and the front of the body down: prone, as a swimmer
        r = {'pelvis': (X, 82 + 4 * math.sin(ph - 0.4)),
             'spine_02': (X, -4 * math.sin(ph)), 'spine_03': (X, -6 - 2 * math.sin(ph)),
             'neck_01': (X, -24), 'head': (X, -30),
             # arms swept back along the sides, close to the hips, hands steering a little
             'upperarm_l': [(X, 21), (Y, sweep + 2 * math.sin(ph))], 'upperarm_r': [(X, 21), (Y, -sweep - 2 * math.sin(ph))],
             'lowerarm_l': (X, 17 + 3 * math.sin(ph + 1)), 'lowerarm_r': (X, 17 + 3 * math.sin(ph + 1)),
             'hand_l': (Y, 6 * math.sin(ph + 1.5)), 'hand_r': (Y, -6 * math.sin(ph + 1.5)), **relaxed_hands(axes, 0.6, 2, ph)}
        for k, n in enumerate(tail):
            r[n] = (X, (10 + 6 * k) * math.sin(ph - 0.75 * (k + 1)))
        pose(arm, r); key_all(arm, fr)
    acts.append(act)
    return acts


def drape(top, passes=260, hem=0.03):
    """B2050: a top is thick, lined cloth that hangs over the chest, not a coat of paint: every small form of the body
    under it is smoothed away. The skin under it is cut out first (clear_under keeps 3 cm inside each hem), so the cloth
    keeps its place within hem of an edge and the smoothing comes in over the next 2.5 cm."""
    from mathutils.kdtree import KDTree
    mw = top.matrix_world
    bm = bmesh.new(); bm.from_mesh(top.data); bm.verts.ensure_lookup_table()
    n = len(bm.verts); at = [mw @ v.co for v in bm.verts]
    cx, cy = sum(q.x for q in at) / n, sum(q.y for q in at) / n
    sector = [int((math.atan2(q.y - cy, q.x - cx) + math.pi) / (2 * math.pi) * 48) % 48 for q in at]
    ends = {}                                       # the hems rise and dip round the body: their height by direction
    for q, k in zip(at, sector):
        a = ends.get(k, (9.0, -9.0)); ends[k] = (min(a[0], q.z), max(a[1], q.z))
    edge = [q for q, k in zip(at, sector) if q.z > ends[k][1] - 0.008 or q.z < ends[k][0] + 0.008]
    kd = KDTree(len(edge))
    for k, q in enumerate(edge): kd.insert(q, k)
    kd.balance()
    was = [v.co.copy() for v in bm.verts]; w = []
    for q in at:
        t = min(1.0, max(0.0, (kd.find(q)[2] - hem) / 0.025)); w.append(t * t * (3 - 2 * t))
    for _ in range(passes):
        bmesh.ops.smooth_vert(bm, verts=bm.verts, factor=0.5, use_axis_x=True, use_axis_y=True, use_axis_z=True)
        for v, o, t in zip(bm.verts, was, w):
            if t < 1.0: v.co = o.lerp(v.co, t)
    bm.to_mesh(top.data); bm.free()
    print('RESULT drape', sum(t > 0 for t in w), 'of', n, 'points smoothed, farthest', round(max((v.co - o).length for v, o in zip(top.data.vertices, was)), 3))


def smooth_back(body, z_top):
    """B2050: the small of the back above the scales is smooth skin, as on a fish's back; the body's own crease there
    showed between the single scales. Only front to back, so the edge of the cut stays level."""
    mw = body.matrix_world
    bm = bmesh.new(); bm.from_mesh(body.data); bm.verts.ensure_lookup_table()
    mid = [mw @ v.co for v in bm.verts]
    ring = [q for q in mid if abs(q.z - z_top) < 0.03 and abs(q.x) < 0.25]
    cy = (min(q.y for q in ring) + max(q.y for q in ring)) / 2
    pick = []
    for v, q in zip(bm.verts, mid):
        if q.y < cy + 0.02 or q.z > z_top + 0.11: continue
        t = min(1.0, max(0.0, (0.085 - abs(q.x)) / 0.04)) * min(1.0, max(0.0, (z_top + 0.11 - q.z) / 0.05))
        if t > 0: pick.append((v, v.co.copy(), t))
    for _ in range(140):
        bmesh.ops.smooth_vert(bm, verts=[q[0] for q in pick], factor=0.5, use_axis_x=False, use_axis_y=True, use_axis_z=False)
        for v, o, t in pick:
            if t < 1.0: v.co = o.lerp(v.co, t)
    bm.to_mesh(body.data); bm.free()
    print('RESULT back', len(pick), 'points smoothed')


def float_hair(hair, body, arm, braid=False):
    """Long hair drifts in the sea (B2050, build 3765: it hung dead straight and ended in one cut line, as in a dry room).
    From the jaw down, each lock swings away from the back and shoulders in its own slow wave, and the ends finish at
    different heights. Short cuts are left as they are."""
    mw, iw = hair.matrix_world, hair.matrix_world.inverted()
    head = pc.bone_head_world(arm, 'head')
    jaw, low = head.z + 0.03, min((mw @ v.co).z for v in hair.data.vertices)
    reach = jaw - low
    if reach < 0.12: return 0
    from mathutils.bvhtree import BVHTree
    skin = BVHTree.FromPolygons([body.matrix_world @ v.co for v in body.data.vertices], [list(q.vertices) for q in body.data.polygons])
    loose = 0.0 if braid else min(1.0, reach / 0.65) ** 1.6                                          # shoulder-length hair parts less at its ends
    blunt = 0.0 if braid or loose > 0.8 else 1.0                                                     # but it must not end in one cut line across the chest (build 3769)
    # Corners at one place move as one, and every corner moves with its neighbors: moved one by one, the coarse locks
    # creased into flat splinters beside the jaw and on the shoulders (build 3766).
    spots, of = {}, []
    for v in hair.data.vertices:
        c = mw @ v.co
        of.append(spots.setdefault((round(c.x, 4), round(c.y, 4), round(c.z, 4)), len(spots)))
    at = [Vector(k) for k in spots]
    near = [set() for _ in at]
    for e in hair.data.edges:
        a, b = of[e.vertices[0]], of[e.vertices[1]]
        if a != b: near[a].add(b); near[b].add(a)

    def even(field, rounds, keep=0.35):
        for _ in range(rounds):
            field = [f * keep + sum((field[k] for k in nb), Vector()) * ((1 - keep) / len(nb)) if nb else f for f, nb in zip(field, near)]
        return field

    shift = []
    for c in at:
        if c.z >= jaw:
            shift.append(Vector()); continue
        t = (jaw - c.z) / reach
        d = Vector((c.x - head.x, c.y - head.y, 0))
        out = d.normalized() if d.length > 1e-4 else Vector((0, 1, 0))
        a = math.pi / 2 if braid else math.atan2(out.y, out.x)                         # a braid swings in one piece
        ring = Vector((math.cos(a) * 1.9, math.sin(a) * 1.9, 3.0))                     # the lock this hair belongs to
        fine = Vector((math.cos(a) * 5.0, math.sin(a) * 5.0, 7.0))
        side = Vector((-out.y, out.x, 0))
        away = (0.10 + 0.13 * noise.noise(ring)) * reach ** 0.6 * t ** 1.4
        swing = 0.12 * reach ** 0.6 * t * math.sin(c.z * 13.0 + 6.0 * noise.noise(ring * 2.2)) + 0.04 * loose * t * t * noise.noise(fine)
        wave = 0.03 * t * math.sin(c.z * 19.0 + 6.0 * noise.noise(ring * 3.1 + Vector((0, 0, 5))))
        rise = reach * t ** 2.2 * (0.06 + 0.04 * loose + 0.34 * loose * max(0.0, 0.25 + noise.noise(fine)))
        if blunt:                                                                      # locks of their own length, each drawn in to a point
            n_ = noise.noise(Vector((math.cos(a) * 3.1, math.sin(a) * 3.1, 2.5)))
            rise += reach * blunt * t ** 2.6 * 0.42 * max(0.0, 0.30 + n_ * 1.3)
            swing += 0.11 * reach * blunt * t ** 2 * math.sin(a * 9.0 + 2.0 * n_)
        shift.append(out * (away + wave) + side * swing + Vector((0, 0, rise)))
    shift = even(shift, 2, 0.5)
    for last in (False, False, False, True):                                           # never into the skin: the whole lock is lifted clear of it
        push = []
        for c, s_ in zip(at, shift):
            q = c + s_
            hit, n, _, dist = skin.find_nearest(q, 0.12) if c.z < jaw else (None,) * 4
            short = (0.012 - (q - hit).dot(n)) * min(1.0, (jaw - c.z) / 0.06) if hit is not None else 0.0
            push.append(n * short if short > 0 else Vector())
        if not last:
            push = [a + b * 0.5 for a, b in zip(push, even(push, 4))]
        shift = [a + b for a, b in zip(shift, push)]
    for v, k in zip(hair.data.vertices, of):
        if at[k].z < jaw: v.co = iw @ (at[k] + shift[k])
    hair.data.update()
    return sum(c.z < jaw for c in at)


def hair_light(hair, arm, hull=0.42):
    """Lights the hair as one rounded mass (B2050, build 3766). The locks are crossing sheets, and lit each by its own side
    they alternated bright and black like splinters. Every corner now leans toward the direction out from the head (above
    the jaw) or from the middle of the fall (below it), and never points inward."""
    mw, me = hair.matrix_world, hair.data
    turn = mw.to_3x3()
    back = turn.transposed()                                                           # takes a world direction to the mesh's own normals
    head = pc.bone_head_world(arm, 'head')
    mid = Vector((head.x, head.y, head.z + 0.09))
    pts = [mw @ v.co for v in me.vertices]
    low = [p for p in pts if p.z < head.z]
    fall = sum(low, Vector()) / len(low) if low else mid
    sums = [Vector() for _ in pts]
    for f in me.polygons:
        n = (turn.inverted().transposed() @ f.normal).normalized() * f.area
        for k in f.vertices: sums[k] += n
    normals = []
    for p, n in zip(pts, sums):
        drop = min(1.0, max(0.0, (head.z + 0.04 - p.z) / 0.15))
        core = mid.lerp(Vector((fall.x * 0.5 + head.x * 0.5, head.y, p.z)), drop)
        out = (p - core).normalized()
        n = n.normalized() if n.length > 1e-12 else out
        if n.dot(out) < 0: n = -n
        a = math.atan2(p.y - core.y, p.x - core.x)
        lock = math.sin(a * 13 + 3.0 * noise.noise(Vector((math.cos(a) * 2, math.sin(a) * 2, p.z * 4))))      # rounded locks side by side
        across = Vector((-math.sin(a), math.cos(a), 0)) * 0.4 * lock
        normals.append((back @ (n * (1 - hull) + out * hull + across)).normalized())
    me.normals_split_custom_set_from_vertices(normals)
    return len(normals)


def clear_under(body, top, rim=0.04, gap=0.008, above=None):      # B2050: 4 cm of skin stays under the hem (1.8 cm showed the hollow from below)
    """Take away the skin a top covers, and tuck what is left near its rim `gap` metres below it. The tube top has no
    delete list of its own, and both meshes are thinned separately, so the skin came through it in patches (B1574)."""
    from mathutils.bvhtree import BVHTree
    from mathutils.kdtree import KDTree
    tb = bmesh.new(); tb.from_mesh(top.data); tb.transform(body.matrix_world.inverted() @ top.matrix_world)
    tree = BVHTree.FromBMesh(tb); tb.free()
    k = body.matrix_world.to_scale().x                    # metres per unit of the body's own space
    arms = {g.index for g in body.vertex_groups if any(w in g.name for w in ('upperarm', 'lowerarm', 'hand'))}
    bm = bmesh.new(); bm.from_mesh(body.data); bm.normal_update(); dl = bm.verts.layers.deform.active
    under, bare = {}, []
    for v in bm.verts:
        arm = sum(w for g, w in v[dl].items() if g in arms) > 0.5       # the inside of an arm faces the top, but is not under it
        if above is not None and (body.matrix_world @ v.co).z < above: arm = True      # the scalp only: hair hanging down the back leaves the back alone
        hit = None if arm else tree.ray_cast(v.co - v.normal * 0.03 / k, v.normal, 0.07 / k)[0]
        if hit is None: bare.append(v.co.copy())
        else: under[v] = hit
    kd = KDTree(len(bare))
    for i, p in enumerate(bare): kd.insert(p, i)
    kd.balance()
    deep = {v for v in under if kd.find(v.co)[2] * k > rim}
    gone = [f for f in bm.faces if all(v in deep for v in f.verts)]
    for v, p in under.items():
        depth = (p - v.co).dot(v.normal) * k               # how far under the top the skin lies now
        if depth < gap: v.co -= v.normal * (gap - depth) / k
    print(f'RESULT under the top: {len(gone)} faces of skin removed, {len(under)} points covered, {len(under) - len(deep)} by the rim')
    bmesh.ops.delete(bm, geom=gone, context='FACES')
    bm.to_mesh(body.data); bm.free()


ARM_NAME = None
for name, c in CAST.items():
    if ONLY and name not in ONLY: continue
    bpy.ops.wm.read_factory_settings(use_empty=True)
    pc.enable_mpfb()
    from bl_ext.user_default.mpfb.services.humanservice import HumanService
    from bl_ext.user_default.mpfb.services.targetservice import TargetService
    F = c['sex'] == 'f'
    hi = HumanService._create_default_human_info_dict()
    ph = TargetService.get_default_macro_info_dict()
    ph.update(gender=0.0 if F else 1.0, age=c['age'], muscle=c['muscle'], weight=c['weight'], proportions=0.9,
              height=c['height'], race=dict(zip(('asian', 'caucasian', 'african'), c['race'])))
    hi.update(phenotype=ph, rig='game_engine', skin_mhmat=pc.asset_rel(MHDATA, c['skin'], 'mhmat'), skin_material_type='ENHANCED',
              eyes='eyes/high-poly/high-poly.mhclo', eyes_material_type='MAKESKIN',
              eyebrows='eyebrows/eyebrow001/eyebrow001.mhclo' if not F else 'eyebrows/eyebrow010/eyebrow010.mhclo',
              eyelashes='eyelashes/eyelashes01/eyelashes01.mhclo', alternative_materials={}, name=name, clothes=[])
    s = HumanService.get_default_deserialization_settings()
    s.update(override_skin_model='ENHANCED', override_rig='game_engine', subdiv_levels=0, material_instances='NEVER')
    body = HumanService.deserialize_from_dict(hi, s); arm = body.parent; arm.name = f'Mer_{name}'; ARM_NAME = arm.name
    items = [c['hair']] + ([c['top']] if c['top'] else [])
    objs = {}
    for asset, _ in items:
        objs[asset] = HumanService.add_mhclo_asset(os.path.join(MHDATA, pc.asset_rel(MHDATA, asset)), body,
                                                   asset_type='Clothes', subdiv_levels=0, material_type='MAKESKIN')
    pc.bake_shape_keys()
    # MerFace.cs blinks and smiles with these two; the player's other face shapes are left out to keep the file small
    race = max(zip(c['race'], ('asian', 'caucasian', 'african')))[1]
    face_world, face = pc.face_unit_deltas(body, os.path.join(MPFB_SRC, 'data', 'targets', 'expression', 'units', race))
    face = {k: face[k] for k in ('Face_Smile', 'Face_EyesClosed')}
    pc.drop_helpers(body)
    hide = set()
    for asset, o in objs.items():
        g = pc.delete_group(body, o)
        if g: hide |= pc.covered(body, o, pc.group_verts(body, g))
    # legs off: cut just below the hip joints; the tail tube covers the hips from a little above the cut
    z_hip = pc.bone_head_world(arm, 'thigh_l').z
    z_cut = z_hip - 0.07
    z_top = z_hip + 0.05
    length = max(0.75, min(1.05, z_cut - 0.12))   # tube to about shin height; the fluke hangs below it
    tail, z_end, (tcx, tcy) = build_tail(body, z_top, z_cut, length, F)
    fins = tail_fins(build_tail.back, z_cut, length)
    mw = body.matrix_world
    pc.delete_verts(body, hide)
    # legs off with one clean horizontal cut, just inside the tail's top edge (hands and arms are left alone)
    arm_g = {g.index for g in body.vertex_groups
             if any(k in g.name for k in ('arm', 'hand', 'index', 'thumb', 'middle', 'ring', 'pinky'))}
    bm = bmesh.new(); bm.from_mesh(body.data); dl = bm.verts.layers.deform.active
    keep = {v for v in bm.verts if dl is not None and any(gi in arm_g and w > 0.05 for gi, w in v[dl].items())}
    geom = [f for f in bm.faces if not any(v in keep for v in f.verts)]
    geom = list({e for f in geom for e in f.edges}) + list({v for f in geom for v in f.verts}) + geom
    iw = mw.inverted()
    bmesh.ops.bisect_plane(bm, geom=geom, plane_co=iw @ Vector((0, 0, z_top - 0.02)),
                           plane_no=(iw.to_3x3() @ Vector((0, 0, -1))).normalized(), clear_outer=True)
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
    bm.to_mesh(body.data); bm.free()
    span = 0.34 if F else 0.40; drop = 0.33 if F else 0.37
    fluke = build_fluke(z_end + 0.03, tcx, tcy - 0.005, span, drop, build_tail.back)
    tail_names, levels = rig_tail(arm, body, z_cut, z_end, drop, tcx, tcy)
    soft_elbows(arm, body)
    weight_by_height(tail, tail_names, levels, z_top, z_cut)
    weight_by_height(fluke, tail_names, levels, z_top, z_cut)
    weight_by_height(fins, tail_names, levels, z_top, z_cut)
    fins.name = f'{name}_Fins'
    # the fluke follows the last bone only, but its sleeve bends with the end of the tail it fits round
    for v in fluke.data.vertices:
        if v.co.z > z_end + 0.01: continue
        for n in ['pelvis'] + tail_names[:-1]: fluke.vertex_groups[n].remove([v.index])
        fluke.vertex_groups[tail_names[-1]].add([v.index], 1.0, 'REPLACE')
    tail.name = f'{name}_Tail'; fluke.name = f'{name}_Fluke'

    eyes = brows = lashes = None
    for o in bpy.data.objects:
        if o.type != 'MESH' or o in (body, tail, fluke, fins) or o in objs.values(): continue
        n = o.name.lower()
        if 'eyebrow' in n: o.name = f'{name}_Eyebrows'; brows = o
        elif 'eyelash' in n: o.name = f'{name}_Eyelashes'; lashes = o
        elif 'high-poly' in n: o.name = f'{name}_Eyes'; eyes = o
    cornea = pc.split_eyes(eyes); cornea.name = f'{name}_Cornea'
    body.name = f'{name}_Body'
    mats = {}
    def setm(o, mname, spec):
        m = bpy.data.materials.get(mname) or bpy.data.materials.new(mname)
        o.data.materials.clear(); o.data.materials.append(m); mats[mname] = spec
    sk = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, c['skin'], 'mhmat'))
    # B2050: skin is matte under water (the wet shine on skin is the meeting of water and air, and there is none
    # down here), and it takes the same pore and crease relief as the townsfolk's skin (skin_relief.py).
    skin_col = tex_out(sk['diffuseTexture'], f'Cast_Skin_{c["skin"]}', 1024)
    skin_nor = os.path.splitext(skin_col)[0].replace('_col', '') + '_nor.png'
    if not os.path.exists(os.path.join(TEX, skin_nor)):
        import skin_relief
        skin_relief.relief(os.path.join(TEX, skin_col), 8600 + len(name))[0].save(os.path.join(TEX, skin_nor))
    skin_spec = {'base': skin_col, 'normal': skin_nor, 'smoothness': 0.26}
    # B2050: the dark skins came out orange on bare-chested merfolk; a cool tint takes the red out and deepens them
    # (people_unity.json holds the same color for Nereus, Caspian and Thalassa)
    if 'african' in c['skin']: skin_spec['color'] = [0.76, 0.80, 0.86, 1]      # cooler than 0.70, 0.76, 0.88, which read as an orange tan in daylight, and light enough to see in the sea
    setm(body, f'M_{name}_Skin', skin_spec)
    ey = pc.mhmat_textures(MHDATA, 'eyes/materials/brown.mhmat')
    setm(eyes, 'M_NPC_Eyes', {'base': tex_out(ey['diffuseTexture'], 'NPC_Eyes', 512), 'smoothness': 0.85})
    setm(cornea, 'M_NPC_Cornea', {'base': None, 'color': [1, 1, 1, 0.06], 'transparent': True, 'smoothness': 0.96})
    for o, part in ((brows, 'Eyebrows'), (lashes, 'Eyelashes')):
        src = 'eyebrow010' if (part == 'Eyebrows' and F) else 'eyebrow001' if part == 'Eyebrows' else 'eyelashes01'
        t = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, src, 'mhmat'))
        tag = f'NPC_{part}{"F" if F and part == "Eyebrows" else ""}'
        setm(o, 'M_' + tag, {'base': tex_out(t['diffuseTexture'], tag, 512, alpha=True), 'alphaClip': 0.3, 'doubleSided': True, 'smoothness': 0.2})
    for i, (asset, col) in enumerate(items):
        o = objs[asset]; t = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, asset, 'mhmat'))
        if i == 0:
            fn = tex_out(t['diffuseTexture'], f'Cast_Hair_{asset}', 1024, gray=True, alpha=True)
            setm(o, f'M_{name}_Hair', {'base': fn, 'alphaClip': 0.4, 'doubleSided': True, 'smoothness': 0.45, 'color': col + [1]})
            o.name = f'{name}_Hair'
        else:
            tag = ''.join(f'{int(round(v * 255)):02x}' for v in col)
            # the asset's own pattern reads as dark stains under water, so the top is a plain gathered cloth
            fn = f'Cast_{asset}_{tag}_col.jpg'
            mt.gathered(os.path.join(TEX, fn), os.path.join(TEX, 'Mer_Top_nor.png'), col, o.data)
            setm(o, f'M_{name}_{asset}', {'base': fn, 'normal': 'Mer_Top_nor.png', 'smoothness': 0.3})
            o.name = f'{name}_{asset}'
    top_c, bot_c, belly_c = c['tail']
    # every tail has the same scale relief: one normal map for all but the first three
    sc, sn = f'Mer_{name}_Scales_col.jpg', f'Mer_{name if name in FIRST else "Marina"}_Scales_nor.png'
    mt.scales(os.path.join(TEX, sc), os.path.join(TEX, sn), top_c, bot_c, belly_c, seed=len(name))
    setm(tail, f'M_{name}_Tail', {'base': sc, 'normal': sn, 'smoothness': 0.5})   # B2050: 0.62 shone like wet plastic
    fc = f'Mer_{name}_Fin_col.png'
    mt.fin(os.path.join(TEX, fc), c['fin'], *((1024, 1024) if name in FIRST else (512, 512)), root=bot_c,
           path_nor=os.path.join(TEX, 'Mer_Fin_nor.png') if name == 'Marina' else None)
    setm(fluke, f'M_{name}_Fin', {'base': fc, 'normal': 'Mer_Fin_nor.png', 'alphaClip': 0.0, 'transparent': True, 'color': [1, 1, 1, 1], 'doubleSided': True, 'smoothness': 0.25})   # B2050: fins let the water's light through, by their picture's alpha
    fins.data.materials.clear(); fins.data.materials.append(bpy.data.materials[f'M_{name}_Fin'])
    smooth_back(body, z_top)
    pc.limit_tris(body, 14000)
    for o in objs.values(): pc.limit_tris(o, 8000)
    print('RESULT floating hair', float_hair(objs[c['hair'][0]], body, arm, 'braid' in c['hair'][0]))
    if c['hair'][0] in ('long01', 'culturalibre_hair_01'):      # a braid, a bob and short cuts carry locks of their own in their shape
        print('RESULT hair lit as one mass', hair_light(objs[c['hair'][0]], arm))
    if c['top']:
        clear_under(body, objs[c['top'][0]], rim=0.028)          # no wider than the strip drape() leaves in place
        drape(objs[c['top'][0]])
    # B2050: seen at a low angle, as when a merperson swims at you, the gaps between locks showed pale flecks of scalp on
    # the crown (build 3748). The scalp 3 cm and more behind the hairline goes, so a gap shows hair behind it.
    clear_under(body, objs[c['hair'][0]], rim=0.03, gap=0.0, above=pc.bone_head_world(arm, 'head').z + 0.06)
    print('RESULT hip scales', hip_scales(body, tail, 977 + sum(ord(ch) for ch in name)))
    # the brows lie close enough to the lids to be pulled down with them, so they only follow the smile
    on = pc.add_face_shapes([body, lashes], face_world, face) + pc.add_face_shapes([brows], face_world, {'Face_Smile': face['Face_Smile']})
    print(f'RESULT face shapes on {on} meshes')
    make_mer_actions(arm, tail_names, F, REST[name])
    meshes = [body, eyes, cornea, brows, lashes, tail, fluke, fins] + list(objs.values())
    fbx = os.path.join(MODELS, f'Mer_{name}.fbx')
    tris = pc.export_fbx(fbx, [arm] + meshes)
    done[name] = {'role': 'merfolk', 'place': 'underwater', 'sex': 'female' if F else 'male', 'model': f'Mer_{name}', 'materials': mats}
    print('RESULT', name, fbx, 'tris', tris)

DATA = os.path.join(PEOPLE, 'Data')
mp = os.path.join(DATA, 'people_manifest.json')
man = json.load(open(mp)) if os.path.exists(mp) else {}
man.setdefault('merfolk', {}); man.setdefault('materials', {})
for n, d in done.items():
    man['materials'][d['model']] = d.pop('materials'); man['merfolk'][n] = d
for n, p in PALETTES.items():
    mt.scales(os.path.join(TEX, f'Mer_{n}_Scales_col.jpg'), os.path.join(TEX, 'Mer_Marina_Scales_nor.png'), *p['tail'], seed=len(n))
    mt.fin(os.path.join(TEX, f'Mer_{n}_Fin_col.png'), p['fin'], 512, 512, root=p['tail'][1])
for n, (body_of, hair, tail_of, top_of) in LOOKS.items():
    src = man['materials'].get(f'Mer_{body_of}')
    if src is None: continue
    look = {}
    for k, v in src.items():                               # only what differs; the rest comes from the body's own list
        if k.endswith('_Hair'): look[k] = dict(v, color=hair + [1])
        elif k.endswith('_Tail'): look[k] = dict(v, base=f'Mer_{tail_of}_Scales_col.jpg')
        elif k.endswith('_Fin'): look[k] = dict(v, base=f'Mer_{tail_of}_Fin_col.png')
        elif 'tube_top' in k and top_of:
            top = [s for m, s in man['materials'].get(f'Mer_{top_of}', {}).items() if 'tube_top' in m]
            if top: look[k] = top[0]
    man['materials'][f'Mer_{n}'] = look
    man['merfolk'][n] = dict(man['merfolk'][body_of], look=f'Mer_{n}')
json.dump(man, open(mp, 'w'), indent=1)

# Natural iris and softer brows (B302); the raw MakeHuman eye texture has red irises.
import subprocess as _sp
_sp.run([sys.executable, '-I', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'fix_faces.py'), TEX], check=True)
