"""Shrubs that grow against the houses of Willowmere (B1984): the houses stood on bare lawn with nothing at their feet.

Run from unity/ (Blender's bpy module):
  python -I Tools/world/build_yard_shrubs.py Assets/World/Art [--blend out.blend]
Writes Models/Town/YardShrubA.fbx, a round evergreen about 1.1 m high, and YardShrubB.fbx, a low spreading one about
1.9 m wide. A dark heart (t_shrubcore) is covered with sprays of leaves (t_shrubleaf, the vineyard's cut-out leaf
sheet, vine_leaf_atlas.png, which is already in the game); the leaves take the light of the round shrub, not of each
flat card.
"""
import math, os, random, sys
import bpy, bmesh
from mathutils import Matrix, Vector, noise

ART = sys.argv[1]


def shrub(name, lobes, cards, size, seed):
    rnd = random.Random(seed)
    bm = bmesh.new()
    uv = bm.loops.layers.uv.new("UVMap")
    soft = bm.verts.layers.float_vector.new("soft")  # each vertex's normal: out from the middle of its lobe
    for (cx, cy, cz), (rx, ry, rz) in lobes:        # the heart, a little inside the leaves and down into the ground
        vs = bmesh.ops.create_icosphere(bm, subdivisions=2, radius=1.0)["verts"]
        for v in vs:
            n = v.co.normalized()
            k = 0.76 + 0.14 * noise.noise(n * 2.3 + Vector((seed, cx * 3, 0)))
            v.co = Vector((cx + n.x * rx * k, cy + n.y * ry * k, max(cz + n.z * rz * k, -0.06)))
            v[soft] = (n + Vector((0, 0, 0.35))).normalized()
    area = sum(rx * ry + rx * rz + ry * rz for _, (rx, ry, rz) in lobes)
    for (cx, cy, cz), (rx, ry, rz) in lobes:
        n_ = round(cards * (rx * ry + rx * rz + ry * rz) / area)
        for k in range(n_):
            h = 1 - 2 * (k + 0.5) / n_              # evenly round the lobe, then shaken
            a = k * 2.39996 + rnd.uniform(-0.3, 0.3)
            s = math.sqrt(max(0.0, 1 - h * h))
            n = Vector((math.cos(a) * s, math.sin(a) * s, h))
            at = Vector((cx + n.x * rx * rnd.uniform(0.84, 1.04), cy + n.y * ry * rnd.uniform(0.84, 1.04), cz + n.z * rz * rnd.uniform(0.84, 1.04)))
            if at.z < 0.07:
                continue
            inside = any(((at.x - c[0]) / r[0]) ** 2 + ((at.y - c[1]) / r[1]) ** 2 + ((at.z - c[2]) / r[2]) ** 2 < 0.6 for c, r in lobes)
            if inside:
                continue
            face = (n + Vector((rnd.uniform(-0.5, 0.5), rnd.uniform(-0.5, 0.5), rnd.uniform(0.0, 0.8)))).normalized()
            M = Matrix.Translation(at) @ face.to_track_quat('Z', 'Y').to_matrix().to_4x4() @ Matrix.Rotation(rnd.uniform(0, 6.283), 4, 'Z')
            w = size * rnd.uniform(0.8, 1.25) / 2
            vs = [bm.verts.new(M @ Vector(c)) for c in ((-w, -w, 0), (w, -w, 0), (w, w, 0), (-w, w, 0))]
            for v in vs:
                v.co.z = max(v.co.z, 0.01)
                v[soft] = (n * 0.8 + face * 0.35 + Vector((0, 0, 0.35))).normalized()
            f = bm.faces.new(vs)
            f.material_index = 1
            ux, uy = rnd.randrange(2) * 0.5, rnd.randrange(2) * 0.5      # one spray of the 2 x 2 sheet
            for l, (x, y) in zip(f.loops, ((0, 0), (1, 0), (1, 1), (0, 1))):
                l[uv].uv = (ux + 0.5 * x, uy + 0.5 * y)
    for f in bm.faces:
        f.smooth = True
    order = [v[soft].copy() for v in bm.verts]
    bm.verts.layers.float_vector.remove(soft)
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    for mat in ("t_shrubcore", "t_shrubleaf"):
        me.materials.append(bpy.data.materials.get(mat) or bpy.data.materials.new(mat))
    me.normals_split_custom_set([order[l.vertex_index] for l in me.loops])
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    print("RESULT", name, len(me.polygons), "faces", [round(c, 2) for c in ob.dimensions])
    return ob


bpy.ops.wm.read_factory_settings(use_empty=True)
made = [shrub("YardShrubA", [((0, 0, 0.5), (0.58, 0.56, 0.56)), ((0.18, -0.1, 0.34), (0.5, 0.5, 0.36))], 215, 0.4, 7),
        shrub("YardShrubB", [((-0.5, 0.03, 0.34), (0.5, 0.44, 0.4)), ((0.06, -0.05, 0.4), (0.52, 0.46, 0.46)), ((0.58, 0.04, 0.3), (0.44, 0.4, 0.35))], 280, 0.36, 11)]
for ob in made:
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.export_scene.fbx(filepath=os.path.join(ART, "Models", "Town", ob.name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
if "--blend" in sys.argv:
    bpy.ops.wm.save_as_mainfile(filepath=sys.argv[sys.argv.index("--blend") + 1])
