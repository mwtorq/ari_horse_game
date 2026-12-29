"""Makes everything that stands on a shop's floor solid (B1908; user, Dec 29, 2026, in Mark's shop: "Can walk through stool",
"chest too", "Pets also pass through it"). Only what the builders named had a collider: the counter, the shelves and the middle
tables. The corner tables, the window displays, the crates by the counter and the stools behind it had none.

Here the finished model is taken apart into loose pieces, the pieces that touch are put together again, and every group that
stands on the floor (or the porch) and reaches above the shin gets a box, unless a box already covers it."""

LOW, SHIN = 0.09, 0.22          # m over the floor: a thing starts under LOW and ends over SHIN
TOUCH = 0.012


def _pieces(ob):
    me, W = ob.data, ob.matrix_world
    par = list(range(len(me.vertices)))

    def find(a):
        while par[a] != a:
            par[a] = par[par[a]]
            a = par[a]
        return a
    at, seen = [W @ v.co for v in me.vertices], {}
    for i, p in enumerate(at):
        j = seen.setdefault((round(p.x * 1000), round(p.y * 1000), round(p.z * 1000)), i)
        if j != i:
            par[find(i)] = find(j)
    for p in me.polygons:
        a = find(p.vertices[0])
        for v in p.vertices[1:]:
            par[find(v)] = a
    out = {}
    for i, p in enumerate(at):
        b = out.setdefault(find(i), [p.x, p.y, p.z, p.x, p.y, p.z])
        for k in range(3):
            b[k], b[k + 3] = min(b[k], p[k]), max(b[k + 3], p[k])
    return out.values()


def _touch(a, b):
    return all(a[k] <= b[k + 3] + TOUCH and a[k + 3] >= b[k] - TOUCH for k in range(3))


def _join(boxes):
    groups = []
    for b in boxes:
        b = list(b)
        while True:
            hit = [g for g in groups if _touch(b, g)]
            if not hit:
                break
            for g in hit:
                b = [min(b[k], g[k]) for k in range(3)] + [max(b[k + 3], g[k + 3]) for k in range(3)]
                groups.remove(g)
        groups.append(b)
    return groups


def _reach(cols, w, d, floor, start, r=0.22, step=0.1):
    """The floor spots someone can walk to from the door."""
    solid = [c for c in cols if c[2] - c[5] / 2 < floor + 1.7 and c[2] + c[5] / 2 > floor + 0.36]
    def free(x, y):
        return abs(x) < w / 2 and abs(y) < d / 2 and not any(abs(x - c[0]) < c[3] / 2 + r and abs(y - c[1]) < c[4] / 2 + r for c in solid)
    todo, seen = [(round(start[0] / step), round(start[1] / step))], set()
    while todo:
        q = todo.pop()
        if q in seen or not free(q[0] * step, q[1] * step):
            continue
        seen.add(q)
        todo += [(q[0] + 1, q[1]), (q[0] - 1, q[1]), (q[0], q[1] + 1), (q[0], q[1] - 1)]
    return seen


def add(name, objects, cols, w, d, floor, keeper):
    """Adds boxes to cols (cx, cy, cz, sx, sy, sz), before a deep shop is slid back. keeper: where its shopkeeper stands."""
    loose = []
    for ob in objects:
        for b in _pieces(ob):
            size = [b[k + 3] - b[k] for k in range(3)]
            c = [(b[k + 3] + b[k]) / 2 for k in range(3)]
            if b[2] > floor + 1.0 or b[5] < floor + 0.03 or max(size[0], size[1]) > 2.2 or size[2] > 2.6:
                continue                                      # on a wall or the ceiling, flat on the floor, or the building itself
            if any(q[3] * q[4] < 20 and abs(c[0] - q[0]) <= q[3] / 2 + 0.1 and abs(c[1] - q[1]) <= q[4] / 2 + 0.1
                   and abs(c[2] - q[2]) <= q[5] / 2 + 0.35 for q in cols):
                continue                                      # already solid, or goods that lie on something that is
            loose.append(b)
    before = _reach(cols, w, d, floor, (0.0, -d / 2 + 0.7))
    made = 0
    for g in _join(loose):
        if g[2] > floor + LOW or g[5] < floor + SHIN or max(g[3] - g[0], g[4] - g[1]) > 2.6:
            continue
        dx, dy = max(g[0] - keeper[0], keeper[0] - g[3], 0.0), max(g[1] - keeper[1], keeper[1] - g[4], 0.0)
        if (dx * dx + dy * dy) ** 0.5 < 0.42:
            print("SOLID", name, "left alone, the shopkeeper stands there:", [round(v, 2) for v in g])
            continue
        cols.append(((g[0] + g[3]) / 2, (g[1] + g[4]) / 2, (g[2] + g[5]) / 2, max(0.1, g[3] - g[0]), max(0.1, g[4] - g[1]), g[5] - g[2]))
        made += 1
    after = _reach(cols, w, d, floor, (0.0, -d / 2 + 0.7))
    lost = len([q for q in before - after if not any(abs(q[0] * 0.1 - c[0]) < c[3] / 2 + 0.32 and abs(q[1] * 0.1 - c[1]) < c[4] / 2 + 0.32 for c in cols[-made:])]) if made else 0
    print("SOLID", name, made, "things on the floor made solid;", "WARN %d spots shut off" % lost if lost > 8 else "every aisle still open")
