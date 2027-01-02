"""The bus's riders and driver in Blender, posed as the game poses them (BusInside.PosePerson), for the picture behind the bus's
windows (build_bus_windows.py, B2184). Positions come in Unity's axes: x to the curb, y up, z to the nose."""
import math
import os
import bpy
from mathutils import Matrix, Vector

B = lambda p: Vector((-p[0], -p[2], p[1]))
# As BusInsideBuild.Seated and Standing have them: body, side of the aisle, row, by the window, where they look.
SEATED = [('Female_Adult_15', -1, 7, True, -24), ('Business_Male_02', 1, 4, False, 6), ('Business_Female_01', -1, 5, False, 10),
          ('Male_Adult_09', 1, 2, True, 22), ('Female_Adult_02', -1, 3, False, -14), ('Female_Child_01', -1, 3, True, -30),
          ('Male_Adult_17', -1, 9, True, -18), ('Business_Female_03', 1, 0, True, 16), ('Business_Male_03', -1, 1, True, -8)]
STANDING = [('Business_Male_01', 0.4, 0, -20), ('Female_Adult_17', 1.64, 180, 12)]


class Body:
    def __init__(s, assets, name):
        had, mats = set(bpy.data.objects), set(bpy.data.materials)
        bpy.ops.import_scene.fbx(filepath=f'{assets}/People/Art/Models/RB_{name}.fbx')
        s.parts = [o for o in bpy.data.objects if o not in had]
        s.arm = next(o for o in s.parts if o.type == 'ARMATURE'); s.arm.animation_data_clear()
        s.pre = next(b.name for b in s.arm.data.bones if b.name.endswith(' Pelvis'))[:-6]      # "Bip01 ", or "Bip02 " on a child
        for m in [m for m in bpy.data.materials if m not in mats]:
            n = m.name.split('.')[0]; part = 'opacity' if 'opacity' in n else 'head' if 'head' in n else 'body'
            T = f'{assets}/People/Art/Textures/RB_{n.split("_")[0]}_{part}'
            f = T + '_col.png' if part == 'opacity' else T + '_v1_col.jpg' if part == 'body' and os.path.exists(T + '_v1_col.jpg') else T + '_col.jpg'
            m.use_nodes = True; t = m.node_tree; t.nodes.clear()
            out, sh, i = t.nodes.new('ShaderNodeOutputMaterial'), t.nodes.new('ShaderNodeBsdfPrincipled'), t.nodes.new('ShaderNodeTexImage')
            i.image = bpy.data.images.load(f); sh.inputs['Roughness'].default_value = 0.9
            t.links.new(i.outputs[0], sh.inputs['Base Color']); t.links.new(sh.outputs[0], out.inputs[0])
            if part == 'opacity': t.links.new(i.outputs[1], sh.inputs['Alpha'])

    def pos(s, b): return s.arm.matrix_world @ s.arm.pose.bones[s.pre + b].head

    def move(s, M): s.arm.matrix_world = M @ s.arm.matrix_world; bpy.context.view_layer.update()

    def turn(s, b, R):
        pb = s.arm.pose.bones[s.pre + b]; W = s.arm.matrix_world; h = W @ pb.head
        pb.matrix = W.inverted() @ Matrix.Translation(h) @ R.to_4x4() @ Matrix.Translation(-h) @ W @ pb.matrix; bpy.context.view_layer.update()

    def ik(s, u, l, e, target, pole):
        S = s.pos(u); a = (s.pos(l) - S).length; b = (s.pos(e) - s.pos(l)).length; to = target - S
        d = max(abs(a - b) + 1e-3, min(a + b - 1e-3, to.length)); dr = to.normalized()
        ca = max(-1, min(1, (a * a + d * d - b * b) / (2 * a * d))); p = (pole - dr * pole.dot(dr)).normalized()
        mid = S + dr * (ca * a) + p * (math.sqrt(1 - ca * ca) * a)
        s.turn(u, (s.pos(l) - S).rotation_difference(mid - S).to_matrix())
        s.turn(l, (s.pos(e) - s.pos(l)).rotation_difference(S + dr * d - s.pos(l)).to_matrix())

    def arm_to(s, left, wrist, elbow, fingers, little):
        q = 'L ' if left else 'R '; s.ik(q + 'UpperArm', q + 'Forearm', q + 'Hand', wrist, elbow)
        def look(f, u): z, x = f.normalized(), u.cross(f).normalized(); return Matrix((x, z.cross(x), z)).transposed()
        h = s.pos(q + 'Hand')
        s.turn(q + 'Hand', look(fingers, little) @ look(s.pos(q + 'Finger2') - h, s.pos(q + 'Finger4') - s.pos(q + 'Finger1')).inverted())

    def grip(s, left, bends):
        q = 'L ' if left else 'R '; h = s.pos(q + 'Hand'); d = (s.pos(q + 'Finger2') - h).normalized()
        ac = s.pos(q + 'Finger4') - s.pos(q + 'Finger1'); ac = (ac - d * ac.dot(d)).normalized(); palm = ac.cross(d) * (1 if left else -1)
        for f in '1234':
            for j, suf in enumerate(('', '1', '2')):
                b = q + 'Finger' + f + suf; pb = s.arm.pose.bones.get(s.pre + b)
                if pb is None: continue
                end = s.pos(q + 'Finger' + f + '12'[j]) if j < 2 else s.arm.matrix_world @ (pb.matrix.translation + pb.matrix.col[0].xyz.normalized() * 0.02)   # along the bone, as CityCarry.Tip (the importer's tail points aside)
                an = math.radians(bends[j]); s.turn(b, (end - s.arm.matrix_world @ pb.head).rotation_difference(d * math.cos(an) + palm * math.sin(an)).to_matrix())


def put(assets, name, pose, at, yaw, look, floor, hold=None):
    b = Body(assets, name); up = Vector((0, 0, 1)); a = math.radians(yaw)
    f, r = B((math.sin(a), 0, math.cos(a))), B((math.cos(a), 0, -math.sin(a)))
    b.move(Matrix.Rotation(math.atan2(f.y, f.x) + math.pi / 2, 4, 'Z')); at = B(at)
    if pose == 'stand':
        mid = (b.pos('L Foot') + b.pos('R Foot')) / 2; b.move(Matrix.Translation(Vector((at.x - mid.x, at.y - mid.y, at.z))))
        b.arm_to(False, B(hold) - up * 0.082 + r * 0.02, r * 0.7 - up, up, f); b.grip(False, (45, 125, 185))
        b.arm_to(True, b.pos('L UpperArm') - up * 0.52 - r * 0.1 + f * 0.04, -f, -up + f * 0.1, -f)
    else:
        drive = pose == 'drive'
        hip = at + up * 0.095 - f * 0.055; b.move(Matrix.Translation(hip - (b.pos('L Thigh') + b.pos('R Thigh')) / 2))
        b.turn('Spine', Matrix.Rotation(math.radians(-2 if drive else 5), 3, r))      # Unity's turn is the other way about a mirrored axis
        thigh = (b.pos('L Calf') - b.pos('L Thigh')).length; shin = (b.pos('L Foot') - b.pos('L Calf')).length
        for left in (True, False):
            sd, q = (-1, 'L ') if left else (1, 'R ')
            to = hip + f * (thigh * 0.99 + (0.14 if drive else 0.07 if left else 0.02)) + r * (sd * 0.115)
            b.ik(q + 'Thigh', q + 'Calf', q + 'Foot', to - up * min(to.z - floor - 0.095, shin * 0.995), f + up * 0.6 + r * (sd * 0.05))
            if drive:
                b.arm_to(left, B((-0.66 + sd * 0.2, 1.70, 5.12)), -up + r * (sd * 0.55), f * 0.8 + up * 0.5, r * sd); b.grip(left, (40, 105, 150))
            else:
                lap = look > 0
                b.arm_to(left, hip + f * (thigh * (0.48 if lap else 0.62)) + r * (sd * (0.045 if lap else 0.12)) + up * 0.105,
                         -up * 0.4 - f + r * (sd * 0.5), f + up * 0.05 - r * (sd * (0.5 if lap else 0.1)), r * sd)
    b.turn('Head', Matrix.Rotation(math.radians(-look), 3, 'Z'))
    return b


def board(assets, data):
    """Everyone on the bus, from bus_seats.json's floor, seats and straps."""
    put(assets, 'Security_Male_01', 'drive', (-0.66, 1.385, 4.74), 0, 0, data['floor'] + 0.02)
    for name, side, row, window, look in SEATED:
        s = next(q for q in data['seats'] if (q['side'], q['row'], q['window']) == (side, row, window))
        put(assets, name, 'sit', (s['x'], data['seatTop'], s['z']), 0, look, data['floor'])
    for name, z, yaw, look in STANDING:
        side = math.cos(math.radians(yaw)); s = min((q for q in data['straps'] if q['x'] * side > 0), key=lambda q: abs(q['z'] - z))
        put(assets, name, 'stand', (s['x'] * 0.4, data['floor'], s['z'] - 0.1 * side), yaw, look, data['floor'], (s['x'], s['y'], s['z']))
