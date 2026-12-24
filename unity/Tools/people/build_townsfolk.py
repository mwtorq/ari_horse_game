"""Build the seven named shopkeepers (docs/game-design-42.md, items 30-36) from MakeHuman/MPFB2 CC0 assets.

  python3 -I build_townsfolk.py <mpfb_src_dir> <makehuman_data_dir> <unity/Assets/People> [Name ...]

Each person is one FBX with a fixed outfit on the same game_engine rig as the riders, an Idle clip,
and skin hidden where clothes cover it. Textures and the material table go into the People folder.
"""
import bpy, sys, os, json
from mathutils import Vector
import numpy as np
from PIL import Image
argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
MPFB_SRC, MHDATA, PEOPLE = argv[:3]
ONLY = set(argv[3:])
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import people_common as pc

BROWN, DARK, GRAY, BLONDE, BLACK = [0.33, 0.21, 0.13], [0.16, 0.1, 0.07], [0.55, 0.53, 0.5], [0.8, 0.66, 0.42], [0.1, 0.082, 0.068]   # soft black: 0.04 rendered as a flat black blob in sunlight (B644)
# name: role, sex, phenotype, skin, hair (asset, colour), clothes [(asset, recolour or None)]
CAST = {
    'Frank': dict(role='gardener', sex='m', age=0.85, weight=0.58, muscle=0.5, height=0.5, race=(0, 1, 0),
                  skin='old_caucasian_male', hair=('short04', GRAY),
                  clothes=[('male_worksuit01', None), ('shoes03', None), ('fedora01', [0.55, 0.47, 0.33])]),
    'Rosa': dict(role='horse seller', sex='f', age=0.68, weight=0.5, muscle=0.5, height=0.52, race=(0.1, 0.55, 0.35),
                 skin='onlytheghosts_middle_aged_eurasian_female', hair=('rehmanpolanski_hair_bun_brown', DARK),
                 clothes=[('toigo_fisherman_sweater', [0.3, 0.38, 0.27]), ('cortu_cargo_pants', [0.36, 0.32, 0.25]),
                          ('toigo_ankle_boots_female', [0.3, 0.18, 0.1])]),
    'Juan': dict(role='horse breeder', sex='m', age=0.66, weight=0.55, muscle=0.6, height=0.55, race=(0.1, 0.55, 0.35),
                 skin='middleage_caucasian_male', hair=('short04', BLACK),   # short04 + fedora01: short01 poked through the cocked hat (B644)
                 clothes=[('male_casualsuit03', None), ('toigo_ankle_boots_male', [0.36, 0.22, 0.12]),
                          ('fedora01', [0.17, 0.13, 0.1])]),   # dark felt, not the same straw colour as Frank's (B645)
    'Mary': dict(role='treat shop', sex='f', age=0.72, weight=0.6, muscle=0.4, height=0.45, race=(0, 1, 0),
                 skin='middleage_caucasian_female', hair=('toigo_curled_under_bob', [0.6, 0.45, 0.33]),
                 clothes=[('female_elegantsuit01', None), ('toigo_flats', None)]),
    # Gary: heavier, shorter, salt-and-pepper crop, so he no longer reads as an older Danny (B645)
    'Gary': dict(role='tack shop', sex='m', age=0.68, weight=0.78, muscle=0.5, height=0.47, race=(0, 1, 0),
                 skin='middleage_caucasian_male', hair=('short01', [0.46, 0.43, 0.4]),
                 clothes=[('male_casualsuit05', None), ('toigo_ankle_boots_male', [0.28, 0.17, 0.1])]),
    'Ray': dict(role='clothes shop', sex='m', age=0.48, weight=0.45, muscle=0.5, height=0.58, race=(0, 0, 1),
                skin='young_african_male', hair=('culturalibre_hair_02', BLACK),
                clothes=[('namuhekam_male_polo_shirt', None), ('toigo_wool_pants', [0.22, 0.24, 0.3]), ('shoes04', None)]),
    'Mark': dict(role='equipment shop', sex='m', age=0.58, weight=0.55, muscle=0.62, height=0.55, race=(1, 0, 0),
                 skin='middleage_asian_male', hair=('short01', BLACK),   # short02's fringe was a hard cut-out edge   # the messy strand hair read as black wires (B644)
                 clothes=[('male_casualsuit01', None), ('shoes02', None)]),
    # --- game-design-42 items 37-39: farm owners, show hosts, stablehands. 'suit:top'/'suit:bottom' takes half of
    # a combined outfit; a third clothes field reuses a texture already in Art/Textures (the riders' plaid and denim).
    'Heather': dict(role='farm owner', place='farm_heather', sex='f', age=0.62, weight=0.48, muscle=0.5, height=0.55,
                    race=(0, 1, 0), skin='toigo_light_skin_female_freckles', hair=('long01', [0.36, 0.17, 0.09]), shared=True,
                    clothes=[('toigo_fisherman_sweater', [0.78, 0.72, 0.6]), ('female_casualsuit01:bottom', None, 'RiderF_Pants_Jeans_col.jpg'),
                             ('toigo_ankle_boots_female', [0.32, 0.2, 0.12])]),
    'Arianna': dict(role='farm owner', place='farm_arianna', sex='f', age=0.5, weight=0.45, muscle=0.55, height=0.58,
                    race=(0, 0, 1), skin='young_african_female', hair=('ponytail01', BLACK), shared=True,
                    clothes=[('toigo_basic_tucked_t-shirt', [0.48, 0.55, 0.42]), ('cortu_cargo_pants', [0.5, 0.44, 0.33]),
                             ('toigo_ankle_boots_female', [0.26, 0.16, 0.09])]),
    'Liz': dict(role='farm owner', place='farm_liz', sex='f', age=0.78, weight=0.62, muscle=0.5, height=0.57,
                race=(0, 1, 0), skin='middleage_caucasian_female', hair=('elvs_unkempt_french_braid', [0.62, 0.58, 0.52]), shared=True,   # bob01 hung over one eye and read like Mary's bob
                clothes=[('female_elegantsuit01:top', None, 'RiderF_Shirt_BluePlaid_col.jpg'),
                         ('female_casualsuit01:bottom', None, 'RiderF_Pants_Jeans_col.jpg'),
                         ('toigo_ankle_boots_female', [0.36, 0.22, 0.12])]),
    'Bob': dict(role='racetrack host', place='racetrack', sex='m', age=0.8, weight=0.6, muscle=0.5, height=0.52,
                race=(0, 0, 1), skin='middleage_african_male', hair=('short04', [0.2, 0.19, 0.18]), shared=True,   # short03 swept out over the hat and one eye (B644)
                clothes=[('male_elegantsuit01', None), ('shoes01', None), ('fedora01', [0.42, 0.4, 0.37])]),
    'Abby': dict(role='dressage host', place='dressage', sex='f', age=0.66, weight=0.45, muscle=0.5, height=0.56,
                 race=(1, 0, 0), skin='middleage_asian_female', hair=('toigo_inverted_bob', DARK), boots='over', shared=True,
                 clothes=[('female_elegantsuit01:top', [0.13, 0.16, 0.26]), ('toigo_wool_pants', [0.9, 0.89, 0.85]),
                          ('culturalibre_heroine_boots_1', [0.05, 0.045, 0.04])]),
    'Hilary': dict(role='jumping host', place='jump', sex='f', age=0.55, weight=0.42, muscle=0.55, height=0.6,
                   race=(0, 1, 0), skin='young_caucasian_female', hair=('ponytail01', BLONDE), boots='over', shared=True,
                   clothes=[('female_elegantsuit01:top', [0.93, 0.93, 0.92]), ('toigo_wool_pants', None, 'RiderF_Pants_Jods_col.jpg'),
                            ('culturalibre_heroine_boots_1', [0.05, 0.045, 0.04])]),
    'Olivia': dict(role='barrel racing host', place='barrel', sex='f', age=0.48, weight=0.44, muscle=0.55, height=0.57,
                   race=(0.35, 0.65, 0), skin='onlytheghosts_young_eurasian_female', hair=('ponytail01', [0.55, 0.38, 0.2]),   # a ponytail (braid01's fringe hung over one eye): the loose strands of culturalibre_hair_01 poked through the hat brim
                   shared=True, clothes=[('female_elegantsuit01:top', None, 'RiderF_Shirt_RedPlaid_col.jpg'),
                                         ('female_casualsuit01:bottom', None, 'RiderF_Pants_Jeans_col.jpg'),
                                         ('toigo_ankle_boots_female', [0.4, 0.25, 0.14]), ('fedora_cocked', [0.6, 0.5, 0.35])]),
    'Danny': dict(role='stablehand', place='ranch', sex='m', age=0.4, weight=0.45, muscle=0.6, height=0.57,
                  race=(0, 1, 0), skin='young_caucasian_male', hair=('short04', [0.4, 0.27, 0.16]), shared=True,   # short02's fringe was a hard cut-out edge; short03 hangs over one eye
                  clothes=[('elvs_crude_t-shirt_male', [0.4, 0.45, 0.36]), ('male_casualsuit02:bottom', None, 'RiderM_Pants_Jeans_col.jpg'),
                           ('toigo_ankle_boots_male', [0.3, 0.19, 0.11])]),
    # Joe: older and stockier than Ray, mixed heritage, close-cropped graying hair, so the two no longer look alike
    # (user: "Ray and Joe are very similar").
    'Joe': dict(role='stablehand', place='ranch', sex='m', age=0.66, weight=0.72, muscle=0.6, height=0.5,
                race=(0.0, 0.35, 0.65), skin='middleage_african_male', hair=('short01', [0.2, 0.19, 0.18]), shared=True,
                clothes=[('toigo_basic_tucked_t-shirt', [0.55, 0.3, 0.2]), ('cortu_cargo_pants', [0.3, 0.3, 0.24]),
                         ('toigo_ankle_boots_male', [0.24, 0.15, 0.09])]),
    'Addie': dict(role='stablehand', place='ranch', sex='f', age=0.38, weight=0.42, muscle=0.5, height=0.55,
                  race=(0, 1, 0), skin='toigo_light_skin_female_ginger', hair=('culturalibre_hair_05', [0.45, 0.2, 0.1]), shared=True,
                  clothes=[('joepal_crude_t-shirt_female', [0.45, 0.16, 0.18]), ('female_casualsuit01:bottom', None, 'RiderF_Pants_Jeans_col.jpg'),
                           ('toigo_ankle_boots_female', [0.3, 0.19, 0.11])]),
    'Caroline': dict(role='stablehand', place='ranch', sex='f', age=0.44, weight=0.44, muscle=0.5, height=0.54,
                     race=(1, 0, 0), skin='young_asian_female', hair=('toigo_blunt_bob', BLACK), shared=True,
                     clothes=[('toigo_basic_tucked_t-shirt', [0.5, 0.6, 0.7]), ('cortu_cargo_pants', [0.35, 0.37, 0.27]),
                              ('toigo_ankle_boots_female', [0.24, 0.15, 0.09])]),
}
TEX = os.path.join(PEOPLE, 'Art', 'Textures'); MODELS = os.path.join(PEOPLE, 'Art', 'Models')
os.makedirs(TEX, exist_ok=True); os.makedirs(MODELS, exist_ok=True)
pc.install_mpfb(MPFB_SRC, MHDATA)
done = {}


def tname(c, who, asset, rec=None):
    """Texture file stem. The first seven people keep their own files; later cast members share by asset and colour."""
    if not c.get('shared'):
        return f'{who}_{asset}' if who not in ('Hair', 'Skin') else f'{c["_name"]}_{who}'
    tag = '' if rec is None else '_' + ''.join(f'{int(round(v * 255)):02x}' for v in rec)
    return f'Cast_{who}_{asset}{tag}' if who in ('Hair', 'Skin') else f'Cast_{asset}{tag}'


def tex_out(rel, name, size, recolor=None, gray=False, alpha=False):
    im = Image.open(os.path.join(MHDATA, rel))
    im = im.convert('RGBA' if alpha else 'RGB')
    if max(im.size) > size: im = im.resize((size, size * im.size[1] // im.size[0]), Image.LANCZOS)
    a = np.asarray(im, np.float32) / 255
    if recolor is not None or gray:
        g = a[..., :3].mean(-1); m = g[g > 0.03].mean() if (g > 0.03).any() else 0.5
        sh = np.clip(g / max(m, 1e-3), 0, 1.6) if not gray else np.clip(0.8 * (g / max(m, 1e-3)) ** 0.3, 0, 1.1)
        a[..., :3] = sh[..., None] * (np.array(recolor, np.float32) if recolor is not None else 1.0)
    a = np.clip(a, 0, 1)
    out = Image.fromarray((a * 255).astype(np.uint8), 'RGBA' if alpha else 'RGB')
    fn = name + ('_col.png' if alpha else '_col.jpg')
    out.save(os.path.join(TEX, fn), quality=88)
    return fn


for name, c in CAST.items():
    if ONLY and name not in ONLY: continue
    c['_name'] = name
    bpy.ops.wm.read_factory_settings(use_empty=True)
    pc.enable_mpfb()
    from bl_ext.user_default.mpfb.services.humanservice import HumanService
    from bl_ext.user_default.mpfb.services.targetservice import TargetService
    F = c['sex'] == 'f'
    hi = HumanService._create_default_human_info_dict()
    ph = TargetService.get_default_macro_info_dict()
    ph.update(gender=0.0 if F else 1.0, age=c['age'], muscle=c['muscle'], weight=c['weight'], proportions=0.85,
              height=c['height'], race=dict(zip(('asian', 'caucasian', 'african'), c['race'])))
    hi.update(phenotype=ph, rig='game_engine', skin_mhmat=pc.asset_rel(MHDATA, c['skin'], 'mhmat'), skin_material_type='ENHANCED',
              eyes='eyes/high-poly/high-poly.mhclo', eyes_material_type='MAKESKIN',
              eyebrows='eyebrows/eyebrow001/eyebrow001.mhclo' if not F else 'eyebrows/eyebrow010/eyebrow010.mhclo',
              eyelashes='eyelashes/eyelashes01/eyelashes01.mhclo', alternative_materials={}, name=name, clothes=[])
    s = HumanService.get_default_deserialization_settings()
    s.update(override_skin_model='ENHANCED', override_rig='game_engine', subdiv_levels=0, material_instances='NEVER')
    body = HumanService.deserialize_from_dict(hi, s); arm = body.parent; arm.name = name
    # A relaxed, friendly resting face: MakeHuman's neutral mouth turns down at the corners and read as stern in
    # the game ("bad facial expressions", B302). A little of the corner-puller unit lifts the corners; it is baked
    # into the mesh with the other shape keys below. c['smile'] overrides the amount.
    units = os.path.join(MPFB_SRC, 'data', 'targets', 'expression', 'units',
                         max(zip(c['race'], ('asian', 'caucasian', 'african')))[1])
    for unit, w in (('mouth-corner-puller', c.get('smile', 0.32)), ('mouth-elevation', 0.08)):
        TargetService.load_target(body, os.path.join(units, unit + '.target.gz'), weight=w, name='rest_' + unit)
    items = [(c['hair'][0], None)] + [tuple(x) + (None,) * (3 - len(x)) for x in c['clothes']]
    items = [(x[0], x[1], x[2] if len(x) > 2 else None) for x in items]
    objs = {}
    for key, _, _ in items:
        asset = key.split(':')[0]
        objs[key] = HumanService.add_mhclo_asset(os.path.join(MHDATA, pc.asset_rel(MHDATA, asset)), body,
                                                 asset_type='Clothes', subdiv_levels=0, material_type='MAKESKIN')
    pc.bake_shape_keys(); pc.drop_helpers(body)
    # 'suit:top' / 'suit:bottom' keep only that half of a combined MakeHuman outfit (same split as the riders)
    waist_z = pc.bone_head_world(arm, 'spine_01').z + (0.02 if F else 0.0)
    for key in list(objs):
        if ':' not in key: continue
        part = key.split(':')[1]; src = objs[key]
        o = pc.split_copy(src, waist_z, keep_above=(part == 'top'), name=key.replace(':', '_'))
        o.data.materials.clear()
        for m in src.data.materials: o.data.materials.append(m)
        # the split copy keeps the source's Delete group (vertex groups live on the body, the mhclo link stays)
        objs[key] = (o, src)
    hide = set()
    for key, o in list(objs.items()):
        src = o
        if isinstance(o, tuple): o, src = o
        g = pc.delete_group(body, src)
        if g:
            gv = pc.group_verts(body, g)
            if ':' in key:
                top = key.endswith(':top')
                gv = {i for i in gv if ((body.matrix_world @ body.data.vertices[i].co).z > waist_z) == top}
            hide |= pc.covered(body, o, gv)
        if src is not o:
            bpy.data.objects.remove(src, do_unlink=True)
        objs[key] = o
    # Hats: hair under the crown is cut away, or it pokes through the hat (B644, Juan). A hair face is under the hat
    # when a ray from it, away from the middle of the head, meets the hat within 8 cm.
    hat = next((o for k, o in objs.items() if 'fedora' in k or 'hat' in k.split(':')[0]), None)
    hair_o = objs.get(c['hair'][0])
    if hat is not None and hair_o is not None:
        import bmesh
        centre = pc.bone_head_world(arm, 'head') + Vector((0, 0, 0.09))
        ht = pc._bvh(hat)
        bm = bmesh.new(); bm.from_mesh(hair_o.data); mwh = hair_o.matrix_world
        gone = []
        for f in bm.faces:
            q = mwh @ f.calc_center_median()
            d = q - centre
            if d.length < 1e-4: continue
            hit = ht.ray_cast(q - d.normalized() * 0.005, d.normalized(), 0.08)
            if hit[0] is not None: gone.append(f)
        n_all = len(bm.faces)
        bmesh.ops.delete(bm, geom=gone, context='FACES')
        bm.to_mesh(hair_o.data); bm.free()
        print(f'[hat] {name}: {len(gone)} of {n_all} hair faces under the hat removed')
    # waistbands hug the skin so tops cover them (before the hidden skin is deleted, or they snap onto the arms)
    for key, o in objs.items():
        if key.startswith(('cortu_cargo', 'toigo_wool', 'cortu_jeans')) or key.endswith(':bottom'):
            # 9 mm, not 2: closer, and the skin under a visible waistband fights through it (light patches)
            pc.tighten_above(o, body, pc.bone_head_world(arm, 'thigh_l').z + 0.01, gap=0.009)
    # Tall boots: breeches tuck into them ('over': trim the trouser legs inside the shaft), jeans go over them
    # ('under': cut the shaft off at the ankle so it cannot poke through the denim).
    tall = c.get('boots')
    if tall == 'over':
        bk = next(k for k in objs if 'boots' in k)
        pk = next(k for k in objs if k.endswith(':bottom') or 'pants' in k)
        boot, pants = objs[bk], objs[pk]
        if True:
            knee = pc.bone_head_world(arm, 'calf_l').z
            top = min(max((boot.matrix_world @ v.co).z for v in boot.data.vertices), knee - 0.05)
            # clean straight cut through the shaft (a plane, not whole faces, so the rim has no steps or notches)
            import bmesh
            bm = bmesh.new(); bm.from_mesh(boot.data); ibw = boot.matrix_world.inverted()
            co = ibw @ Vector((0, 0, top)); no = (ibw.to_3x3() @ Vector((0, 0, 1))).normalized()
            geom = list(bm.verts) + list(bm.edges) + list(bm.faces)
            bmesh.ops.bisect_plane(bm, geom=geom, plane_co=co, plane_no=no, clear_outer=True)
            bm.to_mesh(boot.data); bm.free()
            top = max((boot.matrix_world @ v.co).z for v in boot.data.vertices)   # real shaft rim after the cut
            # flare the top of the shaft a little off the leg (as dress boots do) so the breeches fit inside it
            tb = pc._bvh(body); ibw = boot.matrix_world.inverted()
            for v in boot.data.vertices:
                q = boot.matrix_world @ v.co
                if q.z < top - 0.09: continue
                loc, nrm, _, d = tb.find_nearest(q, 0.25)
                if loc is None: continue
                w = (q.z - (top - 0.09)) / 0.09
                want = 0.012 + 0.008 * w
                if d < want:
                    out = (q - loc); out.z = 0
                    if out.length < 1e-6: continue
                    q = loc + out.normalized() * want; q.z = (boot.matrix_world @ v.co).z
                    v.co = ibw @ q
            t = pc._bvh(body); mw = pants.matrix_world; iw = mw.inverted()
            for v in pants.data.vertices:
                q = mw @ v.co
                if q.z > top + 0.1: continue
                loc, nrm, _, d = t.find_nearest(q, 0.25)
                if loc is None: continue
                w = min(1.0, (top + 0.1 - q.z) / 0.1)   # blend from loose above the rim to skin-tight inside it
                v.co = iw @ q.lerp(loc + nrm * 0.003, w)
            pc._keep_faces(pants, pred_face=lambda fc: fc.z > top - 0.1)
    pc.delete_verts(body, hide)
    eyes = brows = lashes = None
    for o in bpy.data.objects:
        if o.type != 'MESH' or o == body or o in objs.values(): continue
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
    setm(body, f'M_{name}_Skin', {'base': tex_out(sk['diffuseTexture'], tname(c, 'Skin', c['skin']), 1024), 'smoothness': 0.38})
    ey = pc.mhmat_textures(MHDATA, 'eyes/materials/brown.mhmat')
    setm(eyes, 'M_NPC_Eyes', {'base': tex_out(ey['diffuseTexture'], 'NPC_Eyes', 512), 'smoothness': 0.85})
    setm(cornea, 'M_NPC_Cornea', {'base': None, 'color': [1, 1, 1, 0.06], 'transparent': True, 'smoothness': 0.96})
    for o, part in ((brows, 'Eyebrows'), (lashes, 'Eyelashes')):
        t = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, os.path.basename(os.path.dirname(o.data.name)) if False else
                              ('eyebrow010' if (part == 'Eyebrows' and F) else 'eyebrow001' if part == 'Eyebrows' else 'eyelashes01'), 'mhmat'))
        setm(o, f'M_NPC_{part}{"F" if F and part == "Eyebrows" else ""}', {'base': tex_out(t['diffuseTexture'], f'NPC_{part}{"F" if F and part == "Eyebrows" else ""}', 512, alpha=True),
                                    'alphaClip': 0.3, 'doubleSided': True, 'smoothness': 0.2})
    for i, (key, rec, tex) in enumerate(items):
        asset = key.split(':')[0]
        o = objs[key]; t = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, asset, 'mhmat'))
        hair = i == 0
        if hair:
            fn = tex_out(t['diffuseTexture'], tname(c, 'Hair', asset), 1024, gray=True, alpha=True)
            spec = {'base': fn, 'alphaClip': 0.4, 'doubleSided': True, 'smoothness': 0.35, 'color': c['hair'][1] + [1]}
            o.name = f'{name}_Hair'
        else:
            # tex: reuse a texture already in Art/Textures (e.g. the riders' plaid on the same shirt asset)
            fn = tex if tex else tex_out(t['diffuseTexture'], tname(c, name, asset, rec),
                                         1024 if asset.startswith(('male_', 'female_')) else 1024, recolor=rec)
            spec = {'base': fn, 'smoothness': 0.2}
            asset = key.replace(':', '_')
            o.name = f'{name}_{asset}'
        setm(o, f'M_{name}_{"Hair" if hair else asset}', spec)
    pc.limit_tris(body, 16000)
    for o in objs.values(): pc.limit_tris(o, 8000)
    pc.make_actions(arm, F)
    meshes = [body, eyes, cornea, brows, lashes] + list(objs.values())
    fbx = os.path.join(MODELS, f'Townsfolk_{name}.fbx')
    tris = pc.export_fbx(fbx, [arm] + meshes)
    done[name] = {'role': c['role'], 'place': c.get('place', 'town'), 'sex': 'female' if F else 'male', 'model': f'Townsfolk_{name}', 'materials': mats}
    print('RESULT', name, fbx, 'tris(before decimate)', tris)

DATA = os.path.join(PEOPLE, 'Data'); os.makedirs(DATA, exist_ok=True)
mp = os.path.join(DATA, 'people_manifest.json')
man = json.load(open(mp)) if os.path.exists(mp) else {}
man.setdefault('townsfolk', {}); man.setdefault('materials', {})
for n, d in done.items():
    man['materials'][d['model']] = d.pop('materials'); man['townsfolk'][n] = d
json.dump(man, open(mp, 'w'), indent=1)

# Natural iris and softer brows (B302); the raw MakeHuman eye texture has red irises.
import subprocess as _sp
_sp.run([sys.executable, '-I', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'fix_faces.py'), TEX], check=True)
_sp.run([sys.executable, '-I', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'recolor_suit_shirts.py'), TEX], check=True)
