"""Fetch the CC0 Poly Haven shop goods (glTF, 1k) that shop_goods.py uses, into <out_dir>/<id>/.

Run: python3 -I fetch_goods.py <out_dir>          (ids are read from shop_goods.ASSETS)
Keeps the mesh (.bin) and the color and normal maps only; the atlas packs metal and smoothness itself.
"""
import ast, concurrent.futures as cf, json, os, sys, urllib.request

OUT = sys.argv[1]
HERE = os.path.dirname(os.path.abspath(__file__))
tree = ast.parse(open(os.path.join(HERE, "shop_goods.py")).read())
ASSETS = next(ast.literal_eval(n.value) for n in tree.body if isinstance(n, ast.Assign)
              and isinstance(n.targets[0], ast.Name) and n.targets[0].id == "ASSETS")
IDS = sorted({v[0] for v in ASSETS.values()})
UA = {"User-Agent": "goods-fetch/1.0"}          # api.polyhaven.com refuses requests without one


def op(u):
    return urllib.request.urlopen(urllib.request.Request(u, headers=UA))


def get(u, p):
    if os.path.exists(p):
        return
    os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "wb").write(op(u).read())


def one(i):
    try:
        g = json.load(op("https://api.polyhaven.com/files/" + i))["gltf"]["1k"]["gltf"]
        get(g["url"], os.path.join(OUT, i, i + ".gltf"))
        for rel, v in g.get("include", {}).items():
            if rel.endswith((".jpg", ".png")) and "_diff" not in rel and "_nor_gl" not in rel:
                continue
            get(v["url"], os.path.join(OUT, i, rel))
        return i + " ok"
    except Exception as e:
        return i + " FAIL " + str(e)[:80]


with cf.ThreadPoolExecutor(6) as ex:
    for r in ex.map(one, IDS):
        print(r)
