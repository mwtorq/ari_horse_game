"""Ground paint at Ridge Vineyard (B1984, asked by the Ridge Vineyard thread): tilled, mottled soil under the vine rows
and worn dirt aprons and wheel tracks in the farm yard, so the rows and doors don't stand in lawn.
Patches splat.bin; runs at the end of make_world.py and paints the same thing each time:
python3 -I ridge_ground.py <Assets/World/Data>
"""
import json, math, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
PATH, LAYERS = 2, 10
HALF = float(json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8")).get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
i0, i1 = int((230 + HALF) / D), int((400 + HALF) / D)
j0, j1 = int((3370 + HALF) / D), int((3520 + HALF) / D)
I, J = np.mgrid[i0:i1, j0:j1]
X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
want = np.zeros(X.shape)                      # the share of dirt wanted in each cell


def box(cx, cz, w, d, fade):
    """1 inside a w x d rectangle (x by z) centered there, falling to 0 over fade meters outside it."""
    dx = np.maximum(np.abs(X - cx) - w / 2, 0)
    dz = np.maximum(np.abs(Z - cz) - d / 2, 0)
    return np.clip(1 - np.hypot(dx, dz) / fade, 0, 1)


def track(a, b, wide=1.3):
    ax, az, bx, bz = *a, *b
    t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / ((bx - ax) ** 2 + (bz - az) ** 2), 0, 1)
    return np.clip(1 - (np.hypot(X - ax - t * (bx - ax), Z - az - t * (bz - az)) - wide / 2) / D, 0, 1)


rng = np.random.default_rng(1984)             # soft noise with features about 6 m across
coarse = rng.random((X.shape[0] // 3 + 3, X.shape[1] // 3 + 3))
noise = np.kron(coarse, np.ones((3, 3)))[:X.shape[0], :X.shape[1]]
noise = (noise + np.roll(noise, 1, 0) + np.roll(noise, 1, 1) + np.roll(noise, -1, 0) + np.roll(noise, -1, 1)) / 5
for cx, cz, w, d in ((3398, 300.5, 8, 4), (3396, 362, 14, 5), (3420.5, 358, 5, 5), (3419, 300, 4, 12), (3389.5, 384, 4, 11), (3413.5, 330, 6, 8)):
    want = np.maximum(want, 0.8 * box(cx, cz, w, d, 2.5))                                     # worn aprons at the doors
for a, b in (((3396, 362), (3413.5, 330)), ((3413.5, 330), (3455, 330))):                     # wheel tracks: one cell wide is as fine as it gets
    want = np.maximum(want, 0.6 * track(a, b))
want = np.maximum(want, 0.6 * box(3395.7, 393.4, 5.8, 5.4, 1.0))                             # the kitchen garden's beds: no lawn through them
# The farm yard itself (B1984, build 3713: "grass islands with ruler-straight edges"): worn ground in rounded, uneven
# shapes round the doors and where the tracks meet, which swallow the square corners of the older paint.
for cx, cz, rx, rz in ((3413.5, 330, 9, 8), (3396, 362, 9, 6), (3398, 301, 8, 6), (3420, 357, 6, 5), (3404, 345, 5, 6), (3405, 315, 5, 6)):     # smaller: build 3729 showed one wide bare patch
    rr = np.hypot((X - cx) / rx, (Z - cz) / rz) / (0.78 + 0.45 * noise)
    want = np.maximum(want, 0.86 * np.clip((1.0 - rr) * 4.0, 0, 1))
# Build 3737: grass grew through the floors inside the tasting room, bunkhouse, winery, cellar and barn, because setting
# the yard had turned the ground under them to lawn. Every building's footprint is bare.
# The paint is in 2.3 m cells and the grass reads it blended, so each box is the footprint plus a cell all round.
for cx, cz, w, d in ((3398, 310.25, 11, 12.5), (3423, 300, 8.6, 12), (3425.35, 330, 19.7, 11), (3428, 358, 14, 5.5), (3396, 356, 14, 8), (3396, 384, 9.6, 12)):
    want = np.maximum(want, box(cx, cz, w + 2 * D, d + 2 * D, 2.0))
built = want >= 0.999                          # under the buildings: always bare
cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
yard = box(3477.5, 300.0, 44.0, 102.0, 3.0) <= 0                # not in the vineyard block, whose soil stays mottled
# Build 3737: the yard and the lanes through it were one flat pale sheet. Damp, darker earth now lies through the bare
# ground in soft patches (the forest layer is the world's dark earth). Any dark earth an earlier run put there is first
# folded back into the dirt, so the paint below starts from the same ground every time.
FOREST = 4
plot = (box(3410.0, 338.0, 62.0, 106.0, 0.5) > 0) & yard       # the whole farmstead: house to bunkhouse, lane to cellar
fold = np.where(plot & (cur[..., PATH] + cur[..., FOREST] >= 0.6), cur[..., FOREST], 0)
cur[..., PATH] += fold
cur[..., FOREST] -= fold
before = splat[i0:i1, j0:j1].copy()
# Build 3729: dirt painted by earlier, bigger versions of this tool stayed (it only ever added), so the yard round the
# farm buildings is now SET to what is wanted there, except on the roads, which keep their own paint.
roads = np.zeros(X.shape, bool)
lane, core = np.zeros(X.shape), np.zeros(X.shape, bool)
for rd in json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8")).get("roads", []):
    f = rd.get("flat", [])
    for ax_, az_, bx_, bz_ in zip(f[0::2], f[1::2], f[2::2], f[3::2]):
        if min(ax_, bx_) > 3460 or max(ax_, bx_) < 3370 or min(az_, bz_) > 400 or max(az_, bz_) < 230:
            continue
        roads |= track((ax_, az_), (bx_, bz_), 5.0) > 0.5
        lane = np.maximum(lane, track((ax_, az_), (bx_, bz_), 4.0))
        core |= track((ax_, az_), (bx_, bz_), 2.4) > 0.5
# Build 3738, from the air: the dirt met the lawn in ruler-straight rectangles along the lanes and round the buildings.
# All the worn ground of the farm (lanes, aprons, yard) is now one soft shape with a ragged, wandering edge: blurred, then
# cut off at a level that drifts with the noise. Only the middle of each lane and the buildings' footprints are fixed.
G = np.maximum(want, lane)
for _ in range(2):
    G = (2 * G + np.roll(G, 1, 0) + np.roll(G, -1, 0) + np.roll(G, 1, 1) + np.roll(G, -1, 1)) / 6
wander = np.random.default_rng(3738).random(X.shape)
for _ in range(2):
    wander = (wander + np.roll(wander, 1, 0) + np.roll(wander, -1, 0) + np.roll(wander, 1, 1) + np.roll(wander, -1, 1)) / 5
wander = np.clip((wander - wander.min()) / (wander.max() - wander.min()), 0, 1)
ragged = np.clip((G - (0.24 + 0.22 * noise + 0.22 * wander)) * 5.0, 0, 1)
want = np.where(plot, np.maximum(np.where(built | core, 1.0, 0.0), 0.88 * ragged), want)
farm = plot
# the yard's worn dirt: where it was half dirt, lone tufts of grass stood on it like stamps; make it bare dirt (B1984)
tot = np.where(farm, want, np.maximum(want, cur[..., PATH]))
want = np.where(yard & (tot >= 0.5), np.maximum(tot, 0.72), want)
cut = np.where(farm, np.clip(cur[..., PATH] - want, 0, 1), 0)
cur[..., PATH] -= cut
cur[..., 0] += cut * 0.7                      # grass
cur[..., 1] += cut * 0.3                      # meadow
cut_n = int((cut > 0.02).sum())
add = np.clip(want - cur[..., PATH], 0, 1)    # only ever more dirt, so a second run changes nothing
rest = 1 - cur[..., PATH]
k = np.where(rest > 1e-6, (rest - add) / np.maximum(rest, 1e-6), 0)
new = cur * k[..., None]
new[..., PATH] = cur[..., PATH] + add
fine = np.random.default_rng(3737).random(X.shape)
for _ in range(3):
    fine = (fine + np.roll(fine, 1, 0) + np.roll(fine, -1, 0) + np.roll(fine, 1, 1) + np.roll(fine, -1, 1)) / 5
fine = np.clip((fine - fine.min()) / (fine.max() - fine.min()), 0, 1)
# Build 3738: still "a pale chalk color", so every bare cell now carries dark earth, more of it in the damp patches.
damp = np.where(plot & (new[..., PATH] >= 0.6), 0.22 + 0.2 * np.clip(1.6 * noise + 1.4 * fine - 1.25, 0, 1), 0) * new[..., PATH]
damp = np.minimum(damp, np.clip(1.6 * new[..., PATH] - 1.02, 0, 1))      # never so much that grass could come up through it
new[..., PATH] -= damp                        # stays bare: WorldGrass counts dirt 1.6 and dark earth 0.6
new[..., FOREST] += damp
splat[i0:i1, j0:j1] = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
changed = int((np.abs(splat[i0:i1, j0:j1].astype(int) - before.astype(int)).max(-1) > 5).sum())

# The vineyard block (B1984, build 3710: "stark pale stripes between the vine rows"): dark tilled earth under the vines
# in place of pale path dirt. The forest layer is the world's dark earth (leaf litter); no trees come from the paint.
FOREST, GRASS, MEADOW, FIELD = 4, 0, 1, 3
cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
# Build 3713: the forest layer alone read as lawn (grass still grows on it), so the soil between the rows was gone.
# Now each cell of the block is SET to a brown earth mix: pale dirt and dark litter together, on which no grass grows
# (WorldGrass: bare = path * 1.6 + forest * 0.6). Set, never added, so any number of runs and regenerations give the same.
blk = box(3477.5, 300.0, 44.0, 102.0, 2.0) >= 0.5
soil = np.zeros(cur.shape)
soil[..., PATH] = np.maximum(0.40 + 0.12 * noise, want)
soil[..., FOREST] = 1.0 - soil[..., PATH]
changed += int((blk & (np.abs(cur - soil).max(-1) > 0.02)).sum())
cur = np.where(blk[..., None], soil, cur)
splat[i0:i1, j0:j1] = np.round(cur / np.maximum(cur.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)

# The fields beside it (B2560): worked soil under the lavender and along its middle lane, and a mown hay meadow whose
# cut strips lie one pale and dry, one green, as the mower went up and down. Edges fade over a cell and wander a little.
# Painted into the same window of the sheet, so the boxes stay inside x 3370-3520; the meadow reaches south of it.
w0, w1 = int((190 + HALF) / D), int((275 + HALF) / D)
I, J = np.mgrid[w0:w1, j0:j1]
X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
cur = splat[w0:w1, j0:j1].astype(np.float64) / 255
wob = np.random.default_rng(2560).random(X.shape)
for _ in range(2):
    wob = (wob + np.roll(wob, 1, 0) + np.roll(wob, -1, 0) + np.roll(wob, 1, 1) + np.roll(wob, -1, 1)) / 5
wob = np.clip((wob - wob.min()) / (wob.max() - wob.min()), 0, 1)
lav = np.clip(1.6 * box(3439.0, 242.0, 24.5, 40.5, 5.0) - 0.6 * wob, 0, 1)
soil = np.zeros(cur.shape)
soil[..., PATH] = 0.42 + 0.12 * wob
soil[..., FOREST] = 1.0 - soil[..., PATH]
hay = np.clip(1.9 * box(3481.0, 219.0, 41.0, 36.0, 9.0) - 0.9 * wob, 0, 1) * (1 - lav) * (cur[..., PATH] < 0.2)
bend = 0.9 * np.sin(Z / 13.0) + 0.5 * np.sin(Z / 5.3 + 1.0)                            # the mower does not run on rails
stripe = 0.5 + 0.5 * np.sin((X - 3481.0 + bend) * 2 * math.pi / (4 * D))             # strips two cells (4.7 m) wide
stubble = np.zeros(cur.shape)
stubble[..., FIELD] = 0.38 + 0.34 * stripe
stubble[..., GRASS] = 1.0 - stubble[..., FIELD]
new = cur * (1 - lav - hay)[..., None] + soil * lav[..., None] + stubble * hay[..., None]
fields = (slice(w0, w1), slice(j0, j1), np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8), lav + hay > 0.01)

# The lawns round the farm (B1984, build 3710: "flat bright lawn"): drifts of sparse meadow grass and dry, withered
# patches through the mown green, in soft shapes 15 to 40 m across, fading out toward the edge of the farm's land.
# Build 3713, seen from the air: still one flat lime lawn out to the hills. So the drifts now run over the pastures
# and big lawns all round the farm (550 x 550 m), in two sizes: fields 60 to 120 m across and patches 15 to 40 m.
LX0, LX1, LZ0, LZ1 = 3150.0, 3700.0, 40.0, 590.0
a0, a1 = int((LZ0 + HALF) / D), int((LZ1 + HALF) / D)
b0, b1 = int((LX0 + HALF) / D), int((LX1 + HALF) / D)
I, J = np.mgrid[a0:a1, b0:b1]
X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D


def drift(seed, step):
    g = np.random.default_rng(seed).random((X.shape[0] // step + 3, X.shape[1] // step + 3))
    n = np.kron(g, np.ones((step, step)))[:X.shape[0], :X.shape[1]]
    for _ in range(min(step * 4, 60)):                           # box blurs: soft shapes about step cells across
        n = (n + np.roll(n, 1, 0) + np.roll(n, -1, 0) + np.roll(n, 1, 1) + np.roll(n, -1, 1)) / 5
    return np.clip((n - n.min()) / (n.max() - n.min() + 1e-9), 0, 1)


edge = np.clip(np.minimum.reduce([X - LX0, LX1 - X, Z - LZ0, LZ1 - Z]) / 60.0, 0, 1)


def soft(seed, size):
    """Smooth noise, 0 to 1, its lumps about `size` meters across and pulled out of square."""
    g = np.random.default_rng(seed).random((64, 64))
    wx = X - LX0 + 0.35 * size * np.sin(Z / size * 1.9 + seed) + 0.2 * size * np.sin((X + Z) / size * 1.3)
    wz = Z - LZ0 + 0.35 * size * np.sin(X / size * 1.7 + 2 * seed) + 0.2 * size * np.sin((X - Z) / size * 1.1)
    u, v = (wx * 0.83 + wz * 0.56) / size + 12, (wz * 0.83 - wx * 0.56) / size + 12
    b, a = np.floor(u).astype(int), np.floor(v).astype(int)
    fu, fv = u - b, v - a
    fu, fv = fu * fu * (3 - 2 * fu), fv * fv * (3 - 2 * fv)
    a, b = a % 63, b % 63
    return (g[a, b] * (1 - fu) + g[a, b + 1] * fu) * (1 - fv) + (g[a + 1, b] * (1 - fu) + g[a + 1, b + 1] * fu) * fv


cur = splat[a0:a1, b0:b1].astype(np.float64) / 255
green = cur[..., GRASS] + cur[..., MEADOW] + cur[..., FIELD]
big = drift(843, 36)
meadow = edge * np.clip(0.15 + 0.5 * drift(841, 8) + 0.5 * np.clip(big * 2.4 - 1.0, 0, 1), 0, 0.9)
# Build 3738, from the vineyard's end: still one flat green out to the trees. The dry drifts now cover more ground, and
# a third tone lies through the lawn: darker, damper green (a little of the dark-earth layer) in the hollows' shapes.
# From straight above (Jan 1, 2027) they filled a square, with straight sides and a ruler-straight stripe down the west:
# they now thin out from the farm in a ragged oval, in shapes with no grain of the grid, and what the square had left
# outside them goes back to meadow.
oval = np.hypot((X - 3440.0) / 262.0, (Z - 315.0) / 262.0) + 0.30 * (soft(851, 70) - 0.5) + 0.16 * (soft(852, 26) - 0.5)
dry = np.clip((1.02 - oval) / 0.55, 0, 1) * edge * np.clip(0.62 * np.clip(soft(842, 30) * 2.4 - 0.95, 0, 1) + 0.5 * np.clip(soft(844, 78) * 2.6 - 1.05, 0, 1), 0, 0.78)
# (Up to 0.36 stays: green_drifts.py, which runs later, lays that much here to meet the plain.)
over = np.clip(cur[..., FIELD] - np.maximum(dry + 0.03, 0.36), 0, 1) * (cur[..., PATH] < 0.05)
over *= np.round(over * 255) >= 1
cur[..., FIELD] -= over
cur[..., MEADOW] += 0.6 * over
cur[..., GRASS] += 0.4 * over
changed += int((over > 0.02).sum())
dark = edge * 0.2 * np.clip(drift(845, 20) * 2.4 - 1.0, 0, 1) * (1.0 - dry)
for L, share in ((MEADOW, meadow), (FIELD, dry), (FOREST, dark)):
    add = np.minimum(np.clip(share * green - cur[..., L], 0, 1), cur[..., GRASS])      # only ever taken from the mown grass
    cur[..., L] += add
    cur[..., GRASS] -= add
    changed += int((add > 0.02).sum())
splat[a0:a1, b0:b1] = np.round(cur / np.maximum(cur.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
# the fields go on last, over the drifts, and a second run finds them there
part = splat[fields[0], fields[1]]
changed += int((np.abs(part.astype(int) - fields[2].astype(int)).max(-1) > 5)[fields[3]].sum())
part[fields[3]] = fields[2][fields[3]]
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("ridge ground: %d cells painted" % changed)
