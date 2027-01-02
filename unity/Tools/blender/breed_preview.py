"""Blender preview of the breeds in Assets/Breeds/Resources/Breeds/breeds.json, built on the Unity horse FBX
files the same way Breeds/HorseBreed.cs and Breeds/Editor/BreedSetup.cs shape them in the game. Not part of the build.

    python3 Tools/blender/breed_preview.py Assets/Ranch/Art Assets/Breeds/Resources/Breeds/breeds.json /tmp/out Saddlebred base:AkhalTekeHorse

Writes /tmp/out_0.png, /tmp/out_1.png ... one per name ('base:Model' = the model unchanged,
'foal:Breed' = a newborn shaped as Breeds/Editor/FoalShape.cs and FoalBuild.cs do it, 'pair:Breed' = a mare and her newborn). Env: VIEW=front for a
three-quarter front view, LENS=mm, LYING=1 to lay them down, FLAT=1 for lamps without shadows as in the game, STALL=barn.fbx to stand them in a stall of that barn model, TACK=1 to keep the saddle and bridle, COAT=n for a breed's n-th coat, SAMPLES=n."""
import os, bpy, json, math, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from breed_rigs import RIGS
from mathutils import Matrix, Vector, Quaternion
ART, SPEC, OUT = os.path.abspath(sys.argv[1]), sys.argv[2], sys.argv[3]
NAMES = sys.argv[4:]
_spec = json.load(open(SPEC))
BREEDS = {b['name']: b for b in _spec['breeds'] if not b.get('starterOnly')} if isinstance(_spec.get('breeds'), list) else _spec
ASSETS = os.path.dirname(os.path.dirname(os.path.abspath(ART)))
MATS = {m["name"]: m for m in json.load(open(os.path.join(ART, "materials.json")))["materials"]}
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene

def img(rel, nc=False):
    i = bpy.data.images.load(os.path.join(ART, rel) if not os.path.isabs(rel) else rel, check_existing=True)
    if nc: i.colorspace_settings.name = 'Non-Color'
    return i

def material(name, base_override=None, tint=(1,1,1)):
    spec = MATS.get(name, {})
    m = bpy.data.materials.new(name + "_pv"); m.use_nodes = True
    nt = m.node_tree; p = nt.nodes["Principled BSDF"]
    p.inputs["Roughness"].default_value = 1 - spec.get("smoothness", 0.3)
    base = base_override or spec.get("base")
    if base:
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = img(base)
        mix = nt.nodes.new("ShaderNodeMix"); mix.data_type = 'RGBA'; mix.blend_type = 'MULTIPLY'
        mix.inputs["Factor"].default_value = 1; mix.inputs[7].default_value = (*(c ** 2.2 for c in tint), 1)      # Unity reads a tint as sRGB
        nt.links.new(t.outputs["Color"], mix.inputs[6]); nt.links.new(mix.outputs[2], p.inputs["Base Color"])
        if spec.get("alphaClip", 0) > 0: nt.links.new(t.outputs["Alpha"], p.inputs["Alpha"])
        if spec.get("occlusion") and not spec.get("tile"):       # as in the game, a hollow mirrors no sky
            o = nt.nodes.new("ShaderNodeTexImage"); o.image = img(spec["occlusion"], True); half = nt.nodes.new("ShaderNodeMath"); half.operation = 'MULTIPLY'; half.inputs[1].default_value = 0.5
            nt.links.new(o.outputs["Color"], half.inputs[0]); nt.links.new(half.outputs[0], p.inputs["Specular IOR Level"])
        if spec.get("tile", 0) > 0:
            at = nt.nodes.new("ShaderNodeUVMap"); big = nt.nodes.new("ShaderNodeMapping"); big.inputs["Scale"].default_value = (spec["tile"],) * 3
            nt.links.new(at.outputs[0], big.inputs[0]); nt.links.new(big.outputs[0], t.inputs[0])
            if spec.get("occlusion"):       # the sky in the eye, held back by the lids
                o = nt.nodes.new("ShaderNodeTexImage"); o.image = img(spec["occlusion"], True); nt.links.new(big.outputs[0], o.inputs[0])
                half = nt.nodes.new("ShaderNodeMath"); half.operation = 'MULTIPLY'; half.inputs[1].default_value = 0.5
                nt.links.new(o.outputs["Color"], half.inputs[0]); nt.links.new(half.outputs[0], p.inputs["Specular IOR Level"])
        if spec.get("alphaClip"):
            c = nt.nodes.new("ShaderNodeMath"); c.operation = 'GREATER_THAN'; c.inputs[1].default_value = spec["alphaClip"]
            nt.links.new(t.outputs["Alpha"], c.inputs[0]); nt.links.new(c.outputs[0], p.inputs["Alpha"])
    elif spec.get("color"): p.inputs["Base Color"].default_value = (*(c ** 2.2 for c in spec["color"][:3]), 1)
    if spec.get("normal"):
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = img(spec["normal"], True)
        nm = nt.nodes.new("ShaderNodeNormalMap"); nm.inputs["Strength"].default_value = spec.get("normalScale", 1)
        nt.links.new(t.outputs["Color"], nm.inputs["Color"]); nt.links.new(nm.outputs["Normal"], p.inputs["Normal"])
    return m

def horse_space_edit(arm, bone, M_edit):
    pb = arm.pose.bones[bone]
    W = arm.matrix_world @ pb.matrix
    head = W.translation.copy()
    pb.matrix = arm.matrix_world.inverted() @ Matrix.Translation(head) @ M_edit @ Matrix.Translation(-head) @ W
    bpy.context.view_layer.update()

def find(arm, key):
    return [b.name for b in arm.pose.bones if key in b.name]

import numpy as np
def hair_style(o, b, arm):
    """Mane and tail cuts by breed (Dec 24), on the rest-pose hair mesh, before bones move. Same maths as
    BreedSetup.HairStyle. mane: "pulled" (shortened, neat), "roached" (cropped close, the Fjord).
    tail: "banged" (cut square above the hocks), "thin" (sparse, narrow below the dock).
    The rest pose grazes, so the mane is measured from the neck bones (its crest is "up" from the bone line)."""
    mane, tail = b.get("mane", ""), b.get("tail", "")
    if not mane and b.get("model") == "PaintHorse": mane = "grown"         # full length, run out at the withers (B1984)
    if not (mane or tail) or not any("hair" in s.material.name for s in o.material_slots): return
    mw = o.matrix_world; inv = mw.inverted(); aw = arm.matrix_world
    # The mane came without one of the neck bones, which carries up to half of the skin there (B1984): as the neck moved the
    # hair stood off it or sank in. Same as BreedSetup.NeckBones.
    for c in bpy.data.objects:
        if c.type == 'MESH' and c.parent == o.parent and c.vertex_groups and c.data.materials and "coat" in c.data.materials[0].name:
            for g in c.vertex_groups:
                if "Neck" in g.name and g.name not in o.vertex_groups: o.vertex_groups.new(name=g.name)
    gname = {g.index: g.name for g in o.vertex_groups}
    P, cls, dom = [], [], []
    for v in o.data.vertices:
        g = max(v.groups, key=lambda g: g.weight, default=None)
        n = gname.get(g.group, "") if g else ""
        P.append(np.array(mw @ v.co)); dom.append(n)
        cls.append(2 if "Tail" in n else 1 if any(k in n for k in ("Neck", "Hair", "Spine")) else 0)
    P = np.array(P); cls = np.array(cls)
    UP, SIDE = np.array([0.0, 0.0, 1.0]), np.array([1.0, 0.0, 0.0])
    def sstep(x): x = min(1.0, max(0.0, x)); return x * x * (3 - 2 * x)
    m = np.where(cls == 1)[0]
    if mane in ("pulled", "grown", "roached", "brush", "foal") and len(m):
        names = sorted({dom[i] for i in m if "Hair" not in dom[i]})
        segs = []
        for nm in names:
            bn = arm.data.bones.get(nm)
            if bn is None: continue
            h, t = np.array(aw @ bn.head_local), np.array(aw @ bn.tail_local)
            ax = t - h; L = max(1e-6, float(ax @ ax)); nrm = UP - (UP @ ax) / L * ax; nrm /= max(1e-6, np.linalg.norm(nrm))
            segs.append((h, ax, L, nrm))
        if segs:
            key, hn, hs, sg = {}, np.zeros(len(P)), np.zeros(len(P)), np.zeros(len(P), int)
            for i in m:
                best = None
                for k, (h, ax, L, nrm) in enumerate(segs):
                    u = min(1.0, max(0.0, float((P[i] - h) @ ax) / L)); q = P[i] - (h + ax * u); d = float(q @ q)
                    if best is None or d < best[0]: best = (d, k, u, q)
                _, k, u, q = best
                sg[i] = k; hn[i] = q @ segs[k][3]; hs[i] = q @ SIDE
                bk = (k, min(11, int(u * 12)))
                if (bk not in key or hn[i] > key[bk][0]) and not (mane in ("foal", "brush") and "Hair" in dom[i] and bk in key and "Hair" not in dom[key[bk][2]]):
                    key[bk] = (hn[i], hs[i], i)
                key.setdefault(("v", i), bk)
            crest = [(P[v[2]].copy(), segs[sg[v[2]]][3], v[2]) for kk, v in key.items() if kk[0] != "v"]
            if mane in ("pulled", "grown"):
                pull_mane(o, P, dom, segs, sg, SIDE, 0.55 if mane == "pulled" else 1.0)
                extra_ = comb_over(o, arm)
            for i in m if mane == "roached" else ():
                top, stop, _ = key[key[("v", i)]]
                keep = 0.3
                n2, s2 = top + (hn[i] - top) * keep, stop + (hs[i] - stop) * keep
                P[i] = P[i] + (n2 - hn[i]) * segs[sg[i]][3] + (s2 - hs[i]) * SIDE
    t_ = np.where(cls == 2)[0]
    if tail in ("banged", "thin", "foal") and len(t_):
        h1, h0 = P[t_, 2].max(), P[t_, 2].min(); span = max(1e-6, h1 - h0)
        if tail == "banged":
            cut = h1 - span * 0.5
            for i in t_:
                if P[i, 2] < cut: P[i, 2] = cut + (P[i, 2] - cut) * 0.1
        else:
            NB = 24; bi = np.clip(((h1 - P[:, 2]) / span * NB).astype(int), 0, NB - 1)
            cx, cy, cn = np.zeros(NB), np.zeros(NB), np.zeros(NB)
            for i in t_: cx[bi[i]] += P[i, 0]; cy[bi[i]] += P[i, 1]; cn[bi[i]] += 1
            cn = np.maximum(cn, 1); cx /= cn; cy /= cn
            for i in t_:
                f = 1.0 - (0.35 if tail == "foal" else 0.55) * sstep(((h1 - P[i, 2]) / span) / 0.3)
                P[i, 0] = cx[bi[i]] + (P[i, 0] - cx[bi[i]]) * f; P[i, 1] = cy[bi[i]] + (P[i, 1] - cy[bi[i]]) * f
    for v, p in zip(o.data.vertices, P): v.co = inv @ Vector(tuple(p))
    print("hair style", b.get("name"), mane, tail)
    if mane in ("pulled", "grown") and len(m) and segs: return extra_
    if mane == "brush" and len(m) and segs:
        return foal_fuzz(o, arm, crest, gname, m, cls, True)
    if mane == "foal" and len(m) and segs:
        return foal_fuzz(o, arm, crest, gname, m, cls)


MANE = {}        # the mane points of each hair mesh: in a breed's shape they go where the coat under them goes


def pull_mane(o, P, dom, segs, sg, SIDE, keep=0.55):
    """A pulled mane (B1984): each lock is shortened as one piece toward its own root. Shortened point by point, the locks
    behind the ears, which hang partly from the head, were torn into a loose tuft. Same maths as BreedSetup.PullMane."""
    par = list(range(len(P)))
    def f(a):
        while par[a] != a: par[a] = par[par[a]]; a = par[a]
        return a
    at = {}
    for i, p in enumerate(P):
        k = tuple(np.round(p, 5)); par[f(i)] = f(at.setdefault(k, i))
    for e in o.data.edges: par[f(e.vertices[0])] = f(e.vertices[1])
    locks = {}
    for i in range(len(P)): locks.setdefault(f(i), []).append(i)
    cut = []
    for v in locks.values():
        v = np.array(v)
        if any("Tail" in dom[i] for i in v): continue
        near = [min(range(len(segs)), key=lambda k: float(np.sum((P[i] - segs[k][0] - segs[k][1] * min(1, max(0, float((P[i] - segs[k][0]) @ segs[k][1]) / segs[k][2]))) ** 2))) for i in v]
        nrm = sum(segs[k][3] for k in near); nrm = nrm / np.linalg.norm(nrm)
        h = P[v] @ nrm; root = P[v[np.argsort(-h)[:max(1, len(v) // 6)]]].mean(0)
        cut.append((v, nrm, root, any("Neck" in dom[i] or "Spine" in dom[i] or "Hair" in dom[i] for i in v), any("Spine" in dom[i] for i in v)))
    # Along the crest, from the poll to the withers: there the locks get shorter still and lie close, so the mane runs out.
    poll = np.mean([c[2] for c in cut if not c[4] and not c[3]], axis=0); end = np.mean([c[2] for c in cut if c[4]], axis=0)
    way = end - poll; way /= np.linalg.norm(way); last = max(c[2] @ way for c in cut); L = last - min(c[2] @ way for c in cut)
    mid = np.mean([c[2] @ SIDE for c in cut if c[3]])
    small = lambda c: np.ptp(P[c[0]] @ SIDE) < (0.07 if c[3] else 0.1) * L
    whole = [(c[0], c[1], c[2], P[c[0]].copy()) for c in cut if not small(c)]
    fall = np.sign(sum((w[3].mean(0) - w[2]) @ SIDE for w in whole))       # the side the mane hangs on
    hide = next(c for c in bpy.data.objects if c.type == 'MESH' and c.parent == o.parent and c.vertex_groups and c.data.materials and "coat" in c.data.materials[0].name)
    from mathutils import kdtree
    hw = hide.matrix_world; hn = hw.inverted().transposed().to_3x3()
    CP = [hw @ v.co for v in hide.data.vertices]; CN = [(hn @ v.normal).normalized() for v in hide.data.vertices]
    tree = kdtree.KDTree(len(CP))
    for i, p in enumerate(CP): tree.insert(p, i)
    tree.balance()
    MANE[o.name] = {int(i) for c in cut for i in c[0]}
    COMB[o.name] = (P, cut, segs, SIDE, way, last, L, mid, fall, CP, CN, tree, hide, keep)
    for nth, c in enumerate(cut):
        v, nrm, root = c[0], c[1], c[2]
        if small(c):
            at = P[v].mean(0)
            if (at @ SIDE - mid) * fall < 0.03 * L:                # the short fringe along the crest, or the forelock
                for i in v:                                        # over the withers it sinks into the coat
                    stands = min(1.0, max(0.0, ((last - P[i] @ way) / L - 0.10) / 0.08))
                    if stands >= 1: continue
                    p = Vector(P[i]); near = tree.find_n(p, 4); ws = [1 / (q * q + 1e-8) for _, _, q in near]
                    n_ = sum((CN[k] * w for (_, k, _), w in zip(near, ws)), Vector()).normalized()
                    out = sum((p - CP[k]).dot(n_) * w for (_, k, _), w in zip(near, ws)) / sum(ws)
                    P[i] = np.array(p + n_ * ((1 - stands) * (-0.03 * L - max(out, 0))))
                continue
            # A loose piece of a lock goes with the lock it lies on.
            near = min(whole, key=lambda w: float(((w[3] - at) ** 2).sum(1).min())); nrm, root = near[1], near[2]
        x = (last - root @ way) / L
        t = min(1.0, max(0.0, x / (0.28 if keep < 1 else 0.75))); t = t * t * (3 - 2 * t); k = min(1.0, max(0.0, (x - 0.06) / 0.1))
        down = min(1.0, max(0.0, x / 0.55)); down = 1 - down * down * (3 - 2 * down)
        across, along = keep * (0.35 + 0.65 * t) * k, (0.3 + 0.7 * t) * k
        d = P[v] - root; flat = np.outer(d @ nrm, nrm) + np.outer(d @ SIDE, SIDE)
        top = v[np.argsort(-(P[v] @ nrm))[:max(1, len(v) // 6)]]
        P[v] = root - nrm * (0.035 * L * down) + flat * across + (d - flat) * along       # and down onto the skin
        # The loose strand bones carry a lock's end a hand's width from its root. The shorter a lock, the more all of it
        # goes with the bones its root hangs on.
        loose = min(1.0, max(0.0, x / 0.75)); loose = (loose * loose * (3 - 2 * loose)) ** 2 * keep
        if loose < 0.999:
            gn = {g.index: g.name for g in o.vertex_groups}; held = {}
            for i in top:
                for g in o.data.vertices[int(i)].groups:
                    if "Hair" not in gn[g.group]: held[gn[g.group]] = held.get(gn[g.group], 0) + g.weight
            if held:
                all_ = sum(held.values())
                for i in v:
                    mix = {n_: w / all_ * (1 - loose) for n_, w in held.items()}
                    for g in o.data.vertices[int(i)].groups: mix[gn[g.group]] = mix.get(gn[g.group], 0) + g.weight * loose
                    for n_, w in mix.items(): o.vertex_groups[n_].add([int(i)], w, 'REPLACE')
        # A shortened lock can cut through the neck: every point of it stays outside the coat.
        clear = (0.004 + 0.008 * ((nth * 7) % 11) / 10) * L
        for i in v:
            at = Vector(P[i]); near = tree.find_n(at, 4); ws = [1 / (q * q + 1e-8) for _, _, q in near]
            n_ = sum((CN[k] * w for (_, k, _), w in zip(near, ws)), Vector()).normalized()
            out = sum((at - CP[k]).dot(n_) * w for (_, k, _), w in zip(near, ws)) / sum(ws)
            if out < clear: P[i] = np.array(at + n_ * (clear - out))


COMB = {}


def comb_over(o, arm):
    """The top of the mane (B1984): from the side the mane does not hang on, the crest was a row of blunt slabs, the
    tops of its locks. They are brought down to one even, rounded line. Strands laid over them looked like a
    flat strip from the saddle, so there are none. Then the forelock. Same maths as BreedSetup.CombOver."""
    P, cut, segs, SIDE, way, last, L, mid, fall, CP, CN, tree, coat, keep = COMB.pop(o.name)
    cg = {g.index: g.name for g in coat.vertex_groups}; known = {g.name for g in o.vertex_groups}
    hold = [sum(x.weight for x in v.groups if cg.get(x.group) in known) > 0.5 for v in coat.data.vertices]      # not the ears: the hair has none of their bones
    from mathutils import kdtree
    tree = kdtree.KDTree(sum(hold)); [tree.insert(CP[i], i) for i in range(len(CP)) if hold[i]]; tree.balance()
    CPe = np.array([tuple(p) for p in CP]); CPa = CPe[hold]; up_ = lambda p: segs[min(range(len(segs)), key=lambda k: float(np.sum((p - segs[k][0] - segs[k][1] * min(1, max(0, float((p - segs[k][0]) @ segs[k][1]) / segs[k][2]))) ** 2)))][3]
    first = last - L; S = 60; skin, ups, who = [], [], []
    roots = np.array([c[2] for c in cut if c[3]]); rs = (last - roots @ way) / L
    for q in range(S + 1):
        x = 0.08 + 0.92 * q / S; near = np.argsort(np.abs(rs - x))[:8]; b = roots[near].mean(0)
        b = b + way * (last - x * L - b @ way) + SIDE * (mid - b @ SIDE); nrm = up_(b); a = way - nrm * (way @ nrm); a /= np.linalg.norm(a)
        D = CPa - b; u, w = np.abs(D @ a), np.abs(D @ SIDE); h = D @ nrm
        for r in (0.03, 0.05, 0.08):
            ok = np.where((u < r * L) & (w < r * L) & (np.abs(h) < 0.2 * L))[0]
            if len(ok): break
        k = ok[int(np.argmax(h[ok]))] if len(ok) else -1
        skin.append(b + nrm * (h[k] if k >= 0 else 0)); ups.append(nrm); who.append(int(k))
    skin, ups = np.array(skin), np.array(ups)
    def even(v, n):
        for _ in range(n): w = v.copy(); w[1:-1] = (v[:-2] + v[1:-1] + v[2:]) / 3; v = w
        return v
    skin = even(skin, 4); ups = even(ups, 6); ups /= np.linalg.norm(ups, axis=1)[:, None]
    hair = np.array(sorted({int(i) for c in cut for i in c[0]}))
    X = np.clip(((last - P[hair] @ way) / L - 0.08) / 0.92 * S, 0, S - 1e-4); Q = X.astype(int); F = (X - Q)[:, None]
    base = skin[Q] * (1 - F) + skin[Q + 1] * F; nr = ups[Q] * (1 - F) + ups[Q + 1] * F
    H = ((P[hair] - base) * nr).sum(1); W = (P[hair] - base) @ SIDE * fall       # + on the side the mane hangs on
    line = np.zeros(S + 1)
    for q in range(S + 1):
        on = H[(np.abs(X - q) < 2.5) & (np.abs(W) < 0.05 * L)]
        line[q] = np.percentile(on, 70) if len(on) else 0.01 * L
    line = np.minimum(even(line, 12), 0.05 * L)
    top = line[Q] * (1 - F[:, 0]) + line[Q + 1] * F[:, 0] 
    # The top is round, like the crest under it: flat, it was a strip of square ends to a rider looking down on it.
    # Over the withers the mane lies out flat, so there only the far side rounds off.
    flat = np.clip((X / S - 0.05) / 0.3, 0, 1); flat = flat * flat * (3 - 2 * flat); W = np.clip(W, -0.05 * L, 0.035 * L)
    top = top - W ** 2 / L * np.where(W > 0, 20 * flat, 45); over = np.maximum(0, H - top)
    P[hair] -= nr * (over * 0.9)[:, None]
    print("comb line", np.round(line[::6] / L, 3), "over", int((over > 0.002 * L).sum()), "L", round(L, 3))
    def out(p):
        v = Vector(p); near = tree.find_n(v, 4); ws = [1 / (q * q + 1e-8) for _, _, q in near]
        n_ = sum((CN[k] * w for (_, k, _), w in zip(near, ws)), Vector()).normalized()
        return sum((v - CP[k]).dot(n_) * w for (_, k, _), w in zip(near, ws)) / sum(ws), np.array(n_), [(k, w) for (_, k, _), w in zip(near, ws)]
    def held(near):
        # the bones of the four nearest points of the coat: on one point's alone, hair sank into the neck or stood off it as it moved
        got = {}
        for k, w in near:
            for t in coat.data.vertices[k].groups:
                if cg.get(t.group) in known: got[cg[t.group]] = got.get(cg[t.group], 0) + t.weight * w
        tot = sum(got.values()) or 1
        return [(m, w / tot) for m, w in sorted(got.items(), key=lambda m: -m[1])[:4]]
    rnd = Lcg(11); verts, faces, uvs, groups, norms = [], [], [], [], []
    # The forelock: the scraps between the ears go under the skin, and long hair from the poll falls over the forehead.
    for c in cut:
        if c[3] and (last - P[c[0]].mean(0) @ way) / L < 0.93: continue
        for i in c[0]:
            d, face, _ = out(P[i]); P[i] = P[i] + face * (-0.02 * L - max(d, 0))
    most = [cg[max(v.groups, key=lambda g: g.weight).group] if len(v.groups) else "" for v in coat.data.vertices]
    def mean(key): on = [i for i, n in enumerate(most) if key in n]; return CPe[on].mean(0)
    ears, eyes = (mean("L_Ear"), mean("R_Ear")), (mean("L_Eye"), mean("R_Eye"))      # the head is turned in the rest pose
    ACROSS = ears[1] - ears[0]; ACROSS /= np.linalg.norm(ACROSS)
    STEPS = 7; long = 0.33 if keep >= 1 else 0.25; mids = []
    p = (ears[0] + ears[1]) / 2; go = (eyes[0] + eyes[1]) / 2 - p; on = p; p = p - go / np.linalg.norm(go) * 0.05 * L
    for n in range(STEPS + 1):
        d, face, _ = out(p); p = p + face * (0.006 * L - d); p = p + ACROSS * ((on - p) @ ACROSS); mids.append((p, face))
        go = go - face * (go @ face); go = go / np.linalg.norm(go); p = p + go * long * L / STEPS
    for j in range(FORELOCK):
        s0 = (2 * (j + rnd()) / FORELOCK - 1); size = (0.55 + 0.45 * rnd()) * (1 - 0.25 * abs(s0)); wide = 0.011 * L * (0.7 + 0.6 * rnd()); bend = (rnd() - 0.5) * 0.045 - 0.018 * s0; high = 0.004 + 0.012 * rnd(); strip = 0.43 if rnd() < 0.5 else 0.012
        i0 = len(verts)
        for n in range(STEPS + 1):
            u = n / STEPS; f = u * size * STEPS; q = min(STEPS - 1, int(f)); g = f - q
            b = mids[q][0] * (1 - g) + mids[q + 1][0] * g; face = mids[q][1] * (1 - g) + mids[q + 1][1] * g
            s = s0 * (0.014 + 0.020 * math.sin(math.pi * min(1, u * 1.1)) ) + bend * u * u
            p = b + ACROSS * s * L; d, face, k = out(p); p = p + face * ((-0.012 if n == 0 else high * (0.1 + math.sin(math.pi * min(1, u * 1.1)) ** 2) + 0.002) * L - d)        # its root is under the skin
            look = face + ACROSS * s * 12; look = look / np.linalg.norm(look); w = wide * (1 - 0.35 * u)
            gs = held(k)
            for e in (-1, 1):
                verts.append(p + ACROSS * w * e); norms.append(tuple(look)); groups.append(gs)
                uvs.append((strip + 0.375 * u, 0.702 if e < 0 else 0.818))
            if n: faces.append((i0 + 2 * n - 2, i0 + 2 * n - 1, i0 + 2 * n + 1, i0 + 2 * n))
    # The undercoat of the mane: close to the neck, under the locks, so no bare skin shows where two locks part. It is as
    # long as the mane is there, and runs out at the withers with it.
    deep = np.zeros(S + 1); H = ((P[hair] - base) * nr).sum(1); W = (P[hair] - base) @ SIDE * fall
    for q in range(S + 1):
        on = -H[(np.abs(X - q) < 3) & (W > 0)]
        deep[q] = np.clip(np.percentile(on, 85), 0, 0.3 * L) if len(on) else 0
    deep = even(np.array([deep[max(0, q - 5):q + 6].max() for q in range(S + 1)]), 14); r = np.clip(np.arange(S + 1) / S / 0.6, 0, 1); deep = np.maximum(deep, 0.85 * deep.max() * r * r * (3 - 2 * r))
    for j in range(UNDER + FILL):
        thin = j >= UNDER; x = (0.13 + 0.36 * (j - UNDER + 1.6 * rnd()) / FILL if thin else 0.20 + 0.72 * (j + rnd()) / UNDER) * S; q = min(S - 1, int(x)); g = x - q; up = ups[q] * (1 - g) + ups[q + 1] * g
        size = (deep[q] * (1 - g) + deep[q + 1] * g) * ((1.15 if keep >= 1 else 0.75) + 0.40 * rnd()) * (min(1, 0.35 + 4 * (x / S - 0.14)) if thin else 1); wide = 0.020 * L * (0.75 + 0.5 * rnd()); lean = (rnd() - 0.5) * (0.5 if thin else 0.10); high = 0.002 + 0.0025 * rnd(); strip = 0.43 if rnd() < 0.5 else 0.012
        if size < 0.02 * L: continue
        p = skin[q] * (1 - g) + skin[q + 1] * g; go = SIDE * fall + way * lean; go = go / np.linalg.norm(go); i0 = len(verts)
        if thin: p = p + SIDE * fall * (0.014 * rnd() - 0.008) * L
        for n in range(STEPS + 1):
            u = n / STEPS; d, face, k = out(p); p = p + face * ((-0.008 if n == 0 else high + (0.003 if thin else 0)) * L - d)
            go = go - up * 0.25 + way * lean * 0.2; go = go - face * (go @ face); go = go / np.linalg.norm(go); wid = np.cross(face, go); w = wide * (1 - 0.25 * u) * ((0.05 if n == 0 else 0.25 if n == 1 else 0.45) if thin else 1)
            gs = held(k)
            for e in (-1, 1):
                verts.append(p + wid * w * e); norms.append(tuple(face)); groups.append(gs)
                uvs.append((strip + 0.375 * u, 0.702 if e < 0 else 0.818))
            if n: faces.append((i0 + 2 * n - 2, i0 + 2 * n, i0 + 2 * n + 1, i0 + 2 * n - 1))
            p = p + go * size / STEPS
    # Toward the withers the locks lay out flat, loose slabs off the neck in front of the saddle. There they are laid down on
    # the coat, closer the nearer the mane is to its end, and their square tops go under the skin.
    hung = [c for c in cut if c[3] and (last - P[c[0]].mean(0) @ way) / L < 0.93]; own = {int(i) for c in hung for i in c[0]}; stray = {int(i) for c in hung for i in c[0] if ((last - P[c[0]].mean(0) @ way) / L - 0.08) / 0.92 < 0.15 or float((P[c[0]].mean(0) - base[0]) @ SIDE) * fall < -0.03 * L}
    for h, i in enumerate(hair):
        z = X[h] / S; i = int(i)
        if i not in own: continue
        z = z * z * (3 - 2 * z); d, face, k = out(P[i]); s = float((P[i] - base[h]) @ SIDE) * fall / L
        root = min(1, max(0, (0.010 - s) / 0.018)); root = root * root * (3 - 2 * root)
        want = max(d, 0.004 * L) * (0.45 + 0.55 * z); want = min(want, (0.016 + 0.04 * z) * L) * (1 - root * (1 - z ** 4)) - 0.012 * L * root * (1 - z ** 4)
        if i in stray: want = -0.02 * L
        P[i] = P[i] + face * (want - d)
        # and the hair moves with the skin under it: all of it at the withers, farther up its top, while the ends swing
        loose = min(1, max(0, (0.01 - float((P[i] - base[h]) @ nr[h]) / L) / 0.09)); loose = z * loose * loose * (3 - 2 * loose)
        mine = {o.vertex_groups[g.group].name: g.weight for g in o.data.vertices[i].groups}; skin_ = dict(held(k))
        a_, b_ = sum(mine.values()) or 1, sum(skin_.values())
        if b_ <= 0: continue
        for nm in set(mine) | set(skin_): o.vertex_groups[nm].add([i], mine.get(nm, 0) / a_ * loose + skin_.get(nm, 0) / b_ * (1 - loose), 'REPLACE')
    me = bpy.data.meshes.new("CombOver"); me.from_pydata([tuple(x) for x in verts], [], faces); me.update()
    for poly in me.polygons: poly.use_smooth = True
    me.normals_split_custom_set_from_vertices(norms)
    uvl = me.uv_layers.new()
    for poly in me.polygons:
        for li in poly.loop_indices: uvl.data[li].uv = uvs[me.loops[li].vertex_index]
    ob = bpy.data.objects.new("CombOver", me); bpy.context.scene.collection.objects.link(ob)
    ob.parent = arm; ob.matrix_parent_inverse = arm.matrix_world.inverted()
    for vi, gs in enumerate(groups):
        for nm, wt in gs: (ob.vertex_groups.get(nm) or ob.vertex_groups.new(name=nm)).add([vi], wt, 'REPLACE')
    md = ob.modifiers.new("arm", 'ARMATURE'); md.object = arm
    ob.data.materials.append(o.material_slots[0].material)
    return ob


FORELOCK, UNDER, FILL = 18, 46, 60


def crest_line(crest):
    """The crest points in order along the neck, smoothed, with their distance along it."""
    pts = np.array([c[0] for c in crest]); ax = pts - pts.mean(0)
    d = np.linalg.svd(ax, full_matrices=False)[2][0]
    order = np.argsort(ax @ d); crest = [crest[i] for i in order]; pts = pts[order]
    sm = pts.copy()
    for i in range(1, len(pts) - 1): sm[i] = (pts[i - 1] + pts[i] + pts[i + 1]) / 3
    cum = np.concatenate([[0], np.cumsum(np.linalg.norm(np.diff(sm, axis=0), axis=1))])
    return crest, sm, cum


def foal_fuzz(o, arm, crest, gname, mane, cls, standing=False):
    """A young foal's mane (B1984): no long hair yet, only soft short tufts standing up along the crest, uneven and
    leaning every way. The grown mane and forelock are taken off; the tufts run on between the ears. Cards use the hair
    picture's block of short tufts (roots at u 0.985, tips at u 0.815, v 0.65 to 0.95). Same maths as
    BreedSetup.FoalFuzz. standing: the Fjord's grown mane, cut to stand up, with its long forelock."""
    crest, sm, cum = crest_line(crest)
    if standing:            # one line from poll to withers, not the wandering one the old mane's locks leave
        up = np.array([c[1] for c in crest]); last = len(sm) - 1
        for _ in range(40):
            was, old = sm.copy(), up.copy(); sm[1:-1, 0] = (was[:-2, 0] + was[2:, 0]) / 2
            up[1:-1] = old[:-2] + old[1:-1] + old[2:]; up /= np.linalg.norm(up, axis=1, keepdims=True)
        crest = [(c[0], u, c[2]) for c, u in zip(crest, up)]
    # Start at the poll: a little ahead of the old crest, and for a foal on between the ears, in place of a forelock.
    last = len(sm) - 1
    brow = np.mean([np.array(o.matrix_world @ v.co) for v, k in zip(o.data.vertices, cls) if k == 0], axis=0)
    first = np.linalg.norm(sm[0] - brow) < np.linalg.norm(sm[-1] - brow); a, c = (0, len(sm) // 5) if first else (last, last - len(sm) // 5)
    d = sm[a] - sm[c]; sm[a] = sm[a] + d / np.linalg.norm(d) * (.1 if standing else .14) * np.linalg.norm(sm[0] - sm[-1])
    cum = np.concatenate([[0], np.cumsum(np.linalg.norm(np.diff(sm, axis=0), axis=1))])
    L = cum[-1]
    gone = set(int(i) for i in mane) | (set() if standing else set(i for i in range(len(cls)) if cls[i] == 0))
    import bmesh
    bm = bmesh.new(); bm.from_mesh(o.data); bm.verts.ensure_lookup_table()
    N, SHEETS = (150, 7) if standing else (120, 5)
    H = (0.11 if standing else 0.062) * L; loose = .25 if standing else .7; W = (.03 if standing else .024) * L; SIDE = np.array([1.0, 0.0, 0.0])
    # The tufts grow from the skin: the top of the coat under each step of the crest, with that skin's own weights.
    # The hair's own crest sits above the skin, and short hair rooted there shows daylight under it.
    coat = next(c for c in bpy.data.objects if c.type == 'MESH' and c.parent == o.parent and c.vertex_groups and c.data.materials and "coat" in c.data.materials[0].name)
    cw = coat.matrix_world; cg = {g.index: g.name for g in coat.vertex_groups}; known = set(gname.values())
    CP = np.array([cw @ v.co for v in coat.data.vertices])
    STEPS = 60; skin, who = [], []
    def line(t): return np.array([np.interp(t, cum, sm[:, k]) for k in range(3)])
    def along(t):
        a = line(min(L, t + 0.03 * L)) - line(max(0.0, t - 0.03 * L)); return a / max(1e-6, np.linalg.norm(a))
    for q in range(STEPS + 1):
        t = L * q / STEPS; b = line(t); a = along(t); nrm = crest[int(np.argmin(np.abs(cum - t)))][1]
        D = CP - b; u, w = np.abs(D @ a), np.abs(D @ SIDE); up = D @ nrm
        for r in (0.03, 0.05, 0.08):
            ok = np.where((u < r * L) & (w < r * L) & (np.abs(up) < 0.2 * L))[0]
            if len(ok): break
        if not len(ok): skin.append(b); who.append(None); continue
        k = ok[int(np.argmax(up[ok]))]
        skin.append(b + nrm * up[k]); who.append(int(k))
    skin = np.array(skin); smooth = skin.copy()
    for _ in range(3): smooth[1:-1] = (smooth[:-2] + smooth[1:-1] + smooth[2:]) / 3
    def weights(k):
        gs = [(cg[g.group], g.weight) for g in coat.data.vertices[k].groups if cg.get(g.group) in known]
        tot = sum(w for _, w in gs); return [(n, w / tot) for n, w in gs] if tot > 0 else []
    rnd = Lcg(7)
    def fade(u):            # u: 0 at the withers, 1 at the poll. A foal's mane runs out at the withers and is short between the ears
        x = min(1, u / .45); return (.22 + .78 * x * x * (3 - 2 * x)) * (1 - .62 * max(0, (u - .6) / .4) ** 1.5)
    verts, faces, uvs, groups = [], [], [], []
    for j in range(N):
        for sheet in range(SHEETS):
            t = (j + rnd()) / N; f = t * STEPS; q = min(STEPS - 1, int(f))
            b = smooth[q] + (smooth[q + 1] - smooth[q]) * (f - q)
            k = who[min(STEPS, int(f + 0.5))]
            if k is None: continue
            nrm = crest[int(np.argmin(np.abs(cum - t * L)))][1]; a = along(t * L)
            s = (sheet - (SHEETS - 1) * 0.5) / ((SHEETS - 1) * 0.5)
            h = H * (0.5 + 0.5 * math.sqrt(math.sin(math.pi * t))) * (0.9 + 0.2 * rnd()) if standing else H * fade(1 - t if first else t) * (0.75 + 0.5 * rnd())
            u = 1 - t if first else t; deep = 0.3 * h if standing else 0.3 * H + 0.03 * L * max(0, (u - .7) / .3)      # the poll falls away between the ears
            root = b - nrm * (deep + 0.006 * L * abs(s)) + SIDE * s * (0.02 if standing else 0.014) * L
            tip = b + nrm * h * (1 - 0.25 * abs(s)) + SIDE * h * ((0.12 if standing else 0.55) * s + 0.5 * loose * (rnd() - 0.5)) + a * h * 0.9 * loose * (rnd() - 0.5)
            w = a * W * 0.5 * (0.7 + 0.6 * rnd()) + SIDE * W * 0.3 * (rnd() - 0.5)
            v0 = 0.65 + 0.23 * rnd(); i0 = len(verts)
            verts += [root - w, root + w, tip + w * 0.7, tip - w * 0.7]; groups += [weights(k)] * 4
            uvs += [(0.985, v0), (0.985, v0 + 0.07), (0.815, v0 + 0.07), (0.815, v0)]
            faces += [(i0, i0 + 1, i0 + 2, i0 + 3)]
    # The grown mane goes, and a foal's forelock with it; a standing mane's forelock is drawn in a little toward the poll.
    ends = (sm[0], sm[-1])
    lock = [i for i in range(len(cls)) if cls[i] == 0]
    if lock and standing:
        mw = o.matrix_world; inv = mw.inverted()
        LP = {i: np.array(mw @ o.data.vertices[i].co) for i in lock}
        mean = sum(LP.values()) / len(LP)
        poll = min(ends, key=lambda e: np.linalg.norm(e - mean))
        near = sorted(lock, key=lambda i: np.linalg.norm(LP[i] - poll))[:max(1, len(lock) // 10)]
        at = sum(LP[i] for i in near) / len(near)
        for i in lock: bm.verts[i].co = inv @ Vector(tuple(at + (LP[i] - at) * 0.9))
    bmesh.ops.delete(bm, geom=[bm.verts[i] for i in gone], context='VERTS')
    bm.to_mesh(o.data); bm.free()
    me = bpy.data.meshes.new("FoalFuzz"); me.from_pydata([tuple(x) for x in verts], [], faces); me.update()
    uvl = me.uv_layers.new()
    for poly in me.polygons:
        for li in poly.loop_indices: uvl.data[li].uv = uvs[me.loops[li].vertex_index]
    ob = bpy.data.objects.new("FoalFuzz", me); bpy.context.scene.collection.objects.link(ob)
    ob.parent = arm; ob.matrix_parent_inverse = arm.matrix_world.inverted()
    for vi, gs in enumerate(groups):
        for nm, wt in gs:
            g = ob.vertex_groups.get(nm) or ob.vertex_groups.new(name=nm); g.add([vi], wt, 'REPLACE')
    md = ob.modifiers.new("arm", 'ARMATURE'); md.object = arm
    ob.data.materials.append(o.material_slots[0].material)
    print("foal fuzz", len(faces), "tufts,", len(gone), "mane points off,", len(lock), "forelock points")
    return ob


class Lcg:
    """The same small random numbers as BreedSetup.FoalFuzz, so the preview and the game show the same tufts."""
    def __init__(self, seed): self.x = seed
    def __call__(self):
        self.x = (self.x * 1103515245 + 12345) & 0x7FFFFFFF
        return (self.x >> 8) % 10000 / 10000.0


OUT_FLAP = 0.2        # the stirrup flaps go out a little farther than the coat, or a wide barrel comes through them


EVEN = .14        # BreedSetup.Even: how far along the harness the breed's moves are evened out, m
def follow_hide(o, was, moved, only=None):
    """Tack goes where the coat under it goes, the same maths as BreedSetup.FollowHide. was and moved: the coat's points
    before the breed's shape and how far each went."""
    from mathutils import kdtree
    t = kdtree.KDTree(len(was))
    for i, p in enumerate(was): t.insert(p, i)
    t.balance(); mw = o.matrix_world; inv = mw.inverted(); rest = np.array([tuple(mw @ v.co) for v in o.data.vertices])
    for v in o.data.vertices:
        if only is not None and v.index not in only: continue
        p = mw @ v.co; near = t.find_n(p, 6); least = near[0][2] ** 2 * .05 + 1e-10; w = [1 / (d * d + least) for _, _, d in near]
        v.co = inv @ (p + sum((moved[i] * k for (_, i, _), k in zip(near, w)), Vector()) / sum(w) * (1 + OUT_FLAP * sum(g.weight for g in v.groups if "Stirrup" in o.vertex_groups[g.group].name)))
    if o.name.startswith("Harness") and not os.environ.get("UNEVEN"):          # BreedSetup.EvenMoves
        e = np.array([tuple(mw @ v.co) for v in o.data.vertices]); m = e - rest; out = m.copy()
        for i in range(len(e)):
            d = ((rest - rest[i]) ** 2).sum(1); k = d < EVEN ** 2; w = np.exp(-d[k] / (EVEN / 2) ** 2); out[i] = (m[k] * w[:, None]).sum(0) / w.sum()
        for v, p in zip(o.data.vertices, rest + out): v.co = inv @ Vector(p)


def fit_straps(o, file="Assets/Ranch/Data/western_straps.json"):
    """The Western saddle's belly straps as the game has them: BreedSetup.FitStraps."""
    from mathutils import kdtree
    d = json.load(open(file)); F, T = np.array(d["from"]).reshape(-1, 3), np.array(d["to"]).reshape(-1, 3); t = kdtree.KDTree(len(F)); n = 0
    for i, p in enumerate(F): t.insert(p, i)
    t.balance(); reach = 1e-4 * np.linalg.norm(np.array(d["max"]) - np.array(d["min"]))
    for v in o.data.vertices:
        _, i, far = t.find(v.co)
        if far > reach: continue
        v.co = T[i]; n += 1
        for g in list(v.groups): o.vertex_groups[g.group].remove([v.index])
        for b, w in zip(d["b"][4 * i:4 * i + 4], d["w"][4 * i:4 * i + 4]):
            if w > 0: (o.vertex_groups.get(d["bones"][b]) or o.vertex_groups.new(name=d["bones"][b])).add([v.index], w, 'ADD')
    print("straps fitted", n)


def worn(arm, name, file="Assets/Ranch/Data/tack_sets.json"):
    """A piece of tack that the game makes itself (RanchSceneBuilder.Tack.cs): the woven blanket it always puts under the
    Western saddle, or the English set (TACK=english)."""
    d = json.load(open(file)); m = next(x for x in d["meshes"] if x["name"] == name); V = np.array(m["v"]).reshape(-1, 3); U = np.array(m["uv"]).reshape(-1, 2); F, mi = [], []
    me = bpy.data.meshes.new(name); own = {"tack_pad": "tack_pad_navy", "bridle": "tack_english_black"}
    for k, sub in enumerate(m["subs"]):
        T = np.array(sub["t"]).reshape(-1, 3); F += [tuple(int(i) for i in t) for t in T]; mi += [k] * len(T); nm = own.get(sub["mat"], sub["mat"]); me.materials.append(material(nm, None, tuple(MATS[nm]["color"][:3])))
    me.from_pydata([tuple(p) for p in V], [], F); uv = me.uv_layers.new()
    for l in me.loops: uv.data[l.index].uv = U[l.vertex_index]
    for p, k in zip(me.polygons, mi): p.use_smooth = True; p.material_index = k
    o = bpy.data.objects.new(name, me); bpy.context.scene.collection.objects.link(o)
    for i in range(len(V)):
        for b, w in zip(m["b"][4 * i:4 * i + 4], m["w"][4 * i:4 * i + 4]):
            if w > 0: (o.vertex_groups.get(d["bones"][b]) or o.vertex_groups.new(name=d["bones"][b])).add([i], w, 'ADD')
    o.parent = arm; o.matrix_parent_inverse = arm.matrix_world.inverted(); o.modifiers.new("arm", 'ARMATURE').object = arm
    return o


REAR = float(os.environ.get("REAR", "0.3"))
def HAUNCH(nm, u):
    """How much of the breed's width a hind leg's outer side takes, and how little of the thick legs' sideways growth."""
    A, B, F = json.loads(os.environ.get("HIP", "[0.5, 0.75, 1.0]"))
    if "Thing" in nm: return A + (B - A) * u, F
    if "Calf" in nm: x = min(1, u / 0.8); x = 1 - x * x * (3 - 2 * x); return B * x, F * x
    return 0.0, 0.0

def shape_mesh(o, arm, b, R):
    BODY, NECKB, LEGB = R['body'], R['neck'], R['legs']
    """Breed body shape: wider/deeper barrel, thicker neck and legs. Pushes each vertex away from the bones
    it is skinned to (perpendicular to the bone), weighted by its skin weights. Same maths as HorseBreed.cs."""
    wide, neck, legs = b.get("wide", 1.0), b.get("neck", 1.0), b.get("legs", 1.0)
    deep = b.get("deep", wide)
    if wide == neck == legs == deep == 1.0: return
    mw = o.matrix_world; inv = mw.inverted(); aw = arm.matrix_world
    seg = {bn.name: (np.array(aw @ bn.head_local), np.array(aw @ bn.tail_local)) for bn in arm.data.bones}
    gname = {g.index: g.name for g in o.vertex_groups}
    spine_z = np.mean([h[2] for n_, (h, t) in seg.items() if any(k in n_ for k in BODY[:1])])
    # Rounded barrel, as BreedSetup.BreedMesh (Dec 23): widen most at mid height, deepen most on the centerline.
    lows, sides, alongs = [], [], []   # -Y is ahead of the horse
    for v in o.data.vertices:
        gs = [(gname.get(g.group), g.weight) for g in v.groups]
        gs = [x for x in gs if x[0]]
        if not gs: continue
        top = max(gs, key=lambda x: x[1])
        if top[1] >= 0.5 and any(k in top[0] for k in BODY):
            pw = mw @ v.co; lows.append(pw.z); sides.append(abs(pw.x)); alongs.append(-pw.y)
    low = min(lows) if lows else spine_z - 0.3
    if low >= spine_z: low = spine_z - 0.3
    mid, half, max_side = 0.5 * (spine_z + low), max(1e-4, 0.5 * (spine_z - low)), max(sides) if sides else 1.0
    rear, front = (min(alongs), max(alongs)) if alongs else (-1.0, 1.0)
    blen = max(1e-4, front - rear)
    def sstep(x): x = min(1.0, max(0.0, x)); return x * x * (3 - 2 * x)
    ROUND = os.environ.get("ROUND", "1") == "1"
    for v in o.data.vertices:
        p = np.array(mw @ v.co); d = np.zeros(3)
        for g in v.groups:
            nm = gname.get(g.group)
            if nm not in seg or g.weight < 1e-3: continue
            if any(k in nm for k in BODY): k = wide; kind = "body"
            elif any(k in nm for k in NECKB): k = neck; kind = "radial"
            elif any(k in nm for k in LEGB): k = legs; kind = "radial"
            else: continue
            if k == 1.0: continue
            h, t = seg[nm]; ax = t - h; L = np.dot(ax, ax)
            u = np.clip(np.dot(p - h, ax) / max(L, 1e-9), 0, 1); q = h + u * ax
            off = p - q
            if kind == "body":
                # spine line: wider sideways, deeper only below the spine, length unchanged
                off = off - np.dot(off, ax) / max(L, 1e-9) * ax
                lat = np.array([off[0], 0, 0]); vert = np.array([0, 0, min(0.0, p[2] - spine_z)])
                if ROUND:
                    tz = np.clip((p[2] - mid) / half, -1, 1); tx = min(1.0, abs(p[0]) / max_side)
                    ty = min(1.0, max(0.0, (-p[1] - rear) / blen))
                    ends = 1 - 0.7 * sstep((ty - 0.6) / 0.4) - 0.4 * sstep((0.25 - ty) / 0.25)
                    lat *= (1 - 0.65 * tz * tz) * (1 - REAR * sstep((0.35 - ty) / 0.3)); vert *= (1 - 0.55 * tx * tx) * ends
                d += g.weight * ((k - 1) * lat + (deep - 1) * vert)
            else:
                off = off - np.dot(off, ax) / max(L, 1e-9) * ax
                hip, flat = HAUNCH(nm, u)
                off[0] *= 1 - flat
                d += g.weight * (k - 1) * off
                # A wide breed is wide through the thigh as well, easing out toward the hock (B1984): with only the barrel
                # widened, the hips of a Clydesdale stood out as a corner over narrow thighs.
                if hip > 0 and wide != 1:
                    outer = np.sign(p[0]) * (p[0] - q[0])
                    d[0] += g.weight * (wide - 1) * hip * sstep(outer / (0.2 * max_side)) * p[0]
        v.co = inv @ (mw @ v.co + __import__("mathutils").Vector(d))

# A newborn's numbers, the same as Backlog/Scripts/FoalBuild.cs (bones, model scale) and Breeds/Editor/FoalShape.cs
# (the "BreedFoal" blend shape).
FOAL = dict(legs=1.34, head=1.22, neck=0.82, tail=0.36, width=0.86, face=0.90, jaw=1.04, length=0.86, size=0.57, breed=0.3)
FOAL.update(json.loads(os.environ.get("FOAL", "{}")))

def foal_shape(o, arm, R):
    """A newborn's own body (B1984): shallow chest, belly tucked up to the flank, thin neck, slim legs with big joints,
    small hooves, domed forehead over a small muzzle. Same maths as Breeds/Editor/FoalShape.cs."""
    mw = o.matrix_world; inv = mw.inverted(); aw = arm.matrix_world
    seg = {bn.name: (np.array(aw @ bn.head_local), np.array(aw @ bn.tail_local)) for bn in arm.data.bones}
    # Blender's bone tails are not the game's: take each bone's first skinned child, as BreedSetup does.
    for bn in arm.data.bones:
        h = seg[bn.name][0]
        if bn.children: t = np.array(aw @ bn.children[0].head_local)
        elif bn.parent: t = h + 0.5 * (h - np.array(aw @ bn.parent.head_local))
        else: t = h + np.array([0, 0, 0.01])
        seg[bn.name] = (h, t)
    gname = {g.index: g.name for g in o.vertex_groups}
    def sstep(x): x = np.clip(x, 0, 1); return x * x * (3 - 2 * x)
    hb = find(arm, R["roles"]["head"])[0]; hh = seg[hb][0]
    kids = [c for c in arm.data.bones[hb].children_recursive]
    far = max((np.array(aw @ c.head_local) - hh for c in kids), key=lambda d: d @ d); HL = np.linalg.norm(far); face = far / HL
    SIDE, UP, AHEAD = np.array([1.0, 0, 0]), np.array([0, 0, 1.0]), np.array([0, -1.0, 0])
    brow = np.cross(SIDE, face); brow *= np.sign(brow @ (UP + AHEAD))
    spine_z = np.mean([h[2] for n_, (h, t) in seg.items() if R["body"][0] in n_])
    lows, alongs, sides = [], [], []
    G = []
    for v in o.data.vertices:
        gs = [(gname.get(g.group), g.weight) for g in v.groups if gname.get(g.group) in seg and g.weight > 1e-3]; G.append(gs)
        if gs:
            top = max(gs, key=lambda x: x[1])
            if top[1] >= 0.5 and any(k in top[0] for k in R["body"]):
                pw = mw @ v.co; lows.append(pw.z); alongs.append(-pw.y); sides.append(abs(pw.x))
    low = min(lows) if lows else spine_z - 0.3
    rear, front = (min(alongs), max(alongs)) if alongs else (-1.0, 1.0); wide = max(sides) if sides else 1.0
    K = dict(deep=0.24, tuck=0.14, narrow=0.08, neck=0.24, shaft=0.30, thigh=0.16, hoof=0.24, dome=0.055, muzzle=0.16, cheek=0.10)
    K.update(json.loads(os.environ.get("FOALK", "{}")))
    for v, gs in zip(o.data.vertices, G):
        p = np.array(mw @ v.co); d = np.zeros(3)
        for nm, w in gs:
            h, t = seg[nm]; ax = t - h; L = max(ax @ ax, 1e-9); u = float(np.clip((p - h) @ ax / L, 0, 1))
            off = p - (h + u * ax); off = off - (off @ ax) / L * ax
            if "Head" in nm or any(c.name == nm for c in kids):
                q = p - hh; a = (q @ face) / HL; side = q @ SIDE; up = q @ brow; mid = max(0.0, 1 - (side / (0.2 * HL)) ** 2)
                if up > 0: d += w * K["dome"] * HL * mid * math.exp(-((a - 0.30) / 0.17) ** 2) * brow
                else: d -= w * K["cheek"] * up * sstep((0.62 - a) / 0.3) * sstep(a / 0.15) * brow
                m = K["muzzle"] * sstep((a - 0.5) / 0.35)
                d -= w * m * (side * SIDE + (up - 0.02 * HL) * brow)
            elif any(k in nm for k in R["body"]):
                ty = np.clip((-p[1] - rear) / (front - rear), 0, 1)
                deep = K["deep"] * (1 - 0.45 * sstep((ty - 0.7) / 0.3)) + K["tuck"] * sstep((0.62 - ty) / 0.35) * sstep(ty / 0.12)
                tx = min(1.0, abs(p[0]) / wide)
                d[2] -= w * deep * (1 - 0.35 * tx * tx) * min(0.0, p[2] - spine_z)
                d[0] -= w * K["narrow"] * off[0]
            elif any(k in nm for k in R["neck"]): d -= w * K["neck"] * off
            elif "Toe" in nm: off[2] = 0; d -= w * K["hoof"] * off
            elif any(k in nm for k in R["legs"]):
                upper = "UpperArm" in nm or "Thing" in nm
                d -= w * (K["thigh"] if upper else K["shaft"] * (0.35 + 0.65 * math.sin(math.pi * u))) * off
        v.co = inv @ (mw @ v.co + Vector(d))

FEATHER_BONES = ("orearm", "Hand", "Toe", "HorseLink", "Foot")   # Paint rig: fore and hind cannon, pastern, hoof

FEATHER_DENSITY = 8640    # strands to a square meter of leg
def sstep01(x): x = min(1.0, max(0.0, x)); return x * x * (3 - 2 * x)

def feathers(o, arm, b, _hair):
    """Feathering: long hair on the lower legs of the heavy breeds (B481, redrawn for B1984). Fine strands root all over the
    back and sides of the cannon and fetlock, fall down over the joint to the top of the hoof without going into the leg, and draw
    together into locks. Same maths as BreedSetup.Feathers."""
    f = b.get("feather", 0.0)
    if f <= 0: return None
    mw = o.matrix_world; rot = mw.to_3x3()
    gname = {g.index: g.name for g in o.vertex_groups}
    me = o.data; me.calc_loop_triangles()
    top = 0.12 + 0.20 * f; length = 0.075 + 0.105 * f; floor_h = 0.05
    vuv = {}
    uvd = me.uv_layers.active.data
    for l in me.loops: vuv.setdefault(l.vertex_index, tuple(uvd[l.index].uv))
    rng = np.random.default_rng(7)
    low, groups_of = set(), {}
    for v in me.vertices:
        gs = [(gname[g.group], g.weight) for g in v.groups if g.weight > 1e-3]
        if not gs or not any(k in max(gs, key=lambda x: x[1])[0] for k in FEATHER_BONES): continue
        if (mw @ v.co).z > top + 0.08: continue
        low.add(v.index); groups_of[v.index] = gs
    idx = np.array(sorted(low)); P = np.array([mw @ me.vertices[i].co for i in idx]); N = np.array([(rot @ me.vertices[i].normal).normalized() for i in idx])
    leg = (P[:, 0] > 0).astype(int) * 2 + (P[:, 1] > 0.5 * (P[:, 1].min() + P[:, 1].max())).astype(int)
    at = {int(i): k for k, i in enumerate(idx)}
    verts, faces, uvs, groups, norms = [], [], [], [], []
    roots = []
    for t in me.loop_triangles:
        if not all(i in low for i in t.vertices): continue
        q = [at[i] for i in t.vertices]; a, bb, c = P[q]
        area = 0.5 * np.linalg.norm(np.cross(bb - a, c - a)); n = N[q].sum(0); n[2] = 0
        if np.linalg.norm(n) < 0.3: continue
        n /= np.linalg.norm(n); behind = n[1]          # +Y is behind the horse
        want = area * FEATHER_DENSITY * sstep01((behind + 0.30) / 0.9)
        for _ in range(int(want + rng.random())):
            u, w = rng.random(), rng.random()
            if u + w > 1: u, w = 1 - u, 1 - w
            r = a + u * (bb - a) + w * (c - a)
            if 0.075 < r[2] < top - 0.05 * rng.random() * f: roots.append((r, n, behind, q[int(rng.integers(3))], leg[q[0]]))
    # Each strand falls on its own, then leans toward the lock it belongs to.
    STEPS = 4; paths = []
    for r, n, behind, vi, lg in roots:
        L = length * (0.50 + 0.65 * rng.random()) * (0.5 + 0.5 * sstep01((behind + 0.6) / 1.2))
        L = min(L, r[2] - floor_h * (0.8 + 0.5 * rng.random()))        # the hooves stay clear
        on = np.nonzero(leg == lg)[0]; sway = np.cross(n, (0, 0, 1)) * (rng.random() - 0.5) * 0.22
        p = r - n * 0.002; line = [p]; near = [vi]
        for s in range(1, STEPS + 1):
            out = (0.34, 0.20, 0.05, -0.02)[s - 1] * (0.6 + 0.5 * max(0.0, behind))
            d = np.array([n[0] * out, n[1] * out, -1.0]) + sway; d /= np.linalg.norm(d)
            p = p + d * L / STEPS
            if p[2] < floor_h: p[2] = floor_h + 0.15 * (p[2] - floor_h)
            k = on[np.argmin(((P[on] - p) ** 2).sum(1))]
            gap = np.dot(p - P[k], N[k]); need = 0.003 + 0.002 * s * (0.4 + 0.6 * max(0, behind))
            if gap < need: p = p + N[k] * (need - gap)
            line.append(p); near.append(int(k))
        paths.append((line, near, n, vi, lg))
    for lg in range(4):
        mine = [i for i, x in enumerate(paths) if x[4] == lg]
        if not mine: continue
        heads = [mine[int(i)] for i in rng.choice(len(mine), max(1, len(mine) // 8), replace=False)]
        H = np.array([paths[h][0][2] for h in heads])
        for i in mine:
            h = heads[int(np.argmin(((H - paths[i][0][2]) ** 2).sum(1)))]
            if h == i: continue
            for s, pull in ((2, .10), (3, .28), (4, .50)):
                g = paths[h][0][s] - paths[i][0][s]; g = np.array([g[0], g[1], 0.25 * g[2]])
                paths[i][0][s] = paths[i][0][s] + g * pull
    for line, near, n, vi, lg in paths:
        side = np.cross(n, (0, 0, 1)); w = 0.0017 * (0.7 + 0.6 * rng.random())
        lean = n + side * (rng.random() - 0.5) * 0.9; lean /= np.linalg.norm(lean)
        i = len(verts); root = idx[vi]
        for s, p in enumerate(line):
            ww = w * (0.15, 0.9, 1.0, 0.7, 0.08)[s]
            verts += [p - side * ww, p + side * ww]; uvs += [vuv.get(int(root), (.5, .5))] * 2; norms += [tuple(lean)] * 2
            a, c = dict(groups_of[int(root)]), dict(groups_of[int(idx[near[s]])]); m = (0, .15, .35, .5, .5)[s]
            groups += [[(k, a.get(k, 0) * (1 - m) + c.get(k, 0) * m) for k in set(a) | set(c)]] * 2
            if s: faces.append((i + 2 * s - 2, i + 2 * s - 1, i + 2 * s + 1, i + 2 * s))
    if not verts: return None
    m = bpy.data.meshes.new("Feathers"); m.from_pydata([tuple(x) for x in verts], [], faces); m.update()
    for poly in m.polygons: poly.use_smooth = True
    m.normals_split_custom_set_from_vertices(norms)
    uvl = m.uv_layers.new()
    for poly in m.polygons:
        for li in poly.loop_indices: uvl.data[li].uv = uvs[m.loops[li].vertex_index]
    ob = bpy.data.objects.new("Feathers", m); bpy.context.scene.collection.objects.link(ob)
    ob.parent = arm; ob.matrix_parent_inverse = arm.matrix_world.inverted()
    for vi, gs in enumerate(groups):
        for nm, w in gs:
            g = ob.vertex_groups.get(nm) or ob.vertex_groups.new(name=nm); g.add([vi], w, 'REPLACE')
    md = ob.modifiers.new("arm", 'ARMATURE'); md.object = arm
    ob.data.materials.append(o.material_slots[0].material)
    print("feathers", b.get("name"), len(faces) // 4, "strands")
    return ob

LIE = dict(roll=10, gap=0.065, barrel=0.22, legroom=-0.037,
           UpperArm=((.12, .03, 1), (.28, .12, 1)), Forearm=((.18, -.12, -1), (.72, -.07, -1)), Hand=((.1, -.15, -1), (.1, -.08, -1)),
           Thing=((.10, -.55, .8), (.50, -.55, .8)), Calf=((0, -.10, -1), (.70, -.22, -1)),
           HorseLink=((.05, -.05, 1), (.24, -.05, 1)), Foot=((0, -.1, 1), (0, -.1, 1)),
           rest=dict(UpperArm=(.05, .05), Forearm=(.045, .045), Hand=(.04, .035), Calf=(.07, .07), HorseLink=(.05, .04), Foot=(.035, .02)),
           front=dict(Forearm=((0, -1, 0), (0, -1, 0)), Hand=((0, -1, 0), (0, -1, 0)), Foot=((1, -.1, 0), (-1, -.1, 0))))
LIE.update(json.loads(os.environ.get("LIE", "{}")))


def lie(arm, foal, lift, breed={}):
    """Lying down, the same maths as Backlog/Scripts/HorseLying.cs. Each leg bone points outward, up, ahead; the two
    entries are the hip it lies on and the other side; "rest" is how high over the straw a bone's far end comes to lie, on a
    horse 1.04 m to the elbow. Returns how far the body comes down."""
    aw = arm.matrix_world
    def bone(starts): return next(pb for pb in arm.pose.bones if pb.name.lower().startswith(starts.lower()) and "end" not in pb.name.lower())
    def z(pb): return (aw @ pb.matrix).translation.z
    low = [pb for pb in arm.pose.bones if any(k in pb.name for k in ("Hand", "Toe", "Foot", "HorseLink", "Forearm", "Calf"))]
    ground = min(z(pb) for pb in low)
    elbow = (z(bone("BN_L_UpperArm")) + z(bone("BN_R_UpperArm"))) / 2 - ground
    front = {k: (aw @ bone(k).matrix).to_3x3().inverted() @ Vector((0, -1, 0)) for k in (f"BN_{s}_{k}" for s in "LR" for k in LIE["front"])}
    horse_space_edit(arm, bone("BN_Root").name, Matrix.Rotation(math.radians(LIE["roll"]), 4, 'Y'))
    gap = (LIE["gap"] + LIE["barrel"] * (breed.get("deep", 1) - 1)) / max(.5, breed.get("legLength", 1))
    gap = (gap + (LIE["legroom"] if foal else 0)) / (FOAL["legs"] if foal else 1)
    size, straw = elbow / 1.04 / (FOAL["legs"] if foal else 1), elbow * (1 - gap) - lift      # lift: the hooves stand at 0
    nexts = dict(UpperArm="Forearm", Forearm="Hand", Thing="Calf", Calf="HorseLink", HorseLink="Foot", Foot="Toe_2")
    for s in "LR":
        for k in ("UpperArm", "Forearm", "Hand", "Thing", "Calf", "HorseLink", "Foot"):
            b = bone(f"BN_{s}_{k}")
            n = bone(f"BN_{s}_{nexts[k]}") if k in nexts else next(c for c in b.children if "Toe" in c.name)
            p, q = (aw @ b.matrix).translation, (aw @ n.matrix).translation
            side = 1 if s == "L" else -1                       # not read from the rolled horse, which has moved to the side
            t = LIE[k][0 if side < 0 else 1]
            to = Vector((side * t[0], -t[2], t[1])).normalized()
            if k in LIE["rest"]:
                dy = max(-.95, min(.95, (straw + LIE["rest"][k][0 if side < 0 else 1] * size - p.z) / (q - p).length))
                to = Vector((to.x, to.y, 0)).normalized() * math.sqrt(1 - dy * dy) + Vector((0, 0, dy))
            turn = (q - p).normalized().rotation_difference(to)
            if k in LIE["front"]:                              # the side of the bone that faced ahead as the horse stood
                f = LIE["front"][k][0 if side < 0 else 1]; flat = lambda v: v - to * v.dot(to)
                now, want = flat(turn @ ((aw @ b.matrix).to_3x3() @ front[f"BN_{s}_{k}"])), flat(Vector((side * f[0], -f[2], f[1])))
                turn = Quaternion(to, math.atan2(to.dot(now.cross(want)), now.dot(want))) @ turn
            horse_space_edit(arm, b.name, turn.to_matrix().to_4x4())
    return max(-elbow * (1 - gap), ground - min(z(pb) for pb in low))


HARD = ("_Toe_",)          # the sole keeps its edge


def soft_normals(o):
    """The model's file keeps hard creases at some 480 points (down the throat, over the hocks and knees, round the brow, cheek and nostrils),
    which drew a sharp line of shade across a round horse (B1984). Every point gets one normal, the middle of those that meet there,
    except the edge of the sole. Sides that face away from each other, such as the two faces of an ear's rim, stay apart. Same as
    RanchImportRules.SoftCreases."""
    me = o.data; names = {g.index: g.name for g in o.vertex_groups}; at = {}; out = [tuple(l.normal) for l in me.loops]; made = 0
    for l in me.loops: at.setdefault(tuple(round(c, 4) for c in o.matrix_world @ me.vertices[l.vertex_index].co), []).append(l.index)
    for ls in at.values():
        v = me.vertices[me.loops[ls[0]].vertex_index]
        if not v.groups or any(h in names[max(v.groups, key=lambda g: g.weight).group] for h in HARD): continue
        own = []
        for i in ls:
            n = Vector(out[i]).normalized()
            if not any(n.dot(m) > .999 for m in own): own.append(n)
        if len(own) < 2: continue
        made += 1; new = [sum((m for m in own if m.dot(n) > SOFT), Vector()).normalized() for n in own]
        for i in ls:
            n = Vector(out[i]).normalized(); out[i] = tuple(new[max(range(len(own)), key=lambda k: own[k].dot(n))])
    me.normals_split_custom_set(out); print("soft creases", o.name, made)


SOFT = -0.17


def face_hairs(o):
    """Eyelashes and feelers on the coat's own mesh, from horse_face_hairs.json. Same as BreedSetup.FaceHairs."""
    import bmesh
    F = json.load(open(os.path.join(ART, "..", "Data", "horse_face_hairs.json"))); me = o.data; uv = me.uv_layers[0].data; S = F["steps"]
    at = {}
    for l in me.loops: at.setdefault((round(uv[l.index].uv.x, 4), round(uv[l.index].uv.y, 4)), l.vertex_index)
    def find(u, v):
        for a in (0, 1e-4, -1e-4):
            for b in (0, 1e-4, -1e-4):
                k = at.get((round(u + a, 4), round(v + b, 4)))
                if k is not None: return k
    keep = [tuple(l.normal) for l in me.loops]; V, B, N = [], [], []; missing = 0
    for h in F["hairs"]:
        c = h["corners"]; ids = [find(c[i], c[i + 1]) for i in (0, 2, 4)]
        if None in ids: missing += 1; continue
        a, b, d = (me.vertices[i].co for i in ids); e1, e2 = b - a, d - a; n = e1.cross(e2); size = math.sqrt(n.length); n.normalize()
        out = sum((me.vertices[i].normal for i in ids), Vector())
        if n.dot(out) < 0: n = -n
        q = h["points"]; L = [a + e1 * q[i] + e2 * q[i + 1] + n * (q[i + 2] * size) for i in range(0, 3 * S, 3)]
        for s in range(S):
            d = (L[min(S - 1, s + 1)] - L[max(0, s - 1)]).normalized(); w = d.cross(n); w = (w.normalized() if w.length > .05 else d.cross(e1).normalized()) * h["half"] * size * (1, .95, .7, .12)[s]
            V += [L[s] - w, L[s] + w]; B += [ids[h["root"]]] * 2; N += [(L[-1] - L[0]).normalized()] * 2       # lit as the lid or lip they stand out from, toward whoever looks at them
    k0 = len(me.vertices); groups = [[(g.group, g.weight) for g in me.vertices[i].groups] for i in B]
    bm = bmesh.new(); bm.from_mesh(me); lay = bm.loops.layers.uv.active; vs = [bm.verts.new(p) for p in V]; 
    for i in range(0, len(V), 2 * S):
        for s in range(S - 1):
            j = i + 2 * s; f = bm.faces.new((vs[j], vs[j + 1], vs[j + 3], vs[j + 2])); f.smooth = True
            for l, (du, dv) in zip(f.loops, ((0, 0), (1, 0), (1, 1), (0, 1))): l[lay].uv = (F["dark"][0] + du * 5e-4, F["dark"][1] + dv * 5e-4)    # a little spread, or Blender has no tangent
    bm.to_mesh(me); bm.free()
    for i, gs in enumerate(groups):
        for g, w in gs: o.vertex_groups[g].add([k0 + i], w, 'REPLACE')
    me.normals_split_custom_set([keep[i] if i < len(keep) else tuple(N[me.loops[i].vertex_index - k0]) for i in range(len(me.loops))])
    print("face hairs", len(V) // (2 * S), "missing", missing)


def seat_eyes(new):
    """The glass of each eye is a whole ball, and as the eye turns its upper front edge came out through the brow as a brown patch
    (B1984). The points that never show between the lids in any of the horse's moves lie a little deeper. Same as BreedSetup.SeatEyes."""
    eye = next((o for o in new if o.type == 'MESH' and o.data.materials and o.data.materials[0].name.startswith("horse_eye")), None)
    if not eye: return
    uv = eye.data.uv_layers[0].data; at = {l.vertex_index: uv[l.index].uv for l in eye.data.loops}
    side = [max(v.groups, key=lambda g: g.weight).group for v in eye.data.vertices]
    mid = {k: sum((v.co for v, t in zip(eye.data.vertices, side) if t == k), Vector()) / side.count(k) for k in set(side)}
    for v, k in zip(eye.data.vertices, side):
        d = v.co - mid[k]; f = next((f for a, b, f in EYE_DEEP if abs(at[v.index].x - a) < 2e-4 and abs(at[v.index].y - b) < 2e-4), 0)
        if f: v.co = v.co - d.normalized() * f * (sum((w.co - mid[k]).length for w, t in zip(eye.data.vertices, side) if t == k) / side.count(k))


EYE_DEEP = [[0.9326, 0.1453, 0.15], [0.9412, 0.1421, 0.2], [0.9251, 0.1506, 0.18], [0.9404, 0.1384, 0.17], [0.9307, 0.1419, 0.2], [0.9192, 0.1578, 0.118], [0.9208, 0.1463, 0.118], [0.9223, 0.1479, 0.118], [0.9158, 0.1559, 0.118], [0.9138, 0.1547, 0.118], [0.9505, 0.1376, 0.118], [0.9507, 0.1354, 0.118], [0.9297, 0.14, 0.118], [0.9399, 0.1363, 0.118]]


def place(spec_name, x, y=0.0):
    model = "AkhalTekeHorse"; b = {}
    foal = spec_name.startswith("foal:")
    if foal: spec_name = spec_name[5:]
    if spec_name.startswith("base:"): model = spec_name[5:]
    else: b = BREEDS[spec_name]; model = b.get("model", model)
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=os.path.join(ART, "Models", model + ".fbx"))
    new = [o for o in bpy.data.objects if o not in before]
    arm = [o for o in new if o.type == 'ARMATURE'][0]
    c = b.get("coats", [{}])[int(os.environ.get("COAT", "0")) % max(1, len(b.get("coats", [{}])))] if b else {}
    coat = os.path.join(ASSETS, c["texture"]) if c.get("texture") else None
    tint = tuple(c.get("tint", (1,1,1))); hair = tuple(c.get("hair", (1,1,1)))
    up = 0.17 * math.exp(-(max(hair) / 0.32) ** 2); hair = (hair[0] + up, hair[1] + up * .95, hair[2] + up * .92)   # RanchHorse.TrueHair
    t = min(1, max(0, (min(hair) - .5) / .35)); t = 1 + .18 * t * t * (3 - 2 * t); hair = tuple(c * t for c in hair)
    if foal:
        b = dict(b, mane="foal", tail="foal", feather=0)
        for k in ("wide", "deep", "neck", "legs"): b[k] = 1 + (b.get(k, 1.0) - 1) * FOAL["breed"]
    b = dict(b); b.setdefault("noTack", os.environ.get("TACK") not in ("1", "english"))
    for o in new:
        if o.type == 'MESH':
            if b.get("noTack") and (o.name in ("AkhalSaddle", "AkhalBridle") or (o.data.materials and o.data.materials[0].name.split(".")[0] in ("horse_tack", "horse_shoe"))):
                o.hide_render = True
            for s in o.material_slots:
                n = s.material.name.split(".")[0]
                if n.endswith("_coat") or n == "horse_coat": s.material = material(n, coat, tint)
                elif "hair" in n: s.material = material(n, None, hair)
                else: s.material = material(n)
    for o in new:
        if o.type == "MESH" and o.data.materials and o.data.materials[0].name.startswith("horse_coat"):
            soft_normals(o)
            if model == "PaintHorse": face_hairs(o)
    seat_eyes(new)
    o_extra = []
    for o in new:
        if o.type == 'MESH' and o.vertex_groups:
            extra = hair_style(o, b, arm)
            if extra: o_extra.append(extra)
        if o.type == 'MESH' and o.vertex_groups and "tack" not in o.data.materials[0].name:
            if "coat" in o.data.materials[0].name: was = [o.matrix_world @ v.co for v in o.data.vertices]; hide = o
            keep = {i: o.data.vertices[i].co.copy() for i in MANE.get(o.name, ())}
            shape_mesh(o, arm, b, RIGS[model])
            for i, co in keep.items(): o.data.vertices[i].co = co
        if foal and o.type == 'MESH' and o.vertex_groups: foal_shape(o, arm, RIGS[model])
    moved = [hide.matrix_world @ v.co - p for v, p in zip(hide.data.vertices, was)]
    if model == "PaintHorse" and not b["noTack"] and not foal:
        for o in new:
            if o.type == 'MESH' and o.data.materials and "horse_tack" in o.data.materials[0].name and len(o.data.vertices) > 4000: fit_straps(o)
        english = os.environ.get("TACK") == "english"
        for o in new:
            if english and o.type == 'MESH' and o.data.materials and "horse_tack" in o.data.materials[0].name: o.hide_render = True
        new += [worn(arm, n) for n in (("SaddleEnglish", "Pad", "BridleEnglish", "BridleBands", "BootsEnglish") if english else ("Blanket",))]
    for o in new:
        if o.type == 'MESH' and o.vertex_groups and "tack" in o.data.materials[0].name: follow_hide(o, was, moved)
        elif o.name in MANE: follow_hide(o, was, moved, MANE[o.name])
    for ob in o_extra:
        shape_mesh(ob, arm, b, RIGS[model]); new.append(ob)
        if foal: foal_shape(ob, arm, RIGS[model])
    hairmat = next((s.material for o in new if o.type == 'MESH' for s in o.material_slots if "hair" in s.material.name), None)
    for o in list(new):
        if o.type == 'MESH' and any(s.material.name.startswith("horse_coat") for s in o.material_slots):
            fo = feathers(o, arm, b, hairmat)
            if fo: new.append(fo)
    # bake the Idle pose at frame 1, then drop the action so edits stick
    act = [a for a in bpy.data.actions if a.name.endswith("|Idle")]
    arm.animation_data_create(); arm.animation_data.action = act[0]
    if hasattr(arm.animation_data, "action_slot") and act[0].slots: arm.animation_data.action_slot = act[0].slots[0]
    sc.frame_set(b.get("frame", 1)); bpy.context.view_layer.update()
    basis = {pb.name: pb.matrix_basis.copy() for pb in arm.pose.bones}
    arm.animation_data.action = None
    for pb in arm.pose.bones: pb.matrix_basis = basis[pb.name]
    bpy.context.view_layer.update()
    lift = 0.0
    roles = RIGS[model]["roles"]
    for e in b.get("edits", []):
        hits = find(arm, roles.get(e["bone"], e["bone"]))
        # One edit can match a whole chain (BN_Hair_0): only its top bone is scaled, as HorseBreed.Awake does.
        tops = [n for n in hits if not any(q.name in hits for q in arm.pose.bones[n].parent_recursive)]
        for bone in hits:
            if "pitch" in e: horse_space_edit(arm, bone, Matrix.Rotation(math.radians(e["pitch"]), 4, 'X'))
            if "scale" in e and bone in tops: horse_space_edit(arm, bone, Matrix.Scale(e["scale"], 4))
            if e.get("roll"): horse_space_edit(arm, bone, Matrix.Rotation(math.radians(e["roll"]), 4, 'Y'))
    # Blender reads the idle clip a few centimeters low. The game sets each hoof on the ground (RanchHoofIK): here the
    # whole horse is raised until its hoof bones are as high over the soles as the model was made.
    toes_ = [c.name for p_ in arm.pose.bones if "Hand" in p_.name or "Foot" in p_.name for c in p_.children if "Toe" in c.name]
    seat = .078 - sum((arm.matrix_world @ arm.pose.bones[t].matrix).translation.z for t in toes_) / len(toes_) if toes_ else 0.0
    print("hooves raised by %.3f" % seat)
    # longer or shorter legs: scale from the elbow and stifle down, and raise the body to keep hooves on the ground
    ls = b.get("legLength", 1.0)
    if ls != 1.0:
        hs = []
        for key in (roles["fore"], roles["hind"]):
            for bone in find(arm, key):
                hs.append((arm.matrix_world @ arm.pose.bones[bone].matrix).translation.z + seat)
                horse_space_edit(arm, bone, Matrix.Scale(ls, 4))
        lift = (ls - 1) * sum(hs) / len(hs)
    root = [o for o in new if o.parent is None]
    s = b.get("size", 1.0)
    stretch = (1.0, 1.0, 1.0)
    if foal:
        # FoalBuild: local bone scales, then the whole model narrower and shorter. Each end's legs gain just the lift
        # (FoalBuild.Grow), and the hooves keep the foal's own growth.
        ends = []
        at = lambda bone: (arm.matrix_world @ arm.pose.bones[bone].matrix).translation.z + seat + lift
        for key, toe in ((roles["fore"], "Hand"), (roles["hind"], "Foot")):
            top = find(arm, key)
            toes = [c.name for p_ in arm.pose.bones if toe in p_.name for c in p_.children if "Toe" in c.name]
            ends.append((top, toes, sum(map(at, top)) / len(top), sum(map(at, toes)) / max(1, len(toes))))
        up = (FOAL["legs"] - 1) * sum(e[2] for e in ends) / 2
        for top, toes, h_, t_ in ends:
            k_ = (h_ + up - t_ * FOAL["legs"]) / (h_ - t_)
            print("foal legs: scale %.3f, upper bone %.3f, hoof bone %.3f" % (k_, h_, t_))
            for bone in top: horse_space_edit(arm, bone, Matrix.Scale(k_, 4))
            for bone in toes: horse_space_edit(arm, bone, Matrix.Scale(FOAL["legs"] / k_, 4))
        lift += up
        horse_space_edit(arm, find(arm, roles["neck_base"])[0], Matrix.Scale(FOAL["neck"], 4))
        hb = arm.pose.bones[find(arm, roles["head"])[0]]
        far = max((c.head - hb.head for c in hb.children_recursive), key=lambda d: d.length)
        ax = hb.matrix.to_3x3().inverted() @ far; ai = max(range(3), key=lambda k: abs(ax[k]))
        hb.scale = [hb.scale[k] * FOAL["head"] * (FOAL["face"] if k == ai else FOAL["jaw"]) for k in range(3)]
        for bone in find(arm, roles["tail_hair"])[:1]: horse_space_edit(arm, bone, Matrix.Scale(FOAL["tail"], 4))
        s *= FOAL["size"]; stretch = (FOAL["width"], FOAL["length"], 1.0)
    lift += seat
    if os.environ.get("LYING"): lift += lie(arm, foal, lift, b)
    for o in root:
        o.location.x += x; o.location.y += y; o.location.z += lift * s
        bpy.context.view_layer.update()
        o.matrix_world = Matrix.Translation(o.location) @ Matrix.Diagonal((stretch[0], stretch[1], 1, 1)) @ Matrix.Translation(-o.location) @ o.matrix_world
        o.scale = [v * s for v in o.scale]
    return arm


def setup():
    w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True
    sky = w.node_tree.nodes.new("ShaderNodeTexSky")
    try: sky.sky_type = 'NISHITA'
    except Exception: pass
    bg = w.node_tree.nodes["Background"]; bg.inputs[1].default_value = 0.35
    w.node_tree.links.new(sky.outputs[0], bg.inputs[0])
    sun = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN')); sun.data.energy = 3.2
    sun.rotation_euler = (math.radians(50), 0, math.radians(-55)); sc.collection.objects.link(sun)
    bpy.ops.mesh.primitive_plane_add(size=40)
    g = bpy.context.object; m = material("ground", os.path.join(ART, "Textures/terrain_grass_diff.jpg"), (0.75,0.75,0.7))
    g.data.materials.append(m)
    uv = g.data.uv_layers.active.data
    for l in uv: l.uv = l.uv * 14
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam")); sc.collection.objects.link(cam); sc.camera = cam
    cam.data.lens = float(os.environ.get("LENS", "50"))
    if os.environ.get("VIEW") == "front":
        cam.location = (3.6, -4.6, 1.6); cam.rotation_euler = (math.radians(84), 0, math.radians(38))
    else:
        cam.location = (6.2, -1.9, 1.35); cam.rotation_euler = (math.radians(86), 0, math.radians(72))
    sc.render.engine = 'CYCLES'; sc.cycles.samples = int(os.environ.get("SAMPLES", "32")); sc.cycles.device = 'CPU'
    sc.render.resolution_x, sc.render.resolution_y = 900, 760
    sc.view_settings.view_transform = 'AgX' if 'AgX' in [x.identifier for x in sc.view_settings.bl_rna.properties['view_transform'].enum_items] else 'Filmic'

def stall(fbx):
    """The barn around the horses, its middle right-hand stall at the origin, seen from the open gate."""
    bpy.data.objects['Plane'].location.z = -0.5
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=fbx)
    for o in set(bpy.data.objects) - before:
        o.matrix_world = Matrix.Translation((-3.77, 0, -0.26)) @ o.matrix_world
        for k in o.material_slots:
            if k.material: k.material = material(k.material.name.split(".")[0])
    for x, e in ((-0.4, 60), (-3.77, 90)):
        a = bpy.data.objects.new("lamp", bpy.data.lights.new("lamp", 'AREA')); a.data.energy = e; a.data.size = 1.6; a.data.use_shadow = not os.environ.get("FLAT")
        a.location = (x, 0.2, 3.6); sc.collection.objects.link(a)
    cam = sc.camera; cam.location = (-1.75, -1.5, 1.75); cam.data.lens = float(os.environ.get("LENS", "19"))
    cam.rotation_euler = (Vector((0.5, 0.55, 0.35)) - cam.location).to_track_quat('-Z', 'Y').to_euler()

def nest(arm, size):
    """The straw a lying horse has pushed up around itself, the same maths as Backlog/Scripts/StrawNest.cs."""
    aw = arm.matrix_world; bpy.context.view_layer.update()
    at = lambda k: (aw @ next(pb for pb in arm.pose.bones if pb.name.lower().startswith(k.lower()) and "end" not in pb.name.lower()).matrix).translation
    chest, rump = (at("BN_L_UpperArm") + at("BN_R_UpperArm")) / 2, (at("BN_L_Thing") + at("BN_R_Thing")) / 2
    along = Vector((rump.x - chest.x, rump.y - chest.y, 0)).normalized(); across = Vector((-along.y, along.x, 0))
    caps = [(chest, rump, 0.31 * size, 0.085 * size, 0.30 * size)]
    for d in "LR":
        for a, b in (("UpperArm", "Forearm"), ("Forearm", "Hand"), ("Thing", "Calf"), ("Calf", "HorseLink"), ("HorseLink", "Foot")):
            caps.append((at(f"BN_{d}_{a}"), at(f"BN_{d}_{b}"), 0.045 * size, 0.04 * size, 0.13 * size))
    def off(p, a, b):
        ax, ay, bx, by = a.x, a.y, b.x - a.x, b.y - a.y
        t = max(0, min(1, ((p.x - ax) * bx + (p.y - ay) * by) / max(1e-6, bx * bx + by * by)))
        return math.hypot(p.x - ax - t * bx, p.y - ay - t * by)
    sm = lambda t: (lambda c: c * c * (3 - 2 * c))(max(0, min(1, t)))
    def rise(p):
        h = 0
        for a, b, r, up, far in caps:
            d = off(p, a, b) - r
            vary = 0.65 + 0.5 * math.sin(p.x * 9.1 + 1.3 * math.sin(p.y * 7.7)) * math.sin(p.y * 8.3 + 2) + 0.35 * math.sin(p.x * 23 + p.y * 17)
            h = max(h, up * max(0.25, vary) * sm((d + 0.10 * size) / (0.10 * size)) * (1 - sm(d / far)))
        for a, b, r, up, far in caps[1:]:       # a leg lies on the straw, never under it
            h = min(h, 0.028 * size + max(0, off(p, a, b) - r) * 0.9)
        return h
    dg = bpy.context.evaluated_depsgraph_get()
    barn = next(o for o in sc.objects if o.type == 'MESH' and any(k.material and k.material.name.startswith("straw_bed") for k in o.material_slots))
    inv = barn.matrix_world.inverted()
    def bed(p):
        hit, q, *_ = barn.ray_cast(inv @ Vector((p.x, p.y, 0.6)), (inv.to_3x3() @ Vector((0, 0, -1))).normalized())
        return (barn.matrix_world @ q).z if hit else -9
    mid = (chest + rump) / 2; L, W = (rump - chest).length / 2 + 0.85 * size, 0.95 * size
    nu, nv = 44, 30; grid = {}; verts = []
    for i in range(nu + 1):
        for j in range(nv + 1):
            p = mid + along * (L * (2 * i / nu - 1)) + across * (W * (2 * j / nv - 1)); h = rise(p)
            if h < 0.002: h = -0.03
            grid[i, j] = len(verts); verts.append((p.x, p.y, bed(p) + h - 0.004))
    faces = [(grid[i, j], grid[i + 1, j], grid[i + 1, j + 1], grid[i, j + 1]) for i in range(nu) for j in range(nv)
             if max(rise(Vector(verts[grid[a, b]])) for a in (i, i + 1) for b in (j, j + 1)) > 0.002]
    import random
    rnd = random.Random(7); smooth = len(faces); tries = 0
    while len(faces) < smooth + 90 and tries < 2000:
        tries += 1
        p = mid + along * rnd.uniform(-L, L) + across * rnd.uniform(-W, W); h = rise(p)
        if h < 0.02 * size: continue
        a, hl = rnd.uniform(0, 6.28), rnd.uniform(0.05, 0.11); d = Vector((math.cos(a), math.sin(a), 0)) * hl; w = Vector((-d.y, d.x, 0)).normalized() * 0.0022
        z = Vector((0, 0, bed(p) + h + 0.004)); p = Vector((p.x, p.y, 0)); tip = Vector((0, 0, rnd.uniform(-0.01, 0.045)))
        k = len(verts); verts += [p - d + z + w, p - d + z - w, p + d + z + tip - w, p + d + z + tip + w]; faces.append((k, k + 1, k + 2, k + 3))
    me = bpy.data.meshes.new("nest"); me.from_pydata(verts, [], faces); uv = me.uv_layers.new()
    for f in me.polygons:
        f.use_smooth = f.index < smooth
        for l, v in zip(f.loop_indices, f.vertices):
            uv.data[l].uv = (verts[v][0] + 0.3, verts[v][1]) if f.index < smooth else (0.064 + 0.003 * (v % 2), 0.5654)
    me.materials.append(next(k.material for k in barn.material_slots if k.material and k.material.name.startswith("straw_bed")))
    ob = bpy.data.objects.new("nest", me); sc.collection.objects.link(ob)
    # The shade on the straw around its body and legs (StrawNest.Dark).
    def dark(p):
        light = 1
        for c, (a, b, r, up, far) in enumerate(caps):
            d = off(p, a, b) - r
            light *= 1 - 0.62 * (1 - sm((d + 0.12 * size) / (0.36 * size))) if c == 0 else 1 - 0.42 * (1 - sm((d + 0.01 * size) / (0.10 * size)))
        return min(0.78, 1 - light)
    pts = [Vector((verts[k][0], verts[k][1], max(bed(Vector(verts[k])), verts[k][2]) + 0.006)) for k in range((nu + 1) * (nv + 1))]
    shade(pts, [(grid[i, j], grid[i + 1, j], grid[i + 1, j + 1], grid[i, j + 1]) for i in range(nu) for j in range(nv)], [dark(p) for p in pts])


def shade(pts, faces, dark):
    """A dark layer with this much cover at each point, as Style/SnowPrint draws it."""
    m = bpy.data.materials.get("shade")
    if m is None:
        m = bpy.data.materials.new("shade"); m.use_nodes = True; nt = m.node_tree; pb = nt.nodes["Principled BSDF"]
        pb.inputs["Base Color"].default_value = (*(c ** 2.2 for c in (.10, .07, .04)), 1); pb.inputs["Roughness"].default_value = 1
        vc = nt.nodes.new("ShaderNodeVertexColor"); vc.layer_name = "c"; nt.links.new(vc.outputs[0], pb.inputs["Alpha"])
    me = bpy.data.meshes.new("shade"); me.from_pydata(pts, [], faces); ca = me.color_attributes.new("c", 'FLOAT_COLOR', 'POINT')
    for k, a in enumerate(dark): ca.data[k].color = (a, a, a, 1)
    me.materials.append(m); ob = bpy.data.objects.new("shade", me); ob.visible_shadow = False; sc.collection.objects.link(ob)


def hoof_shade(arm, size):
    """The soft spots under standing hooves, as Backlog/Scripts/StallShade.cs lays them."""
    barn = next(o for o in sc.objects if o.type == 'MESH' and any(k.material and k.material.name.startswith("straw_bed") for k in o.material_slots))
    inv = barn.matrix_world.inverted(); bpy.context.view_layer.update()
    for pb in arm.pose.bones:
        if not ("Toe" in pb.name and "end" not in pb.name.lower() and pb.parent and ("Hand" in pb.parent.name or "Foot" in pb.parent.name)): continue
        c = (arm.matrix_world @ pb.matrix).translation
        hit, q, *_ = barn.ray_cast(inv @ Vector((c.x, c.y, 0.6)), (inv.to_3x3() @ Vector((0, 0, -1))).normalized())
        if not hit: continue
        z = (barn.matrix_world @ q).z + 0.008; N = 12; pts, a = [], []
        for i in range(N + 1):
            for j in range(N + 1):
                u, v = 2 * i / N - 1, 2 * j / N - 1
                pts.append(Vector((c.x + u * 0.16 * size, c.y - 0.02 * size + v * 0.19 * size, z))); a.append(0.8 * max(0, 1 - u * u - v * v))
        shade(pts, [(i * (N + 1) + j, (i + 1) * (N + 1) + j, (i + 1) * (N + 1) + j + 1, i * (N + 1) + j + 1) for i in range(N) for j in range(N)], a)


for i, n in enumerate(NAMES):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    setup()
    if os.environ.get("STALL"):
        stall(os.environ["STALL"])
        if n.startswith("pair:"): 
            pair = place(n[5:], 0.95, 0.3), place("foal:" + n[5:], 0.0, 0.1); n = None
            if os.environ.get("LYING") and not os.environ.get("NONEST"): nest(pair[0], 1.0); nest(pair[1], 0.6)
            if not os.environ.get("LYING"): hoof_shade(pair[0], 1.0); hoof_shade(pair[1], 0.55)
    if n is None: pass
    elif n.startswith("pair:"): place(n[5:], 0.0, 0.25); place("foal:" + n[5:], 1.3, -0.35)     # a mare and her newborn
    else: place(n, 0.0)
    sc.render.filepath = OUT + f"_{i}.png"
    bpy.ops.render.render(write_still=True)
