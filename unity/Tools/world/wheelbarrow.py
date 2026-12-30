"""One real-looking wheelbarrow for the town, city and farm models (B1950; user, Dec 30, 2026, on two of the old ones:
"What is this wheelbarrow looking thing?", "Another wheelbarrow looking thing"). The old ones were a plain box with a
wheel stuck on, or five flat boards with a wheel beside them. This is the shape of the one sold at Mark's
(shop_goods.barrow): a pressed steel tray, rounded and deeper at the back, under a rolled lip; two ash rails from the
axle back to the grips; bent steel legs with flat feet; stays up to the nose; a fat tire on a dished steel wheel.

    wheelbarrow(m, x, y, z, yaw)        m = a build_town_art.Mesh; the wheel points along yaw (radians, 0 = +x)

About 1.45 m long, 0.62 m wide and 0.66 m high; (x, y, z) is the ground under the tray.
"""
import math
from mathutils import Vector, Matrix


def _tube(m, mat, pts, r, sides=8, closed=False, caps=True):
    """A round tube through pts, with mitered rings so bends stay round."""
    pts = [Vector(p) for p in pts]
    n = len(pts)
    rings = []
    up = Vector((0, 0, 1))
    for i, p in enumerate(pts):
        a = pts[(i - 1) % n] if (closed or i > 0) else p
        b = pts[(i + 1) % n] if (closed or i < n - 1) else p
        t = (b - a).normalized()
        u = t.cross(up)
        if u.length < 1e-4:
            u = t.cross(Vector((1, 0, 0)))
        u.normalize()
        v = u.cross(t).normalized()
        rings.append([m.bm.verts.new(p + (u * math.cos(2 * math.pi * k / sides) + v * math.sin(2 * math.pi * k / sides)) * r)
                      for k in range(sides)])
    faces = []
    last = n if closed else n - 1
    for i in range(last):
        lo, hi = rings[i], rings[(i + 1) % n]
        for k in range(sides):
            j = (k + 1) % sides
            faces.append(m.bm.faces.new((lo[k], hi[k], hi[j], lo[j])))
    for f in faces:
        f.smooth = True
    if caps and not closed:
        faces.append(m.bm.faces.new(rings[0]))
        faces.append(m.bm.faces.new(rings[-1][::-1]))
    m._tag(faces, mat)


def wheelbarrow(m, x, y, z, yaw=0.0, tray="t_green", wood="t_wood", iron="t_iron", steel="t_steel", rubber="g_black",
                load=None):
    """load = a material (such as "t_hay") for a heap in the tray, or None for an empty one."""
    c, R = Vector((x, y, z)), Matrix.Rotation(yaw, 3, 'Z')
    P = lambda a, b, h: c + R @ Vector((a, b, h))
    N = 28

    def ring(back, front, half, h0, h1, inset=0.0):     # a rounded oblong, narrower at the nose, rising from back to front
        mid, ha = (back + front) / 2, (front - back) / 2 - inset
        out = []
        for k in range(N):
            t = 2 * math.pi * (k + 0.5) / N
            ca, sb = math.cos(t), math.sin(t)
            u, v = math.copysign(abs(ca) ** 0.42, ca), math.copysign(abs(sb) ** 0.42, sb)
            w = (half - inset) * (1 - 0.13 * (u + 1) / 2)
            out.append(P(mid + ha * u, w * v, h0 + (h1 - h0) * (u + 1) / 2))
        return out

    # The tray is one closed piece: outside and inside joined at the lip, so no face is seen from behind.
    outer = [ring(-0.20, 0.10, 0.145, 0.325, 0.345), ring(-0.255, 0.165, 0.185, 0.345, 0.37), ring(-0.40, 0.50, 0.30, 0.62, 0.66)]
    inner = [ring(-0.40, 0.50, 0.30, 0.622, 0.662, 0.012), ring(-0.255, 0.165, 0.185, 0.357, 0.382, 0.01),
             ring(-0.20, 0.10, 0.145, 0.339, 0.359, 0.01)]
    loops = [[m.bm.verts.new(p) for p in l] for l in outer + inner]
    faces = [m.bm.faces.new(loops[0][::-1])]
    for lo, hi in zip(loops, loops[1:]):
        for k in range(N):
            j = (k + 1) % N
            f = m.bm.faces.new((lo[k], lo[j], hi[j], hi[k]))
            f.smooth = True
            faces.append(f)
    faces.append(m.bm.faces.new(loops[-1]))
    m._tag(faces, tray)
    _tube(m, tray, ring(-0.405, 0.505, 0.305, 0.622, 0.662), 0.013, sides=7, closed=True)      # the rolled lip
    if load:
        heap = [ring(-0.37, 0.47, 0.275, 0.60, 0.635, 0.012), ring(-0.27, 0.36, 0.2, 0.68, 0.70), ring(-0.1, 0.18, 0.08, 0.735, 0.74)]
        hl = [[m.bm.verts.new(p) for p in l] for l in heap]
        hf = [m.bm.faces.new(hl[0][::-1])]             # closed underneath, so its faces keep facing out
        for lo, hi in zip(hl, hl[1:]):
            for k in range(N):
                j = (k + 1) % N
                f = m.bm.faces.new((lo[k], lo[j], hi[j], hi[k]))
                f.smooth = True
                hf.append(f)
        hf.append(m.bm.faces.new(hl[-1]))
        m._tag(hf, load)
    wx, wr = 0.56, 0.19                             # the axle: how far ahead, and the tire's radius
    for s in (-1, 1):
        _tube(m, wood, [P(wx + 0.05, s * 0.085, wr), P(-0.30, s * 0.2, 0.345), P(-0.62, s * 0.245, 0.45), P(-0.80, s * 0.262, 0.52)], 0.021)
        _tube(m, rubber, [P(-0.70, s * 0.2525, 0.481), P(-0.845, s * 0.266, 0.5375)], 0.027)                 # the grip
        _tube(m, iron, [P(-0.02, s * 0.165, 0.315), P(-0.19, s * 0.225, 0.03), P(-0.215, s * 0.228, 0.013), P(-0.315, s * 0.228, 0.013),
                        P(-0.34, s * 0.226, 0.03), P(-0.36, s * 0.208, 0.35)], 0.011, sides=6)             # leg and flat foot
        _tube(m, iron, [P(wx, s * 0.085, wr + 0.015), P(0.40, s * 0.12, 0.555)], 0.01, sides=5)             # stay to the nose
    _tube(m, iron, [P(-0.118, -0.199, 0.15), P(-0.118, 0.199, 0.15)], 0.009, sides=5)                       # bar between the legs
    _tube(m, wood, [P(-0.28, -0.2, 0.335), P(-0.28, 0.2, 0.335)], 0.016, sides=6)                           # cross rail under the tray
    n = 24
    tire = [P(wx + (wr - 0.044) * math.cos(2 * math.pi * k / n), 0.0, wr + (wr - 0.044) * math.sin(2 * math.pi * k / n)) for k in range(n)]
    _tube(m, rubber, tire, 0.044, sides=9, closed=True)
    _tube(m, steel, [P(wx, -0.026, wr), P(wx, 0.026, wr)], wr - 0.075, sides=20)                             # dished wheel
    _tube(m, tray, [P(wx, -0.045, wr), P(wx, 0.045, wr)], 0.034, sides=12)                                   # hub
    _tube(m, steel, [P(wx, -0.1, wr), P(wx, 0.1, wr)], 0.011, sides=6)                                       # axle
