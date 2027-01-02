"""Builds the barn's tack room and food room fittings, the wheelbarrow and manure heap, stall muck, and the stall
auto-care machine (backlog B260-B266; older asks B37, B48, B53, B72, D4). Exports to Assets/Ranch/Art/Models:

  BarnRooms.fbx       objects in the barn's own frame: BarnRoomsSolid (racks, bins, shelves: gets a
                      mesh collider) and BarnRoomsDetail (saddles, bridles, blankets, cans, straps; no collider).
                      Includes the hose reel on the back wall of the aisle and the manure heap behind the lean-to.
                      HayBale_0 .. HayBale_31: the food room's 32 stacked bales, one object each (B571).
  LeanToDoor.fbx      the lean-to door leaf, hinge at the origin, closed leaf running along +x.
  Wheelbarrow.fbx     origin on the ground under the tray, wheel toward -y (Unity +z), handles toward +y.
  WheelbarrowMuck.fbx the load in the tray, same frame as the wheelbarrow (scaled by the game as it fills).
  StallMuck.fbx       droppings and soiled bedding, origin on the stall bedding.
  AutoCare.fbx        the machine in the food room (barn frame): feed hopper with auger, water tank, control box.
  AutoCareStall.fbx   one stall's feeder pan and drinking bowl; x = 0 is the stall's outer wall, the unit stands at -x.

Run: python3 -I build_barnrooms.py -- <polyhaven_dir> <PaintHorse.fbx> <unity_art_dir>        (bpy 4.2 wheel)
  <polyhaven_dir> holds the 1k glTF downloads (Barrel_02, metal_trash_can, wooden_crate_02, steel_frame_shelves_01,
  leather_cleaner_can, metal_jug, wooden_bucket_02, wooden_stool_01, rusted_spade_01, power_box_01,
  garden_hose_wall_mounted_01) and tex/ the 1k textures (brown_leather, brown_mud_02, green_metal_rust,
  hessian_230, poly_wool_herringbone), all CC0 from polyhaven.com.
  The saddles on the racks are the paint horse's own saddle (henrysteve973, CC BY 4.0), its girth loop cut away.
Material names are the contract with materials.json (RanchSceneBuilder assigns URP materials by name).
Barn frame: x right (lean-to at +x), y back, z up; barn floor at 0.2, lean-to floor at 0.12 (see barn_leanto.json).
"""
import bpy, bmesh, json, math, os, random, sys
from mathutils import Vector, Matrix
from PIL import Image

argv = sys.argv[sys.argv.index("--") + 1:]
SRC, HORSE, ART = argv[0], argv[1], argv[2]
MODELS, TEX = os.path.join(ART, "Models"), os.path.join(ART, "Textures")
LEAN = json.load(open(os.path.join(ART, "..", "Data", "barn_leanto.json")))
rng = random.Random(260)

LX0, LX1 = LEAN["x"]
LY0, LY1 = LEAN["y"]
LT, LFL, LPY = LEAN["wall"], LEAN["floor"], LEAN["partition"]
DOORX, DOORH = LEAN["door"][0], LEAN["doorHalf"]
IN_X0, IN_X1 = LX0 + 0.027, LX1 - LT - 0.025          # inside faces of the linings
IN_Y0, IN_Y1 = LY0 + LT + 0.025, LY1 - LT - 0.025


def reset():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def mat(name):
    return bpy.data.materials.get(name) or bpy.data.materials.new(name)


def link(ob):
    bpy.context.scene.collection.objects.link(ob)
    return ob


def from_bm(name, bm, material):
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(material))
    return link(bpy.data.objects.new(name, me))


def box(name, material, c, size, rz=0.0, ry=0.0, rx=0.0, bevel=0.0, uv=1.0):
    bm = bmesh.new()
    r = bmesh.ops.create_cube(bm, size=1.0)
    m = (Matrix.Translation(Vector(c)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(ry, 4, 'Y') @
         Matrix.Rotation(rx, 4, 'X') @ Matrix.Diagonal((*size, 1)))
    bmesh.ops.transform(bm, matrix=m, verts=r["verts"])
    if bevel > 0:
        bmesh.ops.bevel(bm, geom=list(bm.edges), offset=bevel, segments=2, affect='EDGES')
    ob = from_bm(name, bm, material)
    box_uv(ob, uv)
    return ob


def beam(name, material, a, b, w, h, uv=1.0):
    a, b = Vector(a), Vector(b)
    d = b - a
    rz = math.atan2(d.y, d.x)
    ry = -math.atan2(d.z, math.hypot(d.x, d.y))
    return box(name, material, (a + b) / 2, (d.length, w, h), rz=rz, ry=ry, uv=uv)


def cyl(name, material, c, r0, r1, depth, sides=16, rx=0.0, ry=0.0, rz=0.0, cap=True):
    bm = bmesh.new()
    res = bmesh.ops.create_cone(bm, cap_ends=cap, segments=sides, radius1=r0, radius2=r1, depth=depth)
    m = Matrix.Translation(Vector(c)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(ry, 4, 'Y') @ Matrix.Rotation(rx, 4, 'X')
    bmesh.ops.transform(bm, matrix=m, verts=res["verts"])
    ob = from_bm(name, bm, material)
    box_uv(ob, 0.5)
    smooth(ob)
    return ob


def box_uv(ob, tile):
    me = ob.data
    uv = me.uv_layers.get("UVMap") or me.uv_layers.new(name="UVMap")
    for p in me.polygons:
        n = p.normal
        for li in p.loop_indices:
            co = ob.matrix_world @ me.vertices[me.loops[li].vertex_index].co
            if abs(n.z) >= max(abs(n.x), abs(n.y)):
                u, v = co.x, co.y
            elif abs(n.x) > abs(n.y):
                u, v = co.y, co.z
            else:
                u, v = co.x, co.z
            uv.data[li].uv = (u / tile, v / tile)


def smooth(ob):
    for p in ob.data.polygons:
        p.use_smooth = True


def tube(name, material, pts, radius, closed=False):
    cu = bpy.data.curves.new(name, 'CURVE')
    cu.dimensions = '3D'
    cu.bevel_depth = radius
    cu.bevel_resolution = 2
    cu.resolution_u = 6
    sp = cu.splines.new('BEZIER')
    sp.bezier_points.add(len(pts) - 1)
    for bp, p in zip(sp.bezier_points, pts):
        bp.co = Vector(p)
        bp.handle_left_type = bp.handle_right_type = 'AUTO'
    sp.use_cyclic_u = closed
    ob = link(bpy.data.objects.new(name, cu))
    ob.data.materials.append(mat(material))
    return to_mesh(ob)


def strap(name, material, pts, width, thick=0.004, normal=(1, 0, 0)):
    """A flat leather strap through the points, its face turned toward `normal`."""
    cu = bpy.data.curves.new(name, 'CURVE')
    cu.dimensions = '3D'
    cu.extrude = width / 2
    cu.bevel_depth = thick / 2
    cu.resolution_u = 6
    cu.twist_mode = 'MINIMUM'
    sp = cu.splines.new('BEZIER')
    sp.bezier_points.add(len(pts) - 1)
    for bp, p in zip(sp.bezier_points, pts):
        bp.co = Vector(p)
        bp.handle_left_type = bp.handle_right_type = 'AUTO'
    ob = link(bpy.data.objects.new(name, cu))
    ob.data.materials.append(mat(material))
    return to_mesh(ob)


def to_mesh(ob):
    bpy.ops.object.select_all(action='DESELECT')
    bpy.context.view_layer.objects.active = ob
    ob.select_set(True)
    bpy.ops.object.convert(target='MESH')
    ob = bpy.context.view_layer.objects.active
    ob.select_set(False)
    if not ob.data.uv_layers:
        box_uv(ob, 0.3)
    smooth(ob)
    return ob


def torus(name, material, c, R, r, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_torus_add(major_radius=R, minor_radius=r, location=c, rotation=rot,
                                     major_segments=16, minor_segments=6)
    ob = bpy.context.view_layer.objects.active
    ob.name = name
    ob.data.materials.append(mat(material))
    box_uv(ob, 0.2)
    smooth(ob)
    return ob


def apply(ob):
    bpy.ops.object.select_all(action='DESELECT')
    bpy.context.view_layer.objects.active = ob
    ob.select_set(True)
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.select_set(False)


def bounds(ob):
    vs = [ob.matrix_world @ v.co for v in ob.data.vertices]
    return (Vector([min(v[i] for v in vs) for i in range(3)]), Vector([max(v[i] for v in vs) for i in range(3)]))


def gltf(asset, material, max_tris=4000, height=None):
    """A Poly Haven glTF joined into one mesh, centered on its base at the origin, optionally scaled to a height."""
    before = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=os.path.join(SRC, asset, asset + ".gltf"))
    new = [o for o in bpy.data.objects if o not in before]
    meshes = [o for o in new if o.type == 'MESH']
    for o in new:
        if o.type != 'MESH':
            bpy.data.objects.remove(o, do_unlink=True)
    bpy.ops.object.select_all(action='DESELECT')
    for o in meshes:
        o.select_set(True)
    bpy.context.view_layer.objects.active = meshes[0]
    if len(meshes) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    ob.data.materials.clear()
    ob.data.materials.append(mat(material))
    tris = sum(len(p.vertices) - 2 for p in ob.data.polygons)
    if tris > max_tris:
        d = ob.modifiers.new("dec", 'DECIMATE')
        d.ratio = max_tris / tris
        bpy.ops.object.modifier_apply(modifier="dec")
    lo, hi = bounds(ob)
    s = height / (hi.z - lo.z) if height else 1.0
    for v in ob.data.vertices:
        v.co = (v.co - Vector(((lo.x + hi.x) / 2, (lo.y + hi.y) / 2, lo.z))) * s
    ob.select_set(False)
    return ob


def place(ob, at, rz=0.0):
    ob.location = Vector(at)
    ob.rotation_euler = (0, 0, rz)
    apply(ob)
    return ob


def copy(ob, at, rz=0.0):
    c = ob.copy()
    c.data = ob.data.copy()
    link(c)
    return place(c, at, rz)


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = name
    ob.data.name = name
    return ob


def export(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    tris = 0
    for o in objs:
        o.data.calc_loop_triangles()
        tris += len(o.data.loop_triangles)
    print("RESULT export", name, "tris", tris)


def lump(name, material, c, size, noise=0.15, subdiv=2, seed=0):
    """A soft irregular lump (sack, heap, dropping): a subdivided cube pushed toward a sphere, then roughened."""
    r = random.Random(seed)
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.subdivide_edges(bm, edges=list(bm.edges), cuts=subdiv, use_grid_fill=True)
    for v in bm.verts:
        d = v.co.normalized()
        v.co = v.co.lerp(d * 0.62, 0.65)
        v.co *= 1.0 + r.uniform(-noise, noise)
    for v in bm.verts:
        v.co = Vector((v.co.x * size[0], v.co.y * size[1], v.co.z * size[2])) + Vector(c)
    ob = from_bm(name, bm, material)
    box_uv(ob, 0.4)
    smooth(ob)
    return ob


# ====================================================================== tack room
def saddle_mesh():
    """The paint horse's Western saddle in its bind pose, girth loop below the flaps cut away; returns it with the
    seat's underside at the origin and the pommel facing +x (out from the wall it hangs on)."""
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=HORSE)
    new = [o for o in bpy.data.objects if o not in before]
    sad = None
    for o in new:
        if o.type == 'MESH' and [m.name for m in o.data.materials] == ["horse_tack"]:
            if sad is None or len(o.data.vertices) > len(sad.data.vertices):
                sad = o
    sad.parent = None
    sad.modifiers.clear()
    for o in new:
        if o is not sad:
            bpy.data.objects.remove(o, do_unlink=True)
    sad.matrix_world = sad.matrix_world.copy()
    apply(sad)
    while len(sad.data.uv_layers) > 1:
        sad.data.uv_layers.remove(sad.data.uv_layers[-1])
    lo, hi = bounds(sad)
    cut = hi.z - 0.62
    bm = bmesh.new()
    bm.from_mesh(sad.data)
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.co.z < cut], context='VERTS')
    bm.to_mesh(sad.data)
    bm.free()
    # The underside of the seat along the spine: the lowest point near the middle.
    vs = [v.co for v in sad.data.vertices]
    cx = sum(v.x for v in vs) / len(vs)
    cy = sum(v.y for v in vs) / len(vs)
    mid = [v for v in vs if abs(v.x - cx) < 0.05 and abs(v.y - cy) < 0.12]
    seat = min(v.z for v in mid) if mid else lo.z
    for v in sad.data.vertices:
        v.co = Matrix.Rotation(math.pi / 2, 3, 'Z') @ (v.co - Vector((cx, cy, seat)))
    sad.name = "Saddle"
    smooth(sad)
    return sad


def saddle_rack(at_y, z, objs_solid):
    """A wall-mounted wooden saddle rack: a back board, two arms and a rounded top bar the saddle sits on."""
    x0 = IN_X0
    objs_solid.append(box("RackBoard", "porch_wood", (x0 + 0.015, at_y, z - 0.05), (0.03, 0.42, 0.34), bevel=0.006, uv=1.5))
    for dy in (-0.15, 0.15):
        objs_solid.append(beam("RackArm", "porch_wood", (x0 + 0.03, at_y + dy, z - 0.2), (x0 + 0.87, at_y + dy * 0.6, z - 0.03), 0.04, 0.05, uv=1.5))
    objs_solid.append(cyl("RackBar", "porch_wood", (x0 + 0.51, at_y, z - 0.01), 0.05, 0.05, 0.87, sides=10, ry=math.pi / 2))
    objs_solid.append(box("RackRidge", "porch_wood", (x0 + 0.51, at_y, z - 0.035), (0.87, 0.2, 0.05), bevel=0.012, uv=1.5))


def bridle(x, y, z, face_y, objs):
    """A bridle worn by a horse's head on a wall board (Tools/world/build_bridle_bust.py): bare bridles with a loop of
    reins hanging below read as rude (B1727). z is the poll; the room is on the face_y side of the partition."""
    s = -1 if face_y < 0 else 1
    bust = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "world", "bridle_bust.json")))
    objs.append(box("BridleBoard", "porch_wood", (x, y + s * 0.015, z - 0.3), (0.36, 0.03, 0.6), bevel=0.006, uv=1.5))
    for part, material in (("head", "br_hessian"), ("eye", "metal_dark"), ("bridle", "br_leather"), ("bit", "trough_rim")):
        v, t = bust[part]["v"], bust[part]["t"]
        me = bpy.data.meshes.new("Bridle")
        me.from_pydata([(x + s * v[k], y + s * (0.03 + v[k + 1]), z - 0.3 + v[k + 2]) for k in range(0, len(v), 3)], [], [t[k:k + 3] for k in range(0, len(t), 3)])
        uv = me.uv_layers.new(name="UVMap")
        for l in me.loops:
            c = me.vertices[l.vertex_index].co
            uv.data[l.index].uv = ((c.x + c.y) * 1.5, c.z * 1.5)
        me.materials.append(mat(material))
        me.shade_smooth()
        o = bpy.data.objects.new("Bridle", me)
        bpy.context.scene.collection.objects.link(o)
        objs.append(o)


def blanket(name, material, x, y0, y1, z, thick=0.012, hang=0.55):
    """A folded blanket over a bar: a cloth sheet over the top and hanging down both sides, with soft folds."""
    bm = bmesh.new()
    nu, nv = 14, 22
    r = random.Random(hash(name) & 0xffff)
    rows = []
    for j in range(nv + 1):
        t = j / nv                                     # across the bar: -hang .. over the bar .. -hang
        a = (t - 0.5) * 2.0
        if abs(a) < 0.18:
            ang = a / 0.18 * math.pi / 2
            px, pz = math.sin(ang) * 0.045, z + math.cos(ang) * 0.045
        else:
            k = (abs(a) - 0.18) / 0.82
            px = math.copysign(0.045 + 0.02 * k, a)
            pz = z - k * hang
        row = []
        for i in range(nu + 1):
            u = i / nu
            py = y0 + (y1 - y0) * u
            fold = 0.012 * math.sin(u * math.pi * 3 + j * 0.2) * min(1.0, abs(a) * 2)
            row.append(bm.verts.new((x + px + math.copysign(fold, a if a else 1), py, pz + r.uniform(-0.002, 0.002))))
        rows.append(row)
    for j in range(nv):
        for i in range(nu):
            bm.faces.new((rows[j][i], rows[j][i + 1], rows[j + 1][i + 1], rows[j + 1][i]))
    ob = from_bm(name, bm, material)
    sol = ob.modifiers.new("s", 'SOLIDIFY')
    sol.thickness = thick
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.modifier_apply(modifier="s")
    box_uv(ob, 0.6)
    smooth(ob)
    return ob


def shelf_levels(ob):
    """Heights of the shelf boards: big upward-facing faces."""
    zs = {}
    for p in ob.data.polygons:
        if p.normal.z > 0.95 and p.area > 0.004:
            k = round((ob.matrix_world @ p.center).z, 2)
            zs[k] = zs.get(k, 0) + p.area
    return sorted(k for k, a in zs.items() if a > 0.05)


reset()
solid, detail = [], []
# --- tack room (front, y IN_Y0 .. partition) -------------------------------------------------------------
sad = saddle_mesh()
for i, ry in enumerate((-5.1, -3.65, -2.2)):
    z = LFL + 1.12
    saddle_rack(ry, z, solid)
    # The saddle is 0.96 m long: on the old 0.56 m rack its back end reached 27 cm into the barn wall (B1939).
    s = copy(sad, (IN_X0 + 0.63, ry, z + 0.02), 0.0)
    detail.append(s)
bpy.data.objects.remove(sad, do_unlink=True)
# bridle holders on the partition, facing the tack room, either side of its doorway
for x in (LX0 + 0.55, LX0 + 1.05, LX0 + 1.55, DOORX + 1.0, DOORX + 1.5):
    bridle(x, LPY - 0.03, LFL + 1.78, -1, detail)
# halter and lead rope on a hook by the door
hx, hy = DOORX + 1.15, IN_Y0
detail.append(box("Hook", "metal_dark", (hx, hy + 0.04, LFL + 1.7), (0.02, 0.08, 0.02)))
detail.append(tube("Halter", "br_leather", [(hx - 0.08, hy + 0.06, LFL + 1.7), (hx - 0.1, hy + 0.08, LFL + 1.35),
                                             (hx, hy + 0.1, LFL + 1.2), (hx + 0.1, hy + 0.08, LFL + 1.35),
                                             (hx + 0.08, hy + 0.06, LFL + 1.7)], 0.008))
detail.append(tube("Lead", "wash_rope", [(hx, hy + 0.06, LFL + 1.68), (hx + 0.12, hy + 0.1, LFL + 1.1), (hx + 0.2, hy + 0.12, LFL + 0.7),
                                          (hx + 0.24, hy + 0.12, LFL + 1.05), (hx + 0.02, hy + 0.07, LFL + 1.66)], 0.008))
# blanket bar on the outer wall with two folded blankets
bx = IN_X1 - 0.12
for dy in (-0.75, 0.75):
    solid.append(beam("BarArm", "porch_wood", (IN_X1, -4.55 + dy, LFL + 1.25), (bx, -4.55 + dy, LFL + 1.25), 0.04, 0.05))
solid.append(cyl("BlanketBar", "porch_wood", (bx, -4.55, LFL + 1.25), 0.025, 0.025, 1.6, sides=10, rx=math.pi / 2))
detail.append(blanket("BlanketNavy", "br_wool_navy", bx, -5.2, -4.45, LFL + 1.25))
detail.append(blanket("BlanketRed", "br_wool_red", bx, -4.3, -3.6, LFL + 1.25, hang=0.48))
# tack trunk under the window, shelves by the door, a stool, cleaning things
crate = place(gltf("wooden_crate_02", "br_crate", 3000, height=0.55), (IN_X1 - 0.38, -2.0, LFL), math.pi / 2)
solid.append(crate)
shelves = place(gltf("steel_frame_shelves_01", "br_shelves", 4000, height=1.8), (IN_X1 - 0.28, IN_Y0 + 0.85, LFL), math.pi / 2)
lo, hi = bounds(shelves)
if hi.x > IN_X1:
    shelves.location.x -= hi.x - IN_X1 + 0.01
    apply(shelves)
solid.append(shelves)
levels = [z for z in shelf_levels(shelves) if z > LFL + 0.2] or [LFL + 0.75, LFL + 1.2]
lo, hi = bounds(shelves)
sx, sy = (lo.x + hi.x) / 2, (lo.y + hi.y) / 2
can = gltf("leather_cleaner_can", "br_cleaner", 1500, height=0.16)
detail.append(copy(can, (sx - 0.05, sy - 0.25, levels[0]), 0.3))
detail.append(copy(can, (sx + 0.06, sy - 0.12, levels[0]), -0.5))
bpy.data.objects.remove(can, do_unlink=True)
detail.append(place(gltf("metal_jug", "br_jug", 1500, height=0.26), (sx, sy + 0.2, levels[min(1, len(levels) - 1)]), 0.8))
detail.append(place(gltf("wooden_bucket_02", "br_bucket", 2000, height=0.3), (sx - 0.02, sy + 0.05, levels[-1] if len(levels) > 2 else levels[0]), 0.2))
solid.append(place(gltf("wooden_stool_01", "br_stool", 1500, height=0.62), (IN_X0 + 1.1, -1.5, LFL), 0.4))
# grooming tote on the trunk
lo, hi = bounds(crate)
detail.append(box("Tote", "porch_wood", ((lo.x + hi.x) / 2, -2.15, hi.z + 0.06), (0.24, 0.42, 0.12), bevel=0.005))
for k, dy in enumerate((-0.12, 0.0, 0.12)):
    detail.append(box("Brush", "door_dark", ((lo.x + hi.x) / 2, -2.15 + dy, hi.z + 0.14), (0.07, 0.17, 0.05), bevel=0.01))

# --- food room (back, partition .. IN_Y1) ------------------------------------------------------------------
BL, BW, BH = 1.0, 0.46, 0.36
bales = []
BSX = 0.8 if "barnDoor" in LEAN else 0.0          # the stack stands clear of the door into the barn (B480)
# 32 bales ("Barn needs to hold 32 bales ... Visually as well", user, Dec 23, 2026; B571): three across and four deep
# against the back wall, two full layers of 12 and a top layer of 8 at the back. Bottom layer first.
STACK = []
for lvl, rows in ((0, 4), (1, 4), (2, 3)):
    for row in range(rows):
        for col in range(3):
            if lvl == 2 and row == 2 and col == 2:
                continue
            if len(STACK) >= 32:
                break
            STACK.append((LX0 + 1.0 + col * 1.04 + (0.05 if lvl == 1 else 0.0), IN_Y1 - 0.26 - row * 0.48, lvl))
STACK = STACK[:32]
for i, (bx_, by_, lvl) in enumerate(STACK):
    rz = rng.uniform(-0.05, 0.05)
    c = Vector((bx_ + BSX, by_, LFL + BH / 2 + lvl * BH))
    # Each bale (with its twine) is its own object, HayBale_0 (bottom) .. HayBale_8 (top), so the game can take
    # them away as the hay is used (B571). Listed bottom row first; the game hides the highest numbers first.
    parts = [box("Bale", "hay", c, (BL, BW, BH), rz=rz, bevel=0.03, uv=1.0)]
    for off in (-0.28, 0.28):
        parts.append(box("Twine", "hay_twine", c + Matrix.Rotation(rz, 3, 'Z') @ Vector((off, 0, 0)), (0.012, BW + 0.012, BH + 0.012), rz=rz))
    bales.append(join(parts, "HayBale_%d" % i))
# loose hay on the floor in front of the stack
for k in range(14):
    detail.append(box("Loose", "hay", (LX0 + BSX + rng.uniform(0.7, 3.4), IN_Y1 - rng.uniform(2.05, 2.6), LFL + 0.01),
                      (rng.uniform(0.08, 0.25), rng.uniform(0.01, 0.03), 0.01), rz=rng.uniform(0, 3.1)))
# more loose straw (B571 second pass): strands along the foot of the stack and toward the door, and a few flat
# trodden patches. Own random stream so nothing else in the room moves.
srng = random.Random(571)
for k in range(46):
    near = k < 26
    sx_ = LX0 + BSX + srng.uniform(0.5, 3.6)
    sy_ = IN_Y1 - (srng.uniform(1.95, 2.3) if near else srng.uniform(2.3, 3.6))
    detail.append(box("Straw", "hay", (sx_, sy_, LFL + 0.006 + srng.uniform(0, 0.01)),
                      (srng.uniform(0.12, 0.34), srng.uniform(0.006, 0.014), 0.006), rz=srng.uniform(0, 3.1)))
for k in range(4):
    detail.append(lump("StrawPatch", "hay", (LX0 + BSX + 0.9 + k * 0.8 + srng.uniform(-0.2, 0.2),
                       IN_Y1 - srng.uniform(2.05, 2.5), LFL + 0.012), (srng.uniform(0.35, 0.6), srng.uniform(0.25, 0.4), 0.025),
                       noise=0.3, subdiv=2, seed=571 + k))
# feed bins: blue plastic drums along the outer wall, galvanized cans by the partition
drum = gltf("Barrel_02", "br_drum", 3000, height=0.9)
for k, y in enumerate((0.15, 0.85, 1.55)):
    solid.append(copy(drum, (IN_X1 - 0.34, y, LFL), k * 1.3))
bpy.data.objects.remove(drum, do_unlink=True)
bin_ = gltf("metal_trash_can", "br_can", 3000, height=0.72)
# The two cans stood just beside the doorway between the rooms, and people walking through ended up on top of one
# ("climb up on the trashcan in the tack room, which obstructs going through door", user, Dec 24, 2026; B654). They
# now stand in the far corner by the barn wall, clear of the doorway and of the water tank, and have no mesh collider:
# the game gives each a tall unseen post at CAN_SPOTS instead (RanchSceneBuilder.BarnGear.cs keeps the same spots).
# The Poly Haven model holds TWO cans side by side, so one copy is the pair. Two copies, each placed by the model's
# middle, put one can half inside the barn wall ("Trash can in wall", user, Dec 29, 2026; B1939). One copy now, moved
# so its nearest part is 4 cm off the wall lining; CAN_SPOTS are the middles of its two cans, for the unseen posts.
CAN_SPOTS = ((IN_X0 + 0.40, LPY + 0.35), (IN_X0 + 1.00, LPY + 0.35))
pair = copy(bin_, (IN_X0 + 0.75, LPY + 0.35, LFL), 0.0)
bpy.context.view_layer.update()
pair.location.x += IN_X0 + 0.04 - bounds(pair)[0].x
bpy.context.view_layer.update()
assert bounds(pair)[1].x < 7.0, "the cans reach the doorway between the rooms"
detail.append(pair)
bpy.data.objects.remove(bin_, do_unlink=True)
# grain sacks on a pallet
px, py = IN_X1 - 0.65, 2.7
for k in range(5):
    solid.append(box("Pallet", "porch_wood", (px, py - 0.5 + k * 0.25, LFL + 0.11), (1.1, 0.12, 0.02), uv=1.5))
for k in range(3):
    solid.append(box("PalletRunner", "porch_wood", (px - 0.45 + k * 0.45, py, LFL + 0.05), (0.09, 1.1, 0.09), uv=1.5))
for k, (dx, dy, lv) in enumerate([(-0.25, -0.28, 0), (0.25, -0.28, 0), (-0.25, 0.28, 0), (0.25, 0.28, 0), (0.0, -0.1, 1), (0.05, 0.32, 1)]):
    detail.append(lump("Sack", "br_hessian", (px + dx, py + dy, LFL + 0.22 + 0.1 + lv * 0.2), (0.44, 0.62, 0.19), noise=0.05, seed=k, subdiv=3))
# scoop in the open drum, spade on the wall, a bucket
detail.append(place(gltf("rusted_spade_01", "br_spade", 1500, height=1.1), (IN_X1 - 0.08, 3.6, LFL), math.pi / 2))
detail.append(place(gltf("wooden_bucket_02", "br_bucket", 2000, height=0.3), (IN_X1 - 0.85, 1.45, LFL), 1.4))
# hose reel on the back wall of the barn aisle, hose coiled on it (the game draws the hose you pull out)
reel = gltf("garden_hose_wall_mounted_01", "wash_hose_reel", 6000)
for v in reel.data.vertices:
    v.co = Matrix.Rotation(math.pi, 3, 'Z') @ v.co
lo, hi = bounds(reel)
place(reel, (2.32, 7.81 - hi.y, 0.2 + 0.75))
detail.append(reel)
detail.append(box("ReelNozzle", "metal_dark", (2.32, 7.62, 0.2 + 0.5), (0.03, 0.03, 0.12)))

# manure heap behind the lean-to (backlog B261): a mound of muck and old bedding with a fork stuck in it
HEAP = Vector((LX0 + 2.6, LY1 + 3.4, 0.0))
bpy.ops.mesh.primitive_uv_sphere_add(segments=40, ring_count=20, radius=1.0, location=(0, 0, 0))
heap = bpy.context.view_layer.objects.active
heap.name = "Heap"
hr = random.Random(11)
from mathutils import noise
for v in heap.data.vertices:
    d = v.co.normalized()
    n = noise.fractal(d * 2.2 + Vector((3.1, 1.7, 0.4)), 0.6, 2.2, 4)
    r = 1.0 + 0.16 * n
    c = d * r
    z = max(c.z, -0.02) * (0.5 + 0.08 * noise.noise(d * 1.3))   # a low, slumped dome, flat on the ground
    if c.z > 0:
        z += 0.03 * noise.noise(d * 9.0)                          # forkful-sized lumps
    v.co = Vector((HEAP.x + c.x * 1.25, HEAP.y + c.y * 1.0, HEAP.z + z))
heap.data.materials.append(mat("br_manure"))
box_uv(heap, 0.6)
smooth(heap)
heap.data.update()
solid.append(heap)


def heap_top(x, y):
    """Height of the heap surface over (x, y), from a downward ray onto the heap mesh."""
    hit, loc, _, _ = heap.ray_cast(Vector((x, y, 3.0)), Vector((0, 0, -1)))
    return loc.z if hit else None


for k in range(60):                                         # clods of droppings and wet bedding on the surface
    a, rr = rng.uniform(0, 6.28), rng.uniform(0.0, 0.95)
    x, y = HEAP.x + math.cos(a) * rr * 1.2, HEAP.y + math.sin(a) * rr * 0.95
    zt = heap_top(x, y)
    if zt is None:
        continue
    s_ = rng.uniform(0.04, 0.09)
    detail.append(lump("Clod", "br_dung", (x, y, zt + s_ * 0.2), (s_ * 1.3, s_ * 1.1, s_ * 0.7), noise=0.2, subdiv=1, seed=200 + k))
for k in range(160):                                        # old bedding straw sticking out of the muck
    a, rr = rng.uniform(0, 6.28), rng.uniform(0.05, 1.05)
    x, y = HEAP.x + math.cos(a) * rr * 1.2, HEAP.y + math.sin(a) * rr * 0.95
    zt = heap_top(x, y)
    if zt is None:
        zt = 0.0
    detail.append(box("Straw", "hay" if k % 5 == 0 else "br_soiled", (x, y, zt + 0.004), (rng.uniform(0.12, 0.3), 0.012, 0.006),
                      rz=rng.uniform(0, 3.14), ry=rng.uniform(-0.5, 0.5)))
fork_base = HEAP + Vector((0.45, -0.2, 0.5))
detail.append(beam("ForkHandle", "porch_wood", fork_base, fork_base + Vector((0.25, -0.35, 1.25)), 0.035, 0.035))
for dx in (-0.06, -0.02, 0.02, 0.06):
    detail.append(beam("Tine", "metal_dark", fork_base + Vector((dx, 0, 0.02)), fork_base + Vector((dx * 1.2, 0.04, -0.3)), 0.01, 0.01))
solid = [o for o in solid if o is not None]
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hay_bales
rooms = [join(solid, "BarnRoomsSolid"), join(detail, "BarnRoomsDetail")]
import yard_props
hay_bales.litter(rooms[1])
yard_props.dress("BarnRooms", rooms)
for b in bales:
    hay_bales.bales(b)                                     # packed straw in place of the boxes (B1984)
export(rooms + bales, "BarnRooms")

# ====================================================================== door
reset()
W, H, TH = 2 * DOORH - 0.02, LEAN["doorHeight"] - 0.03, 0.05
parts = []
for k in range(int(W / 0.15)):
    parts.append(box("Plank", "barn_red", (0.075 + k * 0.15 + 0.01, 0, H / 2 + 0.01), (0.145, TH, H), uv=2.4))
for z in (0.25, H - 0.25):
    parts.append(box("Ledge", "trim_white", (W / 2, -TH / 2 - 0.012, z), (W - 0.06, 0.025, 0.14)))
    parts.append(box("LedgeIn", "porch_wood", (W / 2, TH / 2 + 0.012, z), (W - 0.06, 0.025, 0.14)))
d = math.atan2(H - 0.5, W - 0.2)
parts.append(box("Brace", "trim_white", (W / 2, -TH / 2 - 0.012, H / 2), (math.hypot(W - 0.2, H - 0.5), 0.025, 0.12), ry=-d))
for z in (0.25, H - 0.25):
    parts.append(box("Strap", "metal_dark", (0.2, -TH / 2 - 0.028, z), (0.42, 0.008, 0.045)))
    parts.append(cyl("Pin", "metal_dark", (0.0, -TH / 2 - 0.02, z), 0.018, 0.018, 0.16, sides=8))
parts.append(box("Handle", "metal_dark", (W - 0.14, -TH / 2 - 0.04, 1.0), (0.02, 0.02, 0.2)))
parts.append(box("Latch", "metal_dark", (W - 0.14, TH / 2 + 0.035, 1.0), (0.12, 0.02, 0.04)))
leaf = [join(parts, "LeanToDoor")]
yard_props.dress("LeanToDoor", leaf)
export(leaf, "LeanToDoor")

# ====================================================================== wheelbarrow
def tray():
    """The steel tray: a tapered pan, deep at the back, sloping up at the front over the wheel, rolled rim."""
    bm = bmesh.new()
    top = [(-0.31, 0.38), (0.31, 0.38), (0.31, -0.32), (0.18, -0.6), (-0.18, -0.6), (-0.31, -0.32)]
    bot = [(-0.17, 0.25), (0.17, 0.25), (0.17, -0.18), (0.1, -0.28), (-0.1, -0.28), (-0.17, -0.18)]
    zt, zb = 0.64, 0.33
    vt = [bm.verts.new((x, y, zt)) for x, y in top]
    vb = [bm.verts.new((x, y, zb)) for x, y in bot]
    n = len(top)
    for i in range(n):
        j = (i + 1) % n
        bm.faces.new((vb[i], vb[j], vt[j], vt[i]))
    bm.faces.new(vb[::-1])
    bmesh.ops.subdivide_edges(bm, edges=list(bm.edges), cuts=2, use_grid_fill=False)
    ob = from_bm("Tray", bm, "br_barrow")
    sol = ob.modifiers.new("s", 'SOLIDIFY')
    sol.thickness = 0.006
    bev = ob.modifiers.new("b", 'BEVEL')
    bev.width = 0.004
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.modifier_apply(modifier="s")
    bpy.ops.object.modifier_apply(modifier="b")
    box_uv(ob, 0.7)
    rim = tube("Rim", "br_barrow", [(x, y, zt) for x, y in top], 0.012, closed=True)
    return [ob, rim]


reset()
wb = tray()
WY, WR = -0.72, 0.2
for s in (-1, 1):
    wb.append(beam("Handle", "br_handle", (s * 0.075, WY, WR), (s * 0.27, 0.62, 0.36), 0.045, 0.05, uv=1.2))
    wb.append(beam("HandleTail", "br_handle", (s * 0.27, 0.62, 0.36), (s * 0.29, 1.02, 0.5), 0.042, 0.045, uv=1.2))
    wb.append(cyl("Grip", "mower_rubber_br", (s * 0.29, 0.97, 0.48), 0.022, 0.022, 0.15, sides=10, rx=math.radians(70)))
    wb.append(tube("Leg", "metal_dark", [(s * 0.21, 0.26, 0.31), (s * 0.23, 0.32, 0.12), (s * 0.24, 0.34, 0.012)], 0.012))
    wb.append(box("Foot", "metal_dark", (s * 0.24, 0.36, 0.008), (0.05, 0.12, 0.016)))
    wb.append(beam("Stay", "metal_dark", (s * 0.12, -0.45, 0.33), (s * 0.2, -0.28, 0.33), 0.012, 0.012))
    wb.append(beam("Bracket", "metal_dark", (s * 0.06, WY, WR), (s * 0.1, -0.45, 0.33), 0.015, 0.02))
wb.append(beam("Cross", "metal_dark", (-0.21, 0.28, 0.31), (0.21, 0.28, 0.31), 0.015, 0.015))
wb.append(beam("Cross2", "br_handle", (-0.24, 0.24, 0.33), (0.24, 0.24, 0.33), 0.04, 0.04))
# wheel: pneumatic tire on a steel rim with a hub
bpy.ops.mesh.primitive_torus_add(major_radius=WR - 0.045, minor_radius=0.045, location=(0, WY, WR), rotation=(0, math.pi / 2, 0),
                                 major_segments=28, minor_segments=10)
tire = bpy.context.view_layer.objects.active
tire.data.materials.append(mat("mower_rubber_br"))
tire.scale = (1.0, 1.0, 1.0)
box_uv(tire, 0.2)
smooth(tire)
wb.append(tire)
wb.append(cyl("WheelRim", "br_rim", (0, WY, WR), WR - 0.07, WR - 0.07, 0.07, sides=24, ry=math.pi / 2))
wb.append(cyl("Hub", "metal_dark", (0, WY, WR), 0.035, 0.035, 0.16, sides=12, ry=math.pi / 2))
wb.append(cyl("Axle", "metal_dark", (0, WY, WR), 0.01, 0.01, 0.17, sides=8, ry=math.pi / 2))
export([join(wb, "Wheelbarrow")], "Wheelbarrow")

reset()
load = [lump("Load", "br_manure", (0, -0.12, 0.58), (0.52, 0.82, 0.2), noise=0.12, subdiv=3, seed=3)]
for k in range(16):
    load.append(box("Straw", "hay", (rng.uniform(-0.2, 0.2), rng.uniform(-0.45, 0.2), 0.62 + rng.uniform(0, 0.06)),
                    (rng.uniform(0.08, 0.22), 0.01, 0.008), rz=rng.uniform(0, 3.14), ry=rng.uniform(-0.3, 0.3)))
load = [join(load, "WheelbarrowMuck")]
yard_props.dress("WheelbarrowMuck", load)
export(load, "WheelbarrowMuck")

# ====================================================================== stall muck
reset()
muck = []
for c, (cx, cy) in enumerate([(-0.55, -0.9), (0.4, -1.3), (-0.3, 0.85), (0.6, 1.2), (0.05, -0.2)]):  # droppings
    for k in range(rng.randint(5, 8)):
        r_ = rng.uniform(0.032, 0.045)
        muck.append(lump("Dung", "br_dung", (cx + rng.uniform(-0.09, 0.09), cy + rng.uniform(-0.09, 0.09), r_ * 0.75 + 0.015 + rng.uniform(0, 0.03)),
                         (r_ * 1.25, r_ * 1.15, r_ * 1.0), noise=0.12, subdiv=1, seed=c * 10 + k))
PILES = [(-0.55, -0.9), (0.4, -1.3), (-0.3, 0.85), (0.6, 1.2), (0.05, -0.2)]
for k in range(110):                                        # wet, trampled bedding gathered round the droppings
    px, py = PILES[k % len(PILES)]
    a, rr = rng.uniform(0, 6.28), abs(rng.gauss(0, 0.22))
    muck.append(box("Soiled", "br_soiled", (px + math.cos(a) * rr, py + math.sin(a) * rr, 0.012),
                    (rng.uniform(0.08, 0.2), 0.01, 0.005), rz=rng.uniform(0, 3.14), ry=rng.uniform(-0.15, 0.15)))
muck = [join(muck, "StallMuck")]
yard_props.dress("StallMuck", muck)
export(muck, "StallMuck")

# ====================================================================== auto-care machine (food room)
reset()
ac = []
MX, MY = IN_X0 + 0.62, 2.7                       # hopper center, against the barn wall
hz0, hz1, top = LFL + 1.05, LFL + 1.65, LFL + 2.3
bm = bmesh.new()
rings = [(0.16, hz0), (0.5, hz1), (0.5, top)]
vs = []
for half, z in rings:
    vs.append([bm.verts.new((MX + sx * half, MY + sy * half, z)) for sx, sy in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
for a, b in zip(vs[:-1], vs[1:]):
    for i in range(4):
        j = (i + 1) % 4
        bm.faces.new((a[i], a[j], b[j], b[i]))
bm.faces.new(vs[0][::-1])
hop = from_bm("Hopper", bm, "br_galv")
sol = hop.modifiers.new("s", 'SOLIDIFY')
sol.thickness = 0.012
bpy.context.view_layer.objects.active = hop
bpy.ops.object.modifier_apply(modifier="s")
box_uv(hop, 0.8)
ac.append(hop)
ac.append(box("Lid", "br_galv", (MX, MY, top + 0.02), (1.05, 1.05, 0.03), bevel=0.008))
ac.append(box("LidHandle", "metal_dark", (MX + 0.4, MY, top + 0.05), (0.03, 0.2, 0.02)))
for sx in (-1, 1):
    for sy in (-1, 1):
        ac.append(box("Leg", "br_galv", (MX + sx * 0.46, MY + sy * 0.46, (LFL + hz1) / 2), (0.05, 0.05, hz1 - LFL)))
    ac.append(beam("LegBrace", "br_galv", (MX + sx * 0.46, MY - 0.46, LFL + 0.35), (MX + sx * 0.46, MY + 0.46, LFL + 0.35), 0.035, 0.035))
# auger: from the hopper throat down and through the barn wall to the stall feeders
ac.append(cyl("Throat", "br_galv", (MX, MY, hz0 - 0.12), 0.08, 0.08, 0.25, sides=14))
ac.append(cyl("Motor", "br_motor", (MX + 0.28, MY, hz0 - 0.24), 0.09, 0.09, 0.26, sides=16, ry=math.pi / 2))
ac.append(cyl("Auger", "br_galv", ((IN_X0 + MX) / 2 - 0.05, MY, hz0 - 0.24), 0.065, 0.065, MX - IN_X0 + 0.1, sides=14, ry=math.pi / 2))
ac.append(cyl("WallCollar", "metal_dark", (IN_X0 + 0.02, MY, hz0 - 0.24), 0.09, 0.09, 0.04, sides=14, ry=math.pi / 2))
# water: a poly tank with a float valve, pipe to the wall
TX, TY = IN_X0 + 0.5, 1.15
ac.append(cyl("Tank", "br_tank", (TX, TY, LFL + 0.6), 0.42, 0.42, 1.2, sides=24))
ac.append(cyl("TankLid", "br_tank", (TX, TY, LFL + 1.22), 0.2, 0.18, 0.05, sides=16))
ac.append(cyl("Outlet", "br_pipe", (TX - 0.24, TY, LFL + 0.2), 0.025, 0.025, 0.4, sides=10, ry=math.pi / 2))
ac.append(cyl("Riser", "br_pipe", (IN_X0 + 0.04, TY, LFL + 1.0), 0.025, 0.025, 1.6, sides=10))
ac.append(cyl("Elbow", "br_pipe", (IN_X0 + 0.04, TY, LFL + 0.2), 0.03, 0.03, 0.06, sides=10, ry=math.pi / 2))
ac.append(cyl("Inlet", "br_pipe", (TX, TY + 0.2, LFL + 1.5), 0.02, 0.02, 0.6, sides=10))
ac.append(cyl("Valve", "hay_twine", (TX + 0.0, TY + 0.2, LFL + 1.85), 0.04, 0.04, 0.05, sides=10, rx=math.pi / 2))
# control box on the wall between them, with a conduit to the motor
pb = gltf("power_box_01", "br_power", 2000, height=0.42)
for v in pb.data.vertices:
    v.co = Matrix.Rotation(-math.pi / 2, 3, 'Z') @ v.co
lo, hi = bounds(pb)
place(pb, (IN_X0 - lo.x + 0.005, 1.95, LFL + 1.25))
ac.append(pb)
ac.append(tube("Conduit", "metal_dark", [(IN_X0 + 0.04, 2.1, LFL + 1.25), (IN_X0 + 0.05, 2.4, LFL + 0.95), (MX + 0.28, MY - 0.05, hz0 - 0.15)], 0.012))
export([join(ac, "AutoCare")], "AutoCare")

# one stall's feeder pan and drinking bowl (unit at -x of its wall at x = 0)
reset()
st = []
bm = bmesh.new()
pan = [(-0.38, -0.25), (0.0, -0.25), (0.0, 0.25), (-0.38, 0.25)]
v0 = [bm.verts.new((x * 0.8, y * 0.85, -0.18)) for x, y in pan]
v1 = [bm.verts.new((x, y, 0.0)) for x, y in pan]
for i in range(4):
    j = (i + 1) % 4
    bm.faces.new((v0[i], v0[j], v1[j], v1[i]))
bm.faces.new(v0[::-1])
fp = from_bm("Pan", bm, "br_galv")
sol = fp.modifiers.new("s", 'SOLIDIFY')
sol.thickness = 0.01
bpy.context.view_layer.objects.active = fp
bpy.ops.object.modifier_apply(modifier="s")
box_uv(fp, 0.5)
fp.location = (0, -1.1, 1.0)
apply(fp)
st.append(fp)
st.append(lump("Grain", "br_grain", (-0.16, -1.1, 0.93), (0.25, 0.36, 0.04), noise=0.05, subdiv=2, seed=1))
st.append(cyl("Chute", "br_galv", (-0.08, -1.1, 2.4), 0.05, 0.05, 2.7, sides=12))
st.append(box("ChuteBracket", "metal_dark", (-0.03, -1.1, 2.0), (0.06, 0.12, 0.03)))
st.append(cyl("Bowl", "br_bowl", (-0.13, 1.0, 0.92), 0.12, 0.16, 0.16, sides=20))
st.append(cyl("BowlWater", "trough_water", (-0.13, 1.0, 0.985), 0.145, 0.145, 0.006, sides=20))
st.append(box("BowlPlate", "br_bowl", (-0.015, 1.0, 0.95), (0.03, 0.3, 0.3), bevel=0.01))
st.append(cyl("BowlPipe", "br_pipe", (-0.05, 1.0, 2.4), 0.02, 0.02, 2.8, sides=10))
export([join(st, "AutoCareStall")], "AutoCareStall")

# ====================================================================== textures and materials
os.makedirs(TEX, exist_ok=True)


def shrink(src, dst, size=512, tint=None):
    im = Image.open(src).convert("RGB")
    im.thumbnail((size, size), Image.LANCZOS)
    if tint:
        px = im.load()
        for y in range(im.size[1]):
            for x in range(im.size[0]):
                r, g, b = px[x, y]
                l = (r * 0.3 + g * 0.59 + b * 0.11) / 255.0
                px[x, y] = tuple(int(min(255, l * c * 255 * 1.6)) for c in tint)
    im.save(dst, quality=88)


def asset_tex(asset, key):
    for kind, suffix in (("diff", "diff"), ("nor_gl", "nor")):
        src = os.path.join(SRC, asset, "textures", f"{asset}_{kind}_1k.jpg")
        if os.path.exists(src):
            shrink(src, os.path.join(TEX, f"br_{key}_{suffix}.jpg"))


def surface_tex(name, key, tint=None):
    shrink(os.path.join(SRC, "tex", f"{name}_diff_1k.jpg"), os.path.join(TEX, f"br_{key}_diff.jpg"), tint=tint)
    shrink(os.path.join(SRC, "tex", f"{name}_nor_gl_1k.jpg"), os.path.join(TEX, f"br_{key}_nor.jpg"))


for asset, key in (("wooden_crate_02", "crate"), ("steel_frame_shelves_01", "shelves"), ("leather_cleaner_can", "cleaner"),
                   ("metal_jug", "jug"), ("wooden_bucket_02", "bucket"), ("wooden_stool_01", "stool"), ("Barrel_02", "drum"),
                   ("metal_trash_can", "can"), ("rusted_spade_01", "spade"), ("power_box_01", "power")):
    asset_tex(asset, key)
surface_tex("brown_leather", "leather")
surface_tex("brown_mud_02", "manure", tint=(0.55, 0.42, 0.25))
surface_tex("green_metal_rust", "barrow")
surface_tex("hessian_230", "hessian")
surface_tex("poly_wool_herringbone", "wool_navy", tint=(0.16, 0.2, 0.36))
surface_tex("poly_wool_herringbone", "wool_red", tint=(0.5, 0.12, 0.1))

mj_path = os.path.join(ART, "materials.json")
mj = json.load(open(mj_path))
M = {m["name"]: m for m in mj["materials"]}


def spec(name, base="", normal="", color=(1, 1, 1), smooth_=0.15, metal=0.0, cull="back"):
    M[name] = {"name": name, "base": base, "normal": normal, "metallicGloss": "", "occlusion": "", "color": list(color),
               "smoothness": smooth_, "metallic": metal, "cull": cull, "alphaClip": 0.0, "instancing": False}


def tex_spec(name, key, **kw):
    n = f"Textures/br_{key}_nor.jpg"
    spec(name, base=f"Textures/br_{key}_diff.jpg", normal=n if os.path.exists(os.path.join(ART, n)) else "", **kw)


tex_spec("br_crate", "crate", smooth_=0.15)
tex_spec("br_shelves", "shelves", smooth_=0.3, metal=0.3)
tex_spec("br_cleaner", "cleaner", smooth_=0.35, metal=0.3)
tex_spec("br_jug", "jug", smooth_=0.35, metal=0.4)
tex_spec("br_bucket", "bucket", smooth_=0.12)
tex_spec("br_stool", "stool", smooth_=0.2)
tex_spec("br_drum", "drum", smooth_=0.35)
tex_spec("br_can", "can", smooth_=0.35, metal=0.5)
tex_spec("br_spade", "spade", smooth_=0.25, metal=0.4)
tex_spec("br_power", "power", smooth_=0.3, metal=0.3)
tex_spec("br_leather", "leather", color=(0.62, 0.42, 0.28), smooth_=0.28)
tex_spec("br_manure", "manure", color=(0.22, 0.17, 0.11), smooth_=0.22)
tex_spec("br_barrow", "barrow", smooth_=0.3, metal=0.35)
tex_spec("br_hessian", "hessian", color=(0.95, 0.9, 0.82), smooth_=0.05)
tex_spec("br_wool_navy", "wool_navy", smooth_=0.05, cull="off")
tex_spec("br_wool_red", "wool_red", smooth_=0.05, cull="off")
spec("br_handle", color=(0.42, 0.27, 0.15), smooth_=0.3)
spec("mower_rubber_br", color=(0.035, 0.035, 0.035), smooth_=0.15)
spec("br_rim", color=(0.55, 0.12, 0.08), smooth_=0.4, metal=0.4)
spec("br_galv", color=(0.62, 0.64, 0.65), smooth_=0.45, metal=0.75)
spec("br_motor", color=(0.18, 0.28, 0.42), smooth_=0.45, metal=0.4)
spec("br_tank", color=(0.12, 0.12, 0.12), smooth_=0.3)
spec("br_pipe", color=(0.82, 0.82, 0.8), smooth_=0.4)
spec("br_bowl", color=(0.22, 0.22, 0.23), smooth_=0.4, metal=0.5)
spec("br_grain", base="Textures/br_hessian_diff.jpg", color=(0.85, 0.66, 0.36), smooth_=0.1)
spec("br_dung", base="Textures/br_manure_diff.jpg", color=(1.45, 1.4, 1.15), smooth_=0.15)
spec("br_soiled", base="Textures/straw_bed_diff.jpg", normal="Textures/straw_bed_nor.jpg", color=(0.56, 0.52, 0.45), smooth_=0.12)
spec("straw_damp", base="Textures/straw_bed_diff.jpg", normal="Textures/straw_bed_nor.jpg", color=(0.74, 0.7, 0.63), smooth_=0.08)
spec("martingale_tack", base="Textures/br_leather_diff.jpg", normal="Textures/br_leather_nor.jpg", color=(0.42, 0.27, 0.17), smooth_=0.28, cull="off")
spec("martingale_tack_ring", color=(0.7, 0.7, 0.68), smooth_=0.6, metal=0.8, cull="off")
# Tack sold at Gary's (Backlog/Editor/RanchSceneBuilder.Tack.cs fits them to each horse).
spec("tack_english_leather", base="Textures/tack_saddle_diff.jpg", normal="Textures/br_leather_nor.jpg", color=(1, 1, 1), smooth_=0.3, cull="off")
spec("tack_english_black", base="Textures/br_leather_diff.jpg", normal="Textures/br_leather_nor.jpg", color=(0.09, 0.075, 0.065), smooth_=0.3, cull="off")
spec("tack_iron", color=(0.78, 0.78, 0.76), smooth_=0.7, metal=0.9, cull="off")
spec("tack_pad_white", base="Textures/br_hessian_diff.jpg", color=(1.25, 1.25, 1.2), smooth_=0.08, cull="off")
spec("tack_pad_navy", base="Textures/br_hessian_diff.jpg", color=(0.16, 0.19, 0.38), smooth_=0.08, cull="off")
spec("tack_pad_burgundy", base="Textures/br_hessian_diff.jpg", color=(0.55, 0.1, 0.14), smooth_=0.08, cull="off")
spec("tack_halter_red", color=(0.55, 0.07, 0.06), smooth_=0.25, cull="off")
mj["materials"] = list(M.values())
json.dump(mj, open(mj_path, "w"), indent=1)
print("RESULT materials", len(M))
