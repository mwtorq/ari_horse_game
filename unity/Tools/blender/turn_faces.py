"""Finds model faces that point the wrong way (B2565) and turns them inside the .fbx file itself, leaving everything else in
the file as it is. The game draws only the front of a face, so a face that points inward is missing: one gable of every town
shop could be seen through.

    python turn_faces.py [--fix] [--sheets] <repo> <file.fbx> ...        needs moderngl, numpy, Pillow and Blender's bpy

For every mesh, the faces that hang together are looked at from 60 sides, none of them under the ground. A group that is seen almost only from its back is
turned. A sheet seen from both sides is only listed, unless --sheets is given: then it gets a copy facing the other way.
Look at the result before you keep it: rooms and tubs that are open on purpose show up too. Rooms, and the ranch house
that is cut into rooms, are not looked at: from outside their walls are rightly seen from behind. Materials drawn from both sides
(cull "off" in the materials lists, and WorldTown's leaf and cloth keys) are left alone.

The builders call after(path) once a model is written, so that a rebuild keeps its faces right."""
import sys, os, glob, json, re, math, importlib, types, tempfile
import subprocess
import numpy as np
try: import moderngl
except ImportError: moderngl = None
REPO = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))


def after(path, sheets=False):
    """For the builders: turn the faces of the model just written. Runs on its own, so Blender's state is left alone."""
    if moderngl is None: print('FACES NOT CHECKED (python -m pip install moderngl):', os.path.basename(path)); return
    subprocess.run([sys.executable, '-I', os.path.abspath(__file__), '--fix'] + (['--sheets'] if sheets else []) + [REPO, path], check=False)


def blender_fbx():
    at = [os.environ.get('FBX_IO', '')] + [g for p in sys.path + glob.glob('/tmp/bv/lib/python3*/site-packages') for g in glob.glob(p + '/bpy/*/scripts/addons_core/io_scene_fbx')]
    return next(p for p in at if p and os.path.isdir(p))


FX = blender_fbx()
pk = types.ModuleType('fx'); pk.__path__ = [FX]; sys.modules['fx'] = pk
from fx import parse_fbx, encode_bin, data_types as T

ADD = {T.BOOL: 'add_bool', T.CHAR: 'add_char', T.INT8: 'add_int8', T.INT16: 'add_int16', T.INT32: 'add_int32', T.INT64: 'add_int64', T.FLOAT32: 'add_float32', T.FLOAT64: 'add_float64',
       T.BYTES: 'add_bytes', T.STRING: 'add_string', T.INT32_ARRAY: 'add_int32_array', T.INT64_ARRAY: 'add_int64_array', T.FLOAT32_ARRAY: 'add_float32_array', T.FLOAT64_ARRAY: 'add_float64_array',
       T.BOOL_ARRAY: 'add_bool_array', T.BYTE_ARRAY: 'add_byte_array'}


def convert(e):
    n = encode_bin.FBXElem(e.id)
    for p, t in zip(e.props, e.props_type): getattr(n, ADD[t])(p)
    n.elems = [convert(c) for c in e.elems if c is not None]
    return n


def kid(e, name): return next((c for c in e.elems if c and c.id == name), None)


def two_sided(repo):
    off = set(); A = repo + '/unity/Assets/'
    def walk(o):
        if isinstance(o, dict):
            if o.get('cull') == 'off' or o.get('doubleSided'): off.add(o.get('name'))
            for v in o.values(): walk(v)
        elif isinstance(o, list):
            for v in o: walk(v)
    for f in glob.glob(A + '**/*aterials*.json', recursive=True): walk(json.load(open(f)))
    s = open(A + 'World/Editor/WorldTown.cs').read()
    for m in re.finditer(r'm\.SetFloat\("_Cull", 0f\)', s): off |= set(re.findall(r'key == "([^"]+)"', s[s.rfind('if (key', 0, m.start()):m.start()]))
    return off


class Mesh: pass


def meshes(root):
    objs = kid(root, b'Objects'); con = kid(root, b'Connections'); by = {}; mats = {}; models = {}
    for e in objs.elems:
        if e: by[e.props[0]] = e
    par = {}; kids = {}
    for c in con.elems:
        if c and c.props[0] == b'OO': kids.setdefault(c.props[2], []).append(c.props[1]); par.setdefault(c.props[1], []).append(c.props[2])
    name = lambda e: e.props[1].split(b'\x00')[0].decode('utf8', 'replace')
    for e in objs.elems:
        if not e or e.id != b'Geometry' or kid(e, b'PolygonVertexIndex') is None: continue
        m = Mesh(); m.e = e; m.name = name(e); m.mats = []; m.skin = False; m.up = 1
        for p in par.get(e.props[0], []):
            if p in by and by[p].id == b'Model':
                m.name = name(by[p]); pr70 = kid(by[p], b'Properties70')
                rot = [q.props[-3:] for q in (pr70.elems if pr70 else []) if q and q.props and q.props[0] == b'Lcl Rotation']
                if rot and abs(abs(rot[0][0]) - 90) < 1: m.up = 2                                             # the file's own up: z when the model is laid down by its turn
                m.mats = [name(by[k]) for k in kids.get(p, []) if k in by and by[k].id == b'Material']
        m.skin = any(by[k].id == b'Deformer' for k in kids.get(e.props[0], []) if k in by)
        m.v = np.array(kid(e, b'Vertices').props[0], 'f8').reshape(-1, 3); m.i = np.array(kid(e, b'PolygonVertexIndex').props[0], 'i8')
        end = np.nonzero(m.i < 0)[0]; m.start = np.r_[0, end[:-1] + 1] if len(end) else np.zeros(0, int); m.len = end - m.start + 1; m.vi = np.where(m.i < 0, ~m.i, m.i)
        lm = kid(e, b'LayerElementMaterial'); m.pm = np.zeros(len(end), int)
        if lm is not None:
            a = np.array(kid(lm, b'Materials').props[0]); m.pm = a if len(a) == len(end) else np.full(len(end), a[0] if len(a) else 0)
        yield m


def patches(m):
    """Groups of polygons joined over edges that two faces share, run the two ways round (so a group faces one way)."""
    ext = np.ptp(m.v, axis=0).max() + 1e-9; key = np.round(m.v / (ext * 2e-5)).astype('i8'); _, w = np.unique(key, axis=0, return_inverse=True); w = w.ravel()
    c = w[m.vi]; n = len(m.start); P = np.repeat(np.arange(n), m.len); nx = np.arange(len(c)) + 1; nx[m.start + m.len - 1] = m.start; d = c[nx]
    from collections import defaultdict
    E = defaultdict(list)
    for a, b, p in zip(c.tolist(), d.tolist(), P.tolist()):
        if a != b: E[(a, b) if a < b else (b, a)].append((a < b, p))
    up = list(range(n))
    def f(x):
        while up[x] != x: up[x] = up[up[x]]; x = up[x]
        return x
    for l in E.values():
        if len(l) == 2 and l[0][0] != l[1][0]: up[f(l[0][1])] = f(l[1][1])
    return np.unique([f(x) for x in range(n)], return_inverse=True)[1]


if moderngl is not None:
    ctx = moderngl.create_standalone_context(backend='egl')
    pr = ctx.program(vertex_shader='#version 330\nin vec3 p;uniform mat4 M;void main(){gl_Position=M*vec4(p,1);}', fragment_shader='#version 330\nout vec2 o;uniform float n;void main(){o=vec2(float(gl_PrimitiveID)+1.,gl_FragCoord.z);}')
    S = 640
    fb = ctx.framebuffer([ctx.texture((S, S), 2, dtype='f4')], ctx.depth_renderbuffer((S, S)))


def look(m, flip, two, N=60):
    """Pixels of each polygon seen from its front, and from its back where nothing else stands in front."""
    tri = []; pid = []
    for l in np.unique(m.len):
        ps = np.nonzero(m.len == l)[0]; q = m.vi[m.start[ps][:, None] + np.arange(l)]; q = np.where(flip[ps][:, None], q[:, ::-1], q)
        for k in range(1, l - 1): tri.append(q[:, [0, k, k + 1]]); pid.append(ps)
    tri = np.concatenate(tri); pid = np.concatenate(pid); good = np.zeros(len(m.start)); bad = np.zeros(len(m.start)); ts = two[pid]
    if ts.any(): tri = np.concatenate([tri, tri[ts][:, ::-1]]); pid = np.concatenate([pid, pid[ts]])          # a two-sided material shows either way
    v = m.v[tri].reshape(-1, 3); c = (v.min(0) + v.max(0)) / 2; r = np.linalg.norm(v - c, axis=1).max() + 1e-9; v = ((v - c) / r).astype('f4')
    va = ctx.vertex_array(pr, [(ctx.buffer(v.tobytes()), '3f', 'p')]); fb.use(); ctx.enable(moderngl.DEPTH_TEST | moderngl.CULL_FACE)
    for i in range(N):
        h = 1 - 1.15 * (i + .5) / N; a = i * 2.399963; c_ = math.sqrt(1 - h * h); z = np.array([math.cos(a) * c_, math.sin(a) * c_, h])        # from above and the sides:
        if m.up == 1: z = z[[1, 2, 0]]                                                                       # nobody sees a model from under the ground
        x = np.cross(z, (.31, .57, .76)); x /= np.linalg.norm(x); u = np.cross(z, x)
        M = np.eye(4); M[:3, :3] = np.stack([x, u, -z * .5]); pr['M'].write(M.T.astype('f4').tobytes()); im = []
        for cull in ('back', 'front'):
            ctx.cull_face = cull; ctx.clear(0, 1, 0, 1); va.render(); im.append(np.frombuffer(fb.read(components=2, dtype='f4'), 'f4').reshape(-1, 2).copy())
        F, B = im; hole = (B[:, 0] > 0) & (B[:, 1] < F[:, 1] - .0012); ok = (F[:, 0] > 0) & ~hole
        bad += np.bincount(pid[B[hole, 0].astype(int) - 1], minlength=len(bad)); good += np.bincount(pid[F[ok, 0].astype(int) - 1], minlength=len(good))
    ctx.cull_face = 'back'
    return good, bad


def turn(m, flip):
    """Turns the chosen polygons in the file's own lists: corners, normals, colors, UVs and edges."""
    n = len(m.i); order = np.arange(n); P = np.repeat(np.arange(len(m.start)), m.len); s = m.start[P]; l = m.len[P]; k = np.arange(n) - s
    order = np.where(flip[P], s + (l - k) % l, order); new = m.vi[order]; last = m.start + m.len - 1; out = new.copy(); out[last] = ~new[last]
    def put(e, a, old): e.props[0] = type(old)(old.typecode, a.tolist()) if hasattr(old, 'typecode') else a.astype(old.dtype)
    pi = kid(m.e, b'PolygonVertexIndex'); put(pi, out, pi.props[0]); fl = flip[P]
    g = np.zeros((len(m.start), 3))                                                                       # each polygon's own facing after the turn
    for c in range(3):
        a, b = (c + 1) % 3, (c + 2) % 3; nx = np.arange(n) + 1; nx[last] = m.start; p, q = m.v[new], m.v[new[nx]]
        np.add.at(g[:, c], P, p[:, a] * q[:, b] - p[:, b] * q[:, a])
    for e in m.e.elems:
        if not e or not e.id.startswith(b'LayerElement') or e.id in (b'LayerElementMaterial', b'LayerElementSmoothing'): continue
        mp, rf = kid(e, b'MappingInformationType').props[0], kid(e, b'ReferenceInformationType').props[0]
        vec = e.id in (b'LayerElementNormal', b'LayerElementTangent', b'LayerElementBinormal')
        if vec and mp in (b'ByVertice', b'ByVertex'):                                     # one to a corner, so that a turned face has its own
            for d in e.elems:
                if d is not None and d.props and hasattr(d.props[0], '__len__') and not isinstance(d.props[0], bytes) and len(d.props[0]) and (d.id.endswith(b'Index') or (rf == b'Direct' and len(d.props[0]) % len(m.v) == 0)):
                    put(d, np.array(d.props[0]).reshape(len(m.v), -1)[m.vi].ravel(), d.props[0])
            kid(e, b'MappingInformationType').props[0] = mp = b'ByPolygonVertex'
        if vec and mp != b'ByPolygonVertex': raise SystemExit('%s: %s is %s' % (m.name, e.id, mp))
        if mp != b'ByPolygonVertex': continue
        for d in e.elems:
            if d is None or not d.props or not hasattr(d.props[0], '__len__') or isinstance(d.props[0], bytes): continue
            old = d.props[0]; a = np.array(old); idx = d.id.endswith(b'Index')
            if idx and len(a) == n: put(d, a[order], old)
            elif not idx and rf == b'Direct' and len(a) % n == 0 and len(a): put(d, a.reshape(n, -1)[order].ravel(), old)
        if e.id == b'LayerElementNormal':
            d = kid(e, b'Normals'); old = d.props[0]; a = np.array(old).reshape(-1, 3); ix = kid(e, b'NormalsIndex')
            i = np.array(ix.props[0]) if ix is not None and rf != b'Direct' else np.arange(n)
            wrong = np.zeros(len(m.start)); np.add.at(wrong, P, (a[i] * g[P]).sum(1)); w = fl & (wrong[P] < 0)
            if rf == b'Direct': a[w] *= -1
            else: i[w] = len(a) + np.arange(w.sum()); a = np.concatenate([a, -a[np.array(ix.props[0])[w]]]); put(ix, i, ix.props[0])
            put(d, a.ravel(), old)
    ed = kid(m.e, b'Edges')
    if ed is not None and len(ed.props[0]):
        a = np.array(ed.props[0]); p = P[a]; j = a - m.start[p]; L = m.len[p]; put(ed, np.where(flip[p], m.start[p] + (L - (j + 1) % L) % L, a), ed.props[0])


def twin(m, sel):
    """Gives the chosen polygons a copy facing the other way, at the end of the file's lists."""
    n = len(m.i); P = np.repeat(np.arange(len(m.start)), m.len); pick = np.nonzero(sel[P])[0]; s = m.start[P[pick]]; l = m.len[P[pick]]; src = s + (l - (pick - s)) % l
    cur = np.array(kid(m.e, b'PolygonVertexIndex').props[0]); vi = np.where(cur < 0, ~cur, cur); add = vi[src]; lens = m.len[sel]; e_ = np.cumsum(lens) - 1; add[e_] = ~add[e_]
    def put(e, a, old): e.props[0] = type(old)(old.typecode, a.tolist()) if hasattr(old, 'typecode') else a.astype(old.dtype)
    pi = kid(m.e, b'PolygonVertexIndex'); put(pi, np.r_[cur, add], pi.props[0])
    for e in m.e.elems:
        if not e or not e.id.startswith(b'LayerElement'): continue
        mp, rf = kid(e, b'MappingInformationType').props[0], kid(e, b'ReferenceInformationType').props[0]
        for d in e.elems:
            if d is None or not d.props or not hasattr(d.props[0], '__len__') or isinstance(d.props[0], bytes): continue
            old = d.props[0]; a = np.array(old); idx = d.id.endswith(b'Index'); neg = -1 if d.id == b'Normals' else 1
            if mp == b'ByPolygon' and len(a) == len(m.start): put(d, np.r_[a, a[sel]], old)
            elif mp == b'ByPolygonVertex' and idx and len(a) == n and e.id != b'LayerElementNormal': put(d, np.r_[a, a[src]], old)
            elif mp == b'ByPolygonVertex' and not idx and rf == b'Direct' and len(a) and len(a) % n == 0: b = a.reshape(n, -1); put(d, np.r_[b, neg * b[src]].ravel(), old)
        if e.id == b'LayerElementNormal' and rf != b'Direct':
            d, ix = kid(e, b'Normals'), kid(e, b'NormalsIndex'); a = np.array(d.props[0]).reshape(-1, 3); i = np.array(ix.props[0]); put(ix, np.r_[i, len(a) + np.arange(len(src))], ix.props[0]); put(d, np.r_[a, -a[i[src]]].ravel(), d.props[0])


def check(path, off, fix, sheets=False, skip=re.compile(r'Inside|_R\d_\d|Room_|CaveRock|Vault|^House$|^Imp_|^Crowd_|^Head_')):
    root, ver = parse_fbx.parse(path); did = False; out = []
    for m in meshes(root):
        if skip.search(m.name) or not len(m.start) or len(m.start) > 400000: continue
        two = np.isin(m.pm, [k for k, x in enumerate(m.mats) if re.sub(r'\.\d+$', '', x) in off]);
        g, b = look(m, np.zeros(len(m.start), bool), two, 18)                                                # a quick look first
        if b.sum() < .002 * (g.sum() + b.sum()): continue
        pt = patches(m); flip = np.zeros(len(m.start), bool); g0 = b0 = None
        for _ in range(3):                                                                                   # what stood behind a turned group may show now
            g, b = look(m, flip, two)
            if g0 is None: g0, b0 = g.sum(), b.sum()
            G, B = np.bincount(pt, g), np.bincount(pt, b); w = (B > 12) & (B > 6 * G)
            if not w.any(): break
            flip ^= w[pt]
        for _ in range(2):                                                                                   # single faces left over in a group that faces right
            g, b = look(m, flip, two); w = (b > 12) & (b > 6 * g)
            if not w.any(): break
            flip ^= w
        g, b = look(m, flip, two); left = b.sum() / max(g.sum() + b.sum(), 1); was = b0 / max(g0 + b0, 1)
        if was - left < .002: flip[:] = False                                                                 # not worth touching the file
        sel = (b > 12) & (b > .15 * g) if sheets and left > .01 else np.zeros(len(flip), bool)
        if flip.any() or was > .01: out.append((m.name, was, left, int(flip.sum()), len(flip), m.skin, int(sel.sum())))
        if flip.any() and fix and left < was: turn(m, flip); did = True
        if sel.any() and fix: twin(m, sel); did = True
    if did:
        tmp = path + '.tmp'; encode_bin.write(tmp, convert(root), ver); os.replace(tmp, path)
    return out


if __name__ == '__main__':
    a = sys.argv[1:]; fix = '--fix' in a; sheets = '--sheets' in a; a = [x for x in a if x[:2] != '--']; off = two_sided(a[0])
    for f in a[1:]:
        try: r = check(f, off, fix, sheets)
        except (Exception, SystemExit) as x: print('ERROR', os.path.basename(f), repr(x)[:200]); continue
        for n, was, left, k, of, sk, tw in r: print('%-22s %-26s missing %5.1f%% -> %4.1f%%  turned %d of %d faces%s' % (os.path.basename(f)[:-4], n, was * 100, left * 100, k, of, (', copies %d' % tw if tw else '') + (' SKINNED' if sk else '')), flush=True)
