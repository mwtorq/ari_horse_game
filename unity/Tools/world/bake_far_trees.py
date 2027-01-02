"""Far pictures of the trees, taken from the tree models as they are now (B2160).

Trees past the near distance are crossed cards with a picture on them. The pictures were a year of repaints away from the
models: leaves a meter long, lumpy crowns, and a bright copy painted over by hand, so a tree changed shape as you rode up
to it. This renders each kind again with the leaves it wears up close in each look and season, and keeps the average
color each far picture had, because those were set against stills of the game (the game lights a picture a second time).
  World/Art/Textures, Style/Resources/Style/Tex          world_impostor_atlas.png (everyday and bright)
  Rider/Resources/Seasons                                world_impostor_fall_atlas.png, world_impostor_spring_atlas.png
  World/Art/Models                                       Imp_<kind>.fbx: the crossed cards, fitted to the new pictures
The unused views from above stay as they are. Winter's leafy trees are drawn from the new outlines by
Tools/seasons/bare_trees.py far, which comes after this.
Run from unity/ whenever a tree model or a leaf sheet changes:  python3.11 -I Tools/world/bake_far_trees.py [kind ...] [look ...]   (a pine in the bright look needs the everyday look too)
"""
import math
import os
import sys

import bpy
import bmesh                                         # part of bpy: only found after it
import numpy as np
from mathutils import Vector
from PIL import Image, PngImagePlugin
from scipy import ndimage

RANCH, WORLD, SEASONS, BRIGHT = "Assets/Ranch/Art/", "Assets/World/Art/", "Assets/Rider/Resources/Seasons/", "Assets/Style/Resources/Style/Tex/"
# atlas tile: kind, model
PINES = (5, 6)
KINDS = {5: ("PineA", "PineA"), 6: ("PineB", "PineB"), 0: ("TreeA", "TreeA"), 1: ("TreeB", "TreeB"), 2: ("TreeC", "TreeC"), 3: ("TreeFarA", "TreeFarA"), 4: ("TreeFarB", "TreeFarB"), 7: ("AutumnA", "TreeFarA")}
GREEN, BROWN = (0.016, 0.034, 0.010), (0.05, 0.022, 0.008)
# look: atlas, leaf sheet of each kind (as Rider.Seasons gives them out), color of the crown's solid middle (dark: it is the shade between leaves)
RED, LATE, GOLD, BLOOM, LIME = (SEASONS + n + "_atlas.png" for n in ("leaf_fall_red", "leaf_fall_late", "world_leaf_autumn", "leaf_blossom", "leaf_spring"))
LOOKS = {
    "everyday": (WORLD + "Textures/world_impostor_atlas.png", lambda i: RANCH + "Textures/foliage_leaf_atlas.png", GREEN),
    "bright": (BRIGHT + "world_impostor_atlas.png", lambda i: BRIGHT + "foliage_leaf_atlas.png", GREEN),
    "fall": (SEASONS + "world_impostor_fall_atlas.png", lambda i: RED if i == 0 else LATE if i == 2 else GOLD, BROWN),
    "spring": (SEASONS + "world_impostor_spring_atlas.png", lambda i: BLOOM if i in (1, 4) else LIME, GREEN),
    "winter": (SEASONS + "world_impostor_winter_atlas.png", None, GREEN),            # only the pines; bare_trees.py draws the rest
}
NEEDLES = WORLD + "Textures/world_needle_atlas.png", BRIGHT + "world_needle_atlas.png"
T = 512
only = [a for a in sys.argv[1:] if a not in LOOKS]
looks = [a for a in sys.argv[1:] if a in LOOKS] or list(LOOKS)


def stage():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    sc.render.engine = 'CYCLES'
    sc.cycles.use_denoising = False
    sc.cycles.transparent_max_bounces = 48
    sc.cycles.max_bounces = 4
    sc.render.resolution_x = sc.render.resolution_y = T
    sc.render.film_transparent = True
    sc.render.image_settings.file_format = 'PNG'
    sc.render.image_settings.color_mode = 'RGBA'
    sc.view_settings.view_transform = 'Standard'
    world = bpy.data.worlds.new("w")
    sc.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs[1].default_value = 6.0
    sun = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
    sun.data.energy = 3.0
    sun.rotation_euler = (math.radians(35), 0, math.radians(30))
    sc.collection.objects.link(sun)
    return sc


def dress(mat, picture, tint, mark):
    """Plain surface from a picture or a color; mark "flat" shows the picture with no light on it, a number a plain glow to tell bark from leaves."""
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    out, b = nt.nodes.new("ShaderNodeOutputMaterial"), nt.nodes.new("ShaderNodeBsdfPrincipled")
    nt.links.new(b.outputs[0], out.inputs[0])
    b.inputs["Roughness"].default_value = 0.95
    b.inputs["Base Color"].default_value = (*(tint or (0, 0, 0)), 1)
    if picture:
        t = nt.nodes.new("ShaderNodeTexImage")
        t.image = bpy.data.images.load(os.path.abspath(picture), check_existing=True)
        if mark is None:
            nt.links.new(t.outputs["Color"], b.inputs["Base Color"])
        if "atlas" in picture:
            cut = nt.nodes.new("ShaderNodeMath")
            cut.operation = 'GREATER_THAN'
            cut.inputs[1].default_value = 0.4
            nt.links.new(t.outputs["Alpha"], cut.inputs[0])
            nt.links.new(cut.outputs[0], b.inputs["Alpha"])
    if mark == "flat":
        b.inputs["Base Color"].default_value = (0, 0, 0, 1)
        b.inputs["Specular IOR Level"].default_value = 0
        b.inputs["Emission Strength"].default_value = 1
        if picture:
            nt.links.new(t.outputs["Color"], b.inputs["Emission Color"])
        else:
            b.inputs["Emission Color"].default_value = (*tint, 1)
    elif mark is not None:
        b.inputs["Base Color"].default_value = (0, 0, 0, 1)
        b.inputs["Specular IOR Level"].default_value = 0
        b.inputs["Emission Color"].default_value = (1, 1, 1, 1)
        b.inputs["Emission Strength"].default_value = mark


def shot(sc, samples, path):
    sc.cycles.samples = samples
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)
    return np.asarray(Image.open(path).convert("RGBA"), np.float32)


def card(name, i, s, hgt):
    """Two crossed cards with up-facing normals, one shared material."""
    bpy.ops.wm.read_factory_settings(use_empty=True)
    c, r = i % 4, i // 4
    u0, u1, v1, v0 = c / 4 + 0.002, (c + 1) / 4 - 0.002, 1 - r / 4 - 0.002, 1 - (r + 1) / 4 + 0.002
    verts, faces, uvs = [], [], []
    for k in range(2):
        d = Vector((math.cos(k * math.pi / 2), math.sin(k * math.pi / 2), 0)) * (s / 2)
        b = len(verts)
        verts += [tuple(p) for p in (-d, d, d + Vector((0, 0, s)), -d + Vector((0, 0, s)))]
        faces.append((b, b + 1, b + 2, b + 3))
        uvs += [(u0, v0), (u1, v0), (u1, v1), (u0, v1)]
    me = bpy.data.meshes.new("Imp_" + name)
    me.from_pydata(verts, [], faces)
    layer = me.uv_layers.new(name="UVMap")
    for k, uv in enumerate(uvs):
        layer.data[k].uv = uv
    for p in me.polygons:
        p.use_smooth = True
    me.normals_split_custom_set([(0, 0, 1)] * 8)
    me.materials.append(bpy.data.materials.new("impostor"))
    ob = bpy.data.objects.new("Imp_" + name, me)
    bpy.context.scene.collection.objects.link(ob)
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.abspath(WORLD + "Models/Imp_" + name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='OFF', use_mesh_modifiers=False,
                             path_mode='STRIP', embed_textures=False, add_leaf_bones=False)


sheets = {k: np.asarray(Image.open(v[0]).convert("RGBA"), np.float32).copy() for k, v in LOOKS.items()}
for i, (name, model) in KINDS.items():
    if only and name not in only:
        continue
    sc = stage()
    bpy.ops.import_scene.fbx(filepath=os.path.abspath((WORLD if i in PINES else RANCH) + "Models/" + model + ".fbx"))
    obs = [o for o in bpy.context.selected_objects if o.type == 'MESH']
    if i not in PINES:
        # A leaf card seen nearly edge on is a long green blade sticking out of the crown. The game thins such cards out up
        # close (Ranch/Leaf EdgeOn); the far picture leaves them out the same way (B2221).
        for o in obs:
            turn = o.matrix_world.to_3x3().inverted().transposed()
            leafy = [k for k, m in enumerate(o.data.materials) if not m.name.startswith("bark") and "core" not in m.name]
            bm = bmesh.new()
            bm.from_mesh(o.data)
            gone = [f for f in bm.faces if f.material_index in leafy and abs((turn @ f.normal).normalized().y) < 0.32]
            bmesh.ops.delete(bm, geom=gone, context='FACES')
            bm.to_mesh(o.data)
            bm.free()
            print("edge-on leaf cards left out:", len(gone), "of", len(o.data.polygons) + len(gone), flush=True)
    pts = np.array([(o.matrix_world @ v.co)[:] for o in obs for v in o.data.vertices])
    top = pts[:, 2].max()
    s = max(2 * np.abs(pts[:, 0]).max(), top) * 1.02                     # the card stands on the ground and holds the whole crown
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    sc.collection.objects.link(cam)
    sc.camera = cam
    cam.data.type = 'ORTHO'
    cam.data.ortho_scale = s
    cam.data.clip_end = 300
    cam.location = (0, -60, s / 2)
    cam.rotation_euler = (math.radians(90), 0, 0)
    mats = {m.name.split(".")[0]: m for o in obs for m in o.data.materials}
    for look, (path, leaves, core) in LOOKS.items():
        pine = i in PINES
        if look not in looks:
            continue
        if pine:
            core = GREEN
            leaves = lambda _, sheet=NEEDLES[look == "bright"]: sheet
        elif leaves is None:
            continue
        got = {}
        for mark, samples in ((None, 32), ("flat", 24), ("bark", 4)):
            for n, m in mats.items():
                tree = n.startswith("bark")
                how = (1.0 if tree else 0.0) if mark == "bark" else mark
                if tree:
                    dress(m, None if mark == "bark" else RANCH + "Textures/tree02_bark_diff.jpg", None, how)
                elif "core" in n:
                    dress(m, None, core, how)
                else:
                    dress(m, leaves(i), None, how)
            got[mark] = shot(sc, samples, "/tmp/far_%d_%s.png" % (os.getpid(), mark))
        lit, pic, bark = got[None], got["flat"], got["bark"][..., 0] > 110
        y, x = i // 4 * T, i % 4 * T
        tile = sheets[look][y:y + T, x:x + T]
        solid, was = pic[..., 3] > 110, tile[..., 3] > 110
        low = np.arange(T)[:, None] > T * 0.70
        aim = tile[was & ~low][:, :3].mean(0)
        if pine and look == "bright":                                        # the everyday far pines set how dark a far pine is against its needles
            (near_e, near_b) = (np.asarray(Image.open(n).convert("RGBA"), np.float32) for n in NEEDLES)
            aim = pine_aim * near_b[near_b[..., 3] > 110][:, :3].mean(0) / near_e[near_e[..., 3] > 110][:, :3].mean(0)
        elif pine and look == "everyday":
            pine_aim = aim
        elif look == "spring":                                               # as dark against its spring leaves as the everyday far tree is against its own
            mean = lambda f: (lambda q: q[q[..., 3] > 110][:, :3].mean(0))(np.asarray(Image.open(f).convert("RGBA"), np.float32))
            day = sheets["everyday"][y:y + T, x:x + T]
            aim = mean(leaves(i)) * day[(day[..., 3] > 110) & ~low][:, :3].mean() / mean(LOOKS["everyday"][1](i)).mean()
            if leaves(i) == BLOOM:                                           # petals let light through and stand on the outside: a far tree in flower drew as brown as a dead one (build 3769)
                aim = aim * (1.34, 1.28, 1.36) * (0.88 if i == 4 else 1.0)
        elif look == "bright":                                               # near and far leaves go through the same shader here, so the same color
            sheet = np.asarray(Image.open(leaves(i)).convert("RGBA"), np.float32)
            aim = sheet[sheet[..., 3] > 110][:, :3].mean(0)
        if look == "fall" and i == 3:                                          # rust: the gold leaves times Seasons.RustTint
            gold = sheets[look][T:2 * T, 0:T]
            aim = gold[gold[..., 3] > 110][:, :3].mean(0) * (0.95, 0.72, 0.58)
        leaf = solid & ~bark
        rgb = pic[..., :3].copy()
        # light the crown as one round mass, as the game does up close, with only a hint of each leaf card's own slant
        lum = np.array([.3, .59, .11], np.float32)
        shade = np.where(solid, (lit[..., :3] @ lum + 6) / (rgb @ lum + 6), 0)
        mass = ndimage.gaussian_filter(shade, 8) / np.maximum(ndimage.gaussian_filter(solid.astype(np.float32), 8), .02)
        shade = mass * np.clip(shade / np.maximum(mass, .05), .2, 3) ** (0.85 if pine else 0.4)          # a pine is its boughs, one dark under the next
        rgb *= (shade / shade[leaf].mean())[..., None]
        for _ in range(3):
            rgb[leaf] = np.clip(rgb[leaf] * (aim / rgb[leaf].mean(0)), 0, 250)
        rgb[solid & bark] *= (np.array([92, 80, 68]) if look == "bright" else np.array([114, 104, 94])) / rgb[solid & bark & low].mean(0)
        near = ndimage.distance_transform_edt(~solid, return_distances=False, return_indices=True)
        soft = np.dstack([ndimage.gaussian_filter(np.where(solid, rgb[..., k], aim[k]), 3) for k in range(3)])
        rgb[~solid] = soft[near[0][~solid], near[1][~solid]]
        tile[..., :3], tile[..., 3] = rgb, pic[..., 3]
        print("RESULT", look, name, "cover %.2f (was %.2f)" % (solid.mean(), was.mean()), "mean", aim.round(), flush=True)
    card(name, i, s, top)
for look, (path, _, _) in LOOKS.items():
    note = PngImagePlugin.PngInfo()
    for key, value in Image.open(path).text.items():
        note.add_text(key, value)
    Image.fromarray(np.clip(sheets[look] + .5, 0, 255).astype(np.uint8), "RGBA").save(path, pnginfo=note, optimize=True)
