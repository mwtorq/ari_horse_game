"""The old barn's siding and roof before its repair: barn red gone chalky in the sun, worn off board by board down to silver-gray
wood. It took the place of a dark purple red with even blotches of bare wood, like camouflage. Roof: separate sheets of
ribbed iron, each rusted in its own way, with rust running down the ribs from laps and nails (B1984).

    python3 -I Tools/blender/paint_barn_worn.py Assets/Ranch/Art
    python3 -I Tools/style/real_grain.py barn_red_worn_diff.jpg roof_rust_diff.jpg          then the bright look's copy

Made from our barn_planks_diff.jpg (its boards and their gaps) and boards_grey_diff.jpg (the bare wood), corrugated_iron_diff.jpg and
rust_diff.jpg. build_rundown.py calls paint() and roof() itself. make_season_ground.py makes the snowy roof from this one.
"""
import os, sys
import numpy as np
from PIL import Image

S = 1024
PAINT, WOOD = np.array([134, 63, 51.]), np.array([136, 128, 117.])


def noise(sx, sy, seed):
    """Smooth noise that wraps; sx and sy are the size of its spots in pixels."""
    f = np.fft.fft2(np.random.default_rng(seed).standard_normal((S, S)))
    ky, kx = np.meshgrid(np.fft.fftfreq(S), np.fft.fftfreq(S), indexing="ij")
    n = np.real(np.fft.ifft2(f * np.exp(-((kx * sx) ** 2 + (ky * sy) ** 2))))
    return (n - n.mean()) / n.std()


def paint(tex):
    def load(name):
        return np.asarray(Image.open(os.path.join(tex, name)).convert("RGB").resize((S, S), Image.LANCZOS), float)
    red, grey = load("barn_planks_diff.jpg").mean(2), load("boards_grey_diff.jpg").mean(2)
    # the gaps between the boards, from the picture itself
    col = red.mean(0)
    local = np.convolve(np.tile(col, 3), np.ones(61) / 61, "same")[S:2 * S]
    dark = local - col
    cuts = [x for x in range(S) if dark[x] > 6 and dark[x] >= max(dark[(x + d) % S] for d in range(-16, 17))]
    board = np.searchsorted(cuts, np.arange(S), side="right") % len(cuts)
    rng = np.random.default_rng(190)
    n = len(cuts)
    wear, tone, warm = rng.normal(0, .42, n), rng.normal(1, .07, n), rng.normal(0, .035, n)
    worst = rng.choice(n, 4, replace=False)
    wear[worst] += 0.45                                         # a few boards barer than the rest
    # each board's own slide of the grain, so the wear never runs on from one board to the next
    slide = rng.integers(0, S, n)
    rows = (np.arange(S)[:, None] + slide[board][None]) % S
    cols = np.broadcast_to(np.arange(S)[None], (S, S))
    streaks = (noise(5, 120, 1) * .6 + noise(2.2, 45, 2) * .5)[rows, cols]
    zones = noise(40, 260, 3)[rows, cols] * .55
    # paint goes first along a board's edges
    edge = np.min(np.abs((np.arange(S)[:, None] - np.array(cuts)[None] + S / 2) % S - S / 2), axis=1)
    lip = np.exp(-edge / 5.0) * .5
    m = streaks + zones + wear[board][None] + lip[None]
    t = np.quantile(m, .70)
    bare = np.clip((m - t) / .32, 0, 1)
    thin = np.clip((m - t + .9) / .9, 0, 1) * (1 - bare)        # chalky, rubbed paint beside the bare wood
    gap = np.clip((local - red) / 60, 0, 1)
    grain = (grey - grey.mean()) / 255
    wood = WOOD * (1 + 1.5 * grain)[..., None] * (1 + .5 * (tone[board] - 1))[None, :, None]
    chalk = np.clip(noise(26, 150, 5) * .05 + 1, .85, 1.15)
    coat = PAINT * (tone[board][None] * chalk * (1 + .55 * grain))[..., None] * np.stack([np.ones(n), 1 + warm, 1 + 1.4 * warm], 1)[board][None]
    coat = coat * (1 - .32 * thin[..., None]) + (PAINT * .5 + WOOD * .5) * (.32 * thin[..., None])
    rim = np.clip(1 - np.abs(m - t - .03) / .1, 0, 1)           # the lifted rim of the paint
    out = coat * (1 - bare[..., None]) + wood * bare[..., None]
    out *= (1 - .16 * rim - .62 * gap)[..., None]
    Image.fromarray(np.clip(out, 0, 255).astype("uint8")).save(os.path.join(tex, "barn_red_worn_diff.jpg"), quality=90)
    print("RESULT barn_red_worn", n, "boards, bare", round(float(bare.mean()), 2), "average", out.reshape(-1, 3).mean(0).round())


def roof(tex):
    """Ribs run up and down the picture, fifteen to its two meters, five to a sheet; the top of the picture is uphill."""
    def load(name):
        return np.asarray(Image.open(os.path.join(tex, name)).convert("RGB").resize((S, S), Image.LANCZOS), float)
    iron, rust = load("corrugated_iron_diff.jpg"), load("rust_diff.jpg")
    rng = np.random.default_rng(1951)
    y, x = np.mgrid[0:S, 0:S]
    sheet = np.minimum(x * 3 // S, 2)
    age, tone, lap = np.array([.1, .38, -.2]), np.array([1.0, .93, 1.07]), np.array([.18, .55, .86]) * S
    below = (y - lap[sheet]) % S                                # how far under its sheet's upper lap a point is
    streak = noise(4, 150, 11) * .55 + noise(9, 260, 12) * .6 + noise(30, 90, 13) * .45
    m = streak + age[sheet]
    m = m + 1.5 * np.exp(-below / 60.0) + 1.1 * np.exp(-((S - below) / 16.0))       # wet laps rust first
    side = np.minimum(x % (S / 3), S / 3 - x % (S / 3))
    m = m + .9 * np.exp(-side / 7.0)
    # nails on every other rib, each with its own run of rust under it
    heads = np.zeros((S, S))
    for row in range(4):
        for rib in range(15):
            if (rib + row) % 2:
                continue
            cx, cy = (rib + .5) * S / 15, (row * S / 4 + lap[min(int(rib // 5), 2)] + 20) % S
            dx, dy = np.minimum(np.abs(x - cx), S - np.abs(x - cx)), (y - cy) % S
            run = rng.uniform(40, 150)
            m += rng.uniform(.5, 1.7) * np.exp(-(dx / 5.0) ** 2) * np.exp(-dy / run) * (dy < S * .6)
            heads = np.maximum(heads, np.clip(4.2 - np.hypot(dx, np.minimum(dy, S - dy)), 0, 1))
    r = np.clip((m - np.quantile(m, .38)) / 1.7, 0, 1)[..., None]
    deep = np.clip((m - np.quantile(m, .86)) / 1.0, 0, 1)[..., None]
    iron = iron * .35 + iron.mean(2, keepdims=True) * .65
    zinc = iron / iron.mean() * np.array([122, 121, 116.]) * (tone[sheet] * (1 + .05 * noise(20, 200, 14)))[..., None]
    old = rust / rust.reshape(-1, 3).mean(0) * np.array([126, 80, 54.])
    out = zinc * (1 - r) + old * r
    out = out * (1 - .38 * deep)
    out *= (1 - .45 * np.exp(-below / 2.2) - .35 * np.clip(1 - side / 1.6, 0, 1))[..., None]      # the cut edge of each sheet
    out = out * (1 - heads[..., None]) + np.array([92, 74, 60.]) * heads[..., None]
    Image.fromarray(np.clip(out, 0, 255).astype("uint8")).save(os.path.join(tex, "roof_rust_diff.jpg"), quality=90)
    print("RESULT roof_rust average", out.reshape(-1, 3).mean(0).round())


if __name__ == "__main__":
    T = os.path.join(os.path.abspath(sys.argv[1]), "Textures")
    paint(T)
    roof(T)
