"""Shared helpers for the people build scripts (Blender 5.x bpy + MPFB2)."""
import bpy, bmesh, os, shutil, math, addon_utils
from mathutils import Vector, Matrix

MOD = 'bl_ext.user_default.mpfb'


def install_mpfb(src, mhdata):
    ext = bpy.utils.user_resource('EXTENSIONS', path='user_default', create=True)
    dst = os.path.join(ext, 'mpfb')
    if not os.path.exists(dst):
        shutil.copytree(src, dst)
    home = bpy.utils.extension_path_user(MOD, create=True)
    data = os.path.join(home, 'data')
    if os.path.islink(data) or not os.path.exists(data):
        if os.path.islink(data): os.unlink(data)
        os.symlink(os.path.abspath(mhdata), data)
    elif os.path.isdir(data) and not os.listdir(data):
        os.rmdir(data); os.symlink(os.path.abspath(mhdata), data)


def enable_mpfb():
    addon_utils.enable(MOD, default_set=True)


SUBDIRS = ('clothes', 'hair', 'eyebrows', 'eyelashes', 'proxymeshes', 'skins')


def asset_rel(mhdata, asset, ext='mhclo'):
    for sd in SUBDIRS:
        d = os.path.join(mhdata, sd, asset)
        if os.path.isdir(d):
            f = os.path.join(d, f'{asset}.{ext}')
            if not os.path.exists(f):
                c = [x for x in os.listdir(d) if x.endswith('.' + ext)]
                f = os.path.join(d, c[0])
            return os.path.relpath(f, mhdata)
    raise FileNotFoundError(asset)


def mhmat_textures(mhdata, rel):
    p = os.path.join(mhdata, rel)
    out = {'mhmat': rel}
    for line in open(p, encoding='utf-8', errors='ignore'):
        t = line.strip().split(None, 1)
        if len(t) < 2: continue
        k, v = t
        if k in ('diffuseTexture', 'normalmapTexture', 'bumpmapTexture', 'transparencymapTexture', 'aomapTexture', 'specularmapTexture'):
            f = os.path.normpath(os.path.join(os.path.dirname(p), v))
            if not os.path.exists(f):
                f = os.path.normpath(os.path.join(mhdata, v.replace('data/', '', 1)))
            out[k] = os.path.relpath(f, mhdata) if os.path.exists(f) else None
        elif k in ('diffuseColor', 'transparent', 'backfaceCull', 'alphaToCoverage'):
            out[k] = v
    return out


def bake_shape_keys():
    for o in bpy.data.objects:
        if o.type == 'MESH' and o.data.shape_keys:
            k = o.shape_key_add(name='__mix', from_mix=True)
            co = [v.co.copy() for v in k.data]
            o.shape_key_clear()
            for v, c in zip(o.data.vertices, co):
                v.co = c


def drop_helpers(body):
    for m in list(body.modifiers):
        if m.type == 'MASK':
            body.modifiers.remove(m)
    g = body.vertex_groups['body'].index
    bm = bmesh.new(); bm.from_mesh(body.data)
    dl = bm.verts.layers.deform.active
    kill = [v for v in bm.verts if g not in v[dl] or v[dl][g] < 0.5]
    bmesh.ops.delete(bm, geom=kill, context='VERTS')
    bm.to_mesh(body.data); bm.free()


def bone_head_world(arm, name):
    return arm.matrix_world @ arm.data.bones[name].head_local


def group_verts(o, grp):
    i = grp.index
    return {v.index for v in o.data.vertices if any(g.group == i and g.weight > 0.5 for g in v.groups)}


def _dup(o, name):
    n = o.copy(); n.data = o.data.copy(); n.name = name
    bpy.context.scene.collection.objects.link(n)
    for c in o.users_collection:
        pass
    return n


def components(bm):
    bm.faces.ensure_lookup_table(); seen = set(); comps = []
    for f in bm.faces:
        if f.index in seen: continue
        st = [f]; c = []; seen.add(f.index)
        while st:
            x = st.pop(); c.append(x)
            for e in x.edges:
                for g in e.link_faces:
                    if g.index not in seen: seen.add(g.index); st.append(g)
        comps.append(c)
    return comps


def _keep_faces(n, pred_comp=None, pred_face=None):
    bm = bmesh.new(); bm.from_mesh(n.data); mw = n.matrix_world
    kill = []
    if pred_comp:
        for c in components(bm):
            zs = sorted((mw @ f.calc_center_median()).z for f in c)
            ys = sorted((mw @ f.calc_center_median()).y for f in c)
            xs = sorted((mw @ f.calc_center_median()).x for f in c)
            info = {'z': zs[len(zs) // 2], 'y': ys[len(ys) // 2], 'x': xs[len(xs) // 2], 'n': len(c),
                    'ymin': ys[0], 'xmean': sum(xs) / len(xs)}
            if not pred_comp(info): kill += c
    if pred_face:
        kill += [f for f in bm.faces if not pred_face(mw @ f.calc_center_median())]
    bmesh.ops.delete(bm, geom=list(set(kill)), context='FACES')
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
    bm.to_mesh(n.data); bm.free()
    return n


def split_copy(src, z, keep_above, name):
    """Keep the connected pieces of a combined outfit that sit above (top) or below (bottom) the waist."""
    return _keep_faces(_dup(src, name), pred_comp=lambda i: (i['z'] > z) == keep_above)


def split_eyes(eyes):
    """MakeHuman eyes are an eyeball plus a slightly larger cornea shell per eye; the cornea sits further forward."""
    bm = bmesh.new(); bm.from_mesh(eyes.data); mw = eyes.matrix_world
    infos = []
    for c in components(bm):
        pts = [mw @ f.calc_center_median() for f in c]
        infos.append((sum(p.x for p in pts) / len(pts), min(p.y for p in pts), len(c)))
    bm.free()
    corneas = set()
    for side in (1, -1):
        mine = [i for i in infos if i[0] * side > 0]
        if mine: corneas.add(min(mine, key=lambda i: i[1])[:2])
    cornea = _dup(eyes, 'Cornea')
    def is_c(i): return any(abs(i['xmean'] - c[0]) < 1e-4 and abs(i['ymin'] - c[1]) < 1e-5 for c in corneas)
    _keep_faces(cornea, pred_comp=lambda i: is_c(i))
    _keep_faces(eyes, pred_comp=lambda i: not is_c(i))
    return cornea


def split_z(src, z, below_name):
    """Move faces below z into a new object (e.g. boot foot vs shaft); src keeps the rest."""
    low = _keep_faces(_dup(src, below_name), pred_face=lambda c: c.z < z)
    _keep_faces(src, pred_face=lambda c: c.z >= z)
    return low


def split_body(body, hide_sets):
    me = body.data
    sig_of = {}
    for f in me.polygons:
        s = tuple(sorted(mid for mid, h in hide_sets.items() if any(v in h for v in f.vertices)))
        sig_of.setdefault(s, []).append(f.index)
    pieces = []
    for i, (sig, faces) in enumerate(sorted(sig_of.items(), key=lambda kv: (len(kv[0]), kv[0]))):
        n = _dup(body, f'Body_{i:02d}')
        keep = set(faces)
        bm = bmesh.new(); bm.from_mesh(n.data); bm.faces.ensure_lookup_table()
        bmesh.ops.delete(bm, geom=[f for f in bm.faces if f.index not in keep], context='FACES')
        bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
        bm.to_mesh(n.data); bm.free()
        pieces.append((n, list(sig)))
    bpy.data.objects.remove(body, do_unlink=True)
    return pieces


# ---------------------------------------------------------------- poses
FW, UP = Vector((0, -1, 0)), Vector((0, 0, 1))


def _aim(arm, bone, child, tgt):
    pb = arm.pose.bones[bone]; c = arm.pose.bones[child]
    iw = arm.matrix_world.inverted().to_3x3()
    d = (c.head - pb.head).normalized(); t = (iw @ tgt).normalized()
    q = d.rotation_difference(t).to_matrix().to_4x4(); h = pb.head.copy()
    pb.matrix = Matrix.Translation(h) @ q @ Matrix.Translation(-h) @ pb.matrix
    bpy.context.view_layer.update()


def _side(s):
    return Vector((1, 0, 0)) if s == 'l' else Vector((-1, 0, 0))


def _reset(arm):
    for pb in arm.pose.bones:
        pb.rotation_mode = 'QUATERNION'
        pb.matrix_basis = Matrix.Identity(4)
    bpy.context.view_layer.update()


def pose_idle(arm, f):
    _reset(arm)
    for s in 'lr':
        o = _side(s)
        _aim(arm, f'upperarm_{s}', f'lowerarm_{s}', UP * -1 + o * 0.17 + FW * 0.03)
        _aim(arm, f'lowerarm_{s}', f'hand_{s}', UP * -1 + FW * 0.16 + o * 0.03)


def pose_ride(arm, f):
    """Western seat: upright torso, thighs around the barrel, lower legs hanging, heels down, hands at the horn."""
    _reset(arm)
    for s in 'lr':
        o = _side(s)
        _aim(arm, f'thigh_{s}', f'calf_{s}', FW * 0.55 + UP * -0.72 + o * 0.42)
        _aim(arm, f'calf_{s}', f'foot_{s}', FW * 0.02 + UP * -1 + o * 0.1)
        _aim(arm, f'foot_{s}', f'ball_{s}', FW * 1 + UP * 0.05 + o * 0.25)
        _aim(arm, f'upperarm_{s}', f'lowerarm_{s}', UP * -1 + FW * 0.1 + o * 0.1)
        _aim(arm, f'lowerarm_{s}', f'hand_{s}', FW * 0.88 + UP * -0.3 - o * 0.3)
        _aim(arm, f'hand_{s}', f'middle_01_{s}', FW * 0.85 + UP * -0.35 - o * 0.15)


def _key_all(arm, frame):
    for pb in arm.pose.bones:
        pb.keyframe_insert('rotation_quaternion', frame=frame)
        if pb.name == 'pelvis':
            pb.keyframe_insert('location', frame=frame)


def _breathe(arm, amount):
    for n, ax, deg in (('spine_02', (1, 0, 0), -1.2 * amount), ('spine_03', (1, 0, 0), -1.0 * amount),
                       ('clavicle_l', (0, 1, 0), 1.0 * amount), ('clavicle_r', (0, 1, 0), -1.0 * amount)):
        pb = arm.pose.bones.get(n)
        if pb:
            pb.rotation_quaternion = pb.rotation_quaternion @ Matrix.Rotation(math.radians(deg), 3, ax).to_quaternion()


def make_actions(arm, f):
    arm.animation_data_create()
    made = []
    for name, fn in (('Idle', pose_idle), ('RideSit', pose_ride)):
        act = bpy.data.actions.new(name); act.use_fake_user = True
        arm.animation_data.action = act
        fn(arm, f); _key_all(arm, 1); _key_all(arm, 61)
        base = {pb.name: pb.rotation_quaternion.copy() for pb in arm.pose.bones}
        _breathe(arm, 1.0); _key_all(arm, 31)
        for pb in arm.pose.bones: pb.rotation_quaternion = base[pb.name]
        made.append(act)
    return made


def set_action(arm, name):
    arm.animation_data.action = bpy.data.actions[name]
    bpy.context.scene.frame_set(1)
    bpy.context.view_layer.update()


def seat_point(arm, meshes, action):
    set_action(arm, action)
    dg = bpy.context.evaluated_depsgraph_get()
    py = bone_head_world(arm, 'pelvis').y
    best = None
    for o in meshes:
        e = o.evaluated_get(dg); me = e.to_mesh()
        for v in me.vertices:
            p = o.matrix_world @ v.co
            if abs(p.x) < 0.04 and abs(p.y - py) < 0.12 and (best is None or p.z < best.z):
                best = p.copy()
        e.to_mesh_clear()
    return best


def export_fbx(path, objs):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(
        filepath=path, use_selection=True, object_types={'ARMATURE', 'MESH'},
        apply_scale_options='FBX_SCALE_ALL', bake_space_transform=False, add_leaf_bones=False,
        use_armature_deform_only=True, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False,
        use_mesh_modifiers=True, bake_anim=True, bake_anim_use_all_actions=True, bake_anim_use_nla_strips=False,
        bake_anim_force_startend_keying=True, bake_anim_simplify_factor=0.0, bake_anim_step=1.0)
    tris = 0
    for o in objs:
        if o.type == 'MESH':
            o.data.calc_loop_triangles(); tris += len(o.data.loop_triangles)
    return tris


def delete_group(body, cloth):
    """MakeHuman delete-vertex group that belongs to a clothes object ('Delete.<name>')."""
    n = cloth.name.split('.', 1)[-1]
    g = body.vertex_groups.get('Delete.' + n)
    if g is None:
        for vg in body.vertex_groups:
            if vg.name.startswith('Delete.') and vg.name[7:].lower() in cloth.name.lower():
                return vg
    return g


def chest_uv_region(o, arm, female=False):
    """UV box (u0, v0, u1, v1) and the UV direction of world-up for the front-chest faces, for placing a print."""
    cz = bone_head_world(arm, 'spine_03').z
    me = o.data; uv = me.uv_layers.active.data; mw = o.matrix_world
    us, vs, ups = [], [], []
    for f in me.polygons:
        c = mw @ f.center; n = (mw.to_3x3() @ f.normal).normalized()
        lo, hi_ = (cz - 0.02, cz + 0.12) if not female else (cz - 0.03, cz + 0.08)
        if n.dot(FW) > 0.6 and abs(c.x) < 0.08 and lo < c.z < hi_:
            li = list(f.loop_indices)
            for a in li:
                us.append(uv[a].uv.x); vs.append(uv[a].uv.y)
            # world-up direction in UV: compare the highest and lowest vertex of the face
            pts = [(mw @ me.vertices[me.loops[a].vertex_index].co, uv[a].uv.copy()) for a in li]
            hi = max(pts, key=lambda t: t[0].z); lo = min(pts, key=lambda t: t[0].z)
            ups.append(hi[1] - lo[1])
    if not us:
        return None
    up = sum(ups, Vector((0, 0))); up = up.normalized() if up.length else Vector((0, 1))
    return [min(us), min(vs), max(us), max(vs), up.x, up.y]


def limit_tris(o, max_tris):
    o.data.calc_loop_triangles()
    n = len(o.data.loop_triangles)
    if n > max_tris:
        m = o.modifiers.new('Decimate', 'DECIMATE'); m.ratio = max_tris / n
        # keep the decimate above the armature so the exporter applies it to the rest shape
        while o.modifiers[0] != m:
            bpy.ops.object.modifier_move_up({'object': o}, modifier=m.name) if False else o.modifiers.move(o.modifiers.find(m.name), 0)


def make_decal(shirt, arm, name, width, z_lo, z_hi, offset=0.0025):
    """Chest print as its own thin skinned mesh with a planar UV (crisp on any shirt UV layout)."""
    d = _dup(shirt, name)
    mw = d.matrix_world
    zc = (z_lo + z_hi) / 2
    _keep_faces(d, pred_face=lambda c: abs(c.x) < width * 0.62 and z_lo - 0.03 < c.z < z_hi + 0.03)
    bm = bmesh.new(); bm.from_mesh(d.data)
    kill = [f for f in bm.faces if (mw.to_3x3() @ f.normal).normalized().dot(FW) < 0.35]
    bmesh.ops.delete(bm, geom=kill, context='FACES')
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
    bm.normal_update()
    for v in bm.verts:
        v.co += v.normal * offset
    uvl = bm.loops.layers.uv.active or bm.loops.layers.uv.new()
    for f in bm.faces:
        for l in f.loops:
            p = mw @ l.vert.co
            l[uvl].uv = (0.5 - p.x / width, (p.z - zc) / width + 0.5)
    bm.to_mesh(d.data); bm.free()
    return d


def _bvh(o):
    from mathutils.bvhtree import BVHTree
    bm = bmesh.new(); bm.from_mesh(o.data); bm.transform(o.matrix_world)
    t = BVHTree.FromBMesh(bm); bm.free()
    return t


def covered(body, cloth, candidates, dist=0.03):
    """Body vertices (from the item's delete group) that really sit under the cloth."""
    t = _bvh(cloth); mw = body.matrix_world; out = set()
    for i in candidates:
        p = mw @ body.data.vertices[i].co
        hit = t.find_nearest(p, dist)
        if hit[0] is not None:
            out.add(i)
    return out


def tighten_above(cloth, body, z, gap=0.0035):
    """Pull a waistband close to the skin above z so any shirt drawn over it covers it."""
    t = _bvh(body); mw = cloth.matrix_world; iw = mw.inverted()
    for v in cloth.data.vertices:
        p = mw @ v.co
        if p.z <= z: continue
        loc, nrm, _, d = t.find_nearest(p, 0.2)
        if loc is None or d <= gap: continue
        w = min(1.0, (p.z - z) / 0.03)
        v.co = iw @ (p.lerp(loc + nrm * gap, w))


def delete_verts(o, idx):
    bm = bmesh.new(); bm.from_mesh(o.data); bm.verts.ensure_lookup_table()
    bmesh.ops.delete(bm, geom=[bm.verts[i] for i in idx], context='VERTS')
    bm.to_mesh(o.data); bm.free()


# Facial expressions as blend shapes (B305; for the opening story's rider close-ups). Each one is a mix of MPFB's
# CC0 expression unit targets (data/targets/expression/units/<race>). Names are what Unity drives by
# SkinnedMeshRenderer.GetBlendShapeIndex, so keep them.
FACE_SHAPES = {
    'Face_Sad': {'eyebrows-left-inner-up': 0.9, 'eyebrows-right-inner-up': 0.9, 'mouth-depression': 0.8,
                 'eye-left-slit': 0.25, 'eye-right-slit': 0.25},
    'Face_Smile': {'mouth-corner-puller': 0.75, 'eye-left-slit': 0.3, 'eye-right-slit': 0.3, 'mouth-elevation': 0.15},
    'Face_Surprise': {'eyebrows-left-inner-up': 0.6, 'eyebrows-right-inner-up': 0.6, 'eyebrows-left-extern-up': 0.8,
                      'eyebrows-right-extern-up': 0.8, 'eye-left-opened-up': 0.6, 'eye-right-opened-up': 0.6, 'mouth-open': 0.35},
    'Face_BrowsUp': {'eyebrows-left-inner-up': 1.0, 'eyebrows-right-inner-up': 1.0, 'eyebrows-left-extern-up': 0.25,
                     'eyebrows-right-extern-up': 0.25},
    'Face_EyesClosed': {'eye-left-closure': 1.0, 'eye-right-closure': 1.0},
    'Face_MouthOpen': {'mouth-open': 0.55},
    'Face_Cry': {'eyebrows-left-inner-up': 0.9, 'eyebrows-right-inner-up': 0.9, 'eye-left-slit': 0.65, 'eye-right-slit': 0.65,
                 'mouth-depression': 0.9, 'mouth-depression-retraction': 0.5, 'nose-left-elevation': 0.3, 'nose-right-elevation': 0.3},
}


def face_unit_deltas(basemesh, units_dir):
    """Call after bake_shape_keys and before drop_helpers. Returns (world positions, {shape: world deltas})."""
    from bl_ext.user_default.mpfb.services.targetservice import TargetService
    import numpy as np
    n = len(basemesh.data.vertices)
    mw = basemesh.matrix_world; rot = mw.to_3x3()
    keep = np.array([v.co[:] for v in basemesh.data.vertices])
    basis = basemesh.shape_key_add(name='Basis', from_mix=False)
    base = np.array([v.co[:] for v in basis.data])
    units = {}
    for u in sorted({u for d in FACE_SHAPES.values() for u in d}):
        k = TargetService.load_target(basemesh, os.path.join(units_dir, u + '.target.gz'), weight=0.0, name='u_' + u)
        units[u] = np.array([v.co[:] for v in k.data]) - base
    basemesh.shape_key_clear()
    moved = float(np.abs(np.array([v.co[:] for v in basemesh.data.vertices]) - keep).max())
    basemesh.data.vertices.foreach_set('co', keep.ravel())   # clearing the keys must not leave the units mixed in
    basemesh.data.update()
    print(f'FACE units: {len(units)}, mesh moved by clearing {moved:.4f}, largest unit delta {max(float(np.abs(d).max()) for d in units.values()):.4f}')
    R = np.array(rot)
    world = np.array([(mw @ v.co)[:] for v in basemesh.data.vertices])
    shapes = {}
    for name, mix in FACE_SHAPES.items():
        d = np.zeros((n, 3))
        for u, w in mix.items(): d += w * units[u]
        shapes[name] = d @ R.T
    return world, shapes


def add_face_shapes(objs, world, shapes, k=4, reach=0.012):
    """Copy the face deltas onto exported meshes (body pieces, brows, lashes) from the nearest base vertices."""
    import numpy as np
    from mathutils.kdtree import KDTree
    moving = np.zeros(len(world), bool)
    for d in shapes.values(): moving |= np.abs(d).max(1) > 1e-5
    idx = np.nonzero(moving)[0]
    tree = KDTree(len(idx))
    for j, i in enumerate(idx): tree.insert(world[i], j)
    tree.balance()
    added = 0
    for o in objs:
        mw = o.matrix_world; inv = np.array(mw.to_3x3().inverted())
        hits = []
        for v in o.data.vertices:
            near = tree.find_n(mw @ v.co, k)
            near = [(idx[j], dist) for (_, j, dist) in near if dist < reach]
            hits.append(near)
        if not any(hits): continue
        # The FBX exporter drops shape keys from any mesh it has to evaluate, so only the Armature modifier may stay.
        for m in list(o.modifiers):
            if m.type != 'ARMATURE':
                print('FACE: removing modifier', m.type, m.name, 'from', o.name); o.modifiers.remove(m)
        if o.data.shape_keys is None: o.shape_key_add(name='Basis', from_mix=False)
        for name, d in shapes.items():
            key = o.shape_key_add(name=name, from_mix=False)
            key.value = 0.0   # the FBX exporter bakes these values into every clip; Unity strips those curves anyway
            for vi, near in enumerate(hits):
                if not near: continue
                ws = [1.0 / max(dist, 1e-4) for _, dist in near]; s = sum(ws)
                dw = sum(w * d[i] for (i, _), w in zip(near, ws)) / s
                key.data[vi].co = o.data.vertices[vi].co + Vector((inv @ dw).tolist())
        added += 1
    return added

FINGERS = ('thumb', 'index', 'middle', 'ring', 'pinky')


def refine_hands(objs, arm):
    """Slimmer, tapered fingers, a thinner palm and knuckle bumps on the rest mesh (opening thread: thick,
    round-ended fingers, puffy palm, no knuckles). Works on any skinned mesh with the game_engine finger groups.
    Returns the UV triangles of the nail beds, per object name, for painting nails into the skin texture."""
    from mathutils import Vector
    mw = arm.matrix_world
    nails = {}
    for side in ('l', 'r'):
        B = {b.name: (mw @ b.head_local, mw @ b.tail_local) for b in arm.data.bones if b.name.endswith('_' + side)}
        if f'hand_{side}' not in B or f'index_01_{side}' not in B:
            continue
        hh, ht = B[f'hand_{side}']
        hax = (ht - hh).normalized()
        across = (B[f'index_01_{side}'][0] - B[f'pinky_01_{side}'][0]).normalized()
        dorsal = hax.cross(across).normalized()
        if dorsal.dot(B[f'thumb_01_{side}'][1] - (hh + ht) * 0.5) > 0:   # the thumb sits on the palm side
            dorsal = -dorsal
        for o in objs:
            groups = {g.index: g.name for g in o.vertex_groups}
            ow = o.matrix_world; oi = ow.inverted(); rot = ow.to_3x3()
            me = o.data
            moved = 0
            tip_verts = set()
            for v in me.vertices:
                ws = {groups[g.group]: g.weight for g in v.groups if g.group in groups}
                fw = {n: w for n, w in ws.items() if n.endswith('_' + side) and n.split('_')[0] in FINGERS}
                wf = sum(fw.values()); whand = ws.get(f'hand_{side}', 0.0)
                if wf < 0.05 and whand < 0.3:
                    continue
                p = ow @ v.co
                nrm = (rot @ v.normal).normalized()
                q = p.copy()
                if wf >= 0.05:
                    bone = max(fw, key=fw.get)
                    h, t = B[bone]
                    ax = t - h; L = ax.length; ax = ax / L
                    s = (p - h).dot(ax) / L
                    r = (p - h) - ax * ((p - h).dot(ax))
                    seg = int(bone.split('_')[1])
                    thumb = bone.startswith('thumb')
                    if seg == 3:
                        k = 0.86 - 0.19 * min(max(s, 0.0), 1.15) ** 1.4       # taper toward the tip
                    else:
                        k = 0.9 if seg == 1 else 0.87
                    if thumb:
                        k = 1.0 - (1.0 - k) * 0.7
                    k = 1.0 - (1.0 - k) * min(wf, 1.0)
                    q = h + ax * ((p - h).dot(ax)) + r * k
                    # knuckles: a small rise on the back of each joint (the head of segments 1 and 2)
                    if seg in (1, 2) and not thumb:
                        d = (p - h).length
                        rise = (0.0016 if seg == 1 else 0.0011) * max(0.0, 1.0 - d / 0.011)
                        if nrm.dot(dorsal) > 0.35:
                            q += nrm * rise * nrm.dot(dorsal)
                    if seg == 3 and nrm.dot(dorsal) > 0.55 and 0.3 < s < 1.2:
                        tip_verts.add(v.index)
                elif whand >= 0.3:
                    # thinner palm: pull toward the hand's mid plane along the back-of-hand direction
                    off = (p - hh).dot(dorsal)
                    q = p - dorsal * off * 0.12 * min(whand, 1.0)
                if (q - p).length > 1e-7:
                    v.co = oi @ q; moved += 1
            if tip_verts and me.uv_layers.active:
                uv = me.uv_layers.active.data
                tris = nails.setdefault(o.name, [])
                for poly in me.polygons:
                    if all(i in tip_verts for i in poly.vertices):
                        pts = [tuple(uv[li].uv) for li in poly.loop_indices]
                        tris.append(pts)
            if moved:
                print(f'HANDS {o.name} {side}: {moved} verts, {len(tip_verts)} nail verts')
    return nails
