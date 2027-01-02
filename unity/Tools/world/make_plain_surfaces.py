"""Real surfaces for what used to be one flat color each (B1984), in Textures/Town: town_rust_diff.jpg, town_drum_diff.jpg (paint
chipped to rust), town_galv_diff.jpg and town_galv_old_diff.jpg (zinc, new and rust-streaked), town_clay_diff.jpg (terra-cotta),
town_canvas_diff.jpg (clean canvas) town_ballast_diff.jpg (a railroad's broken stone) and
lichen_rock_diff.jpg (the brooks' stones) and
town_painted_brick_diff.jpg (the lighthouse: lime paint over our own brick wall picture, chipped and rain-streaked) and
town_shutter_diff.jpg (one louvered window shutter, tinted by its material). Each keeps close to the average
color its material had, except that the drums' blue is duller than the toy blue it was.

Rust and chips come from Poly Haven's rust_coarse_01 and rusty_metal_04, the stone from gravel_floor_02 and mossy_rock (all CC0); the rest is
drawn here.

Run from unity/: python3 -I Tools/world/make_plain_surfaces.py [folder for downloads]
"""
import os, sys, urllib.request
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter
from scipy.spatial import cKDTree

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "Assets", "World", "Art", "Textures", "Town")
CACHE = sys.argv[1] if len(sys.argv) > 1 else "/tmp/ph"
N = 512


def get(name):
    path = os.path.join(CACHE, "%s_diff_1k.jpg" % name)
    if not os.path.exists(path):
        os.makedirs(CACHE, exist_ok=True)
        req = urllib.request.Request("https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/%s/%s_diff_1k.jpg" % (name, name), headers={"User-Agent": "asset-fetch"})
        open(path, "wb").write(urllib.request.urlopen(req, timeout=60).read())
    return np.asarray(Image.open(path).convert("RGB").resize((N, N), Image.LANCZOS), float)


def even(a, far=70):
    """The same picture without its big light and dark patches, which would repeat; mean 1."""
    light = np.maximum(a @ (.3, .59, .11), 5.0)
    flat = a / gaussian_filter(light, far, mode="wrap")[..., None]
    return flat / flat.reshape(-1, 3).mean(0)


def save(name, a):
    Image.fromarray(np.clip(a + .5, 0, 255).astype(np.uint8)).save(os.path.join(OUT, name), quality=90)
    print(name, a.reshape(-1, 3).mean(0).round())


rng = np.random.default_rng(1984)
noise = lambda s: (lambda g: g / g.std())(gaussian_filter(rng.standard_normal((N, N)), s, mode="wrap"))
coat = even(get("rust_coarse_01"))
rust = np.array((102.0, 56.0, 31.0)) * coat ** 1.25
save("town_rust_diff.jpg", rust)

metal = get("rusty_metal_04")
bare = gaussian_filter((metal[..., 0] - metal[..., 2]) / (metal.sum(-1) + 20), 0.7, mode="wrap")      # how rusty each spot is
bare = bare - gaussian_filter(bare, 60, mode="wrap") + 0.012 * noise(40)
edge = np.quantile(bare, 0.86)
chip = np.clip((bare - edge) / 0.03, 0, 1)[..., None]
stain = np.clip(gaussian_filter(chip[..., 0], (14, 3), mode="wrap") * 1.3, 0, 0.55)[..., None]         # rust runs down from a chip
paint = np.array((47.0, 76.0, 108.0)) * (1 + 0.05 * noise(30) + 0.03 * noise(5) + 0.02 * noise(1))[..., None]
save("town_drum_diff.jpg", (paint * (1 - stain) + rust * 1.1 * stain) * (1 - chip) + rust * chip)

pts = rng.random((900, 2)) * N                                                                         # zinc crystals, 3 cm across
tone = rng.normal(0, 1, 900)
tree = cKDTree(np.concatenate([pts + (i * N, j * N) for i in (-1, 0, 1) for j in (-1, 0, 1)]))
yy, xx = np.mgrid[:N, :N]
near = tree.query(np.stack([yy.ravel(), xx.ravel()], 1))[1] % 900
g = 0.66 * (1 + 0.055 * gaussian_filter(tone[near].reshape(N, N), 0.8, mode="wrap") + 0.05 * noise(45) + 0.02 * noise(2))
save("town_galv_diff.jpg", g[..., None] * np.array((0.985, 1.0, 1.015)) * 255)

old = g[..., None] * np.array((0.96, 0.985, 0.99)) * 255 * 0.97                                        # years of weather: chalky, with rust run down from seams
streak = np.clip(gaussian_filter(rng.standard_normal((N, N)), (46, 1.6), mode="wrap"), 0, None)
streak = np.clip(streak / streak.std() * 0.55 - 0.95, 0, 1) * np.clip(0.45 + 0.35 * noise(50), 0, 1)
white = np.clip(0.10 + 0.07 * noise(24) + 0.05 * noise(3), 0, 0.5)[..., None]
old = old * (1 - white) + 190 * white
save("town_galv_old_diff.jpg", old * (1 - 0.6 * streak[..., None]) + rust * 1.25 * 0.6 * streak[..., None])

clay = np.array((158.0, 86.0, 54.0)) * (1 + 0.05 * noise(36) + 0.035 * noise(4) + 0.03 * noise(0.8) + 0.02 * np.sin(np.arange(N)[:, None] / N * 2 * np.pi * 40 + 0.5 * noise(30)))[..., None]
bloom = np.clip(0.10 + 0.13 * noise(26) + 0.07 * noise(5) + 0.05 * noise(1.2), 0, 0.55)[..., None]        # lime that came out of the clay
save("town_clay_diff.jpg", clay * (1 - bloom) + np.array((196.0, 176.0, 158.0)) * bloom)

thread = 0.022 * np.sin(np.arange(N) * 2 * np.pi * 128 / N)
cloth = 1 + thread[:, None] + thread[None, :] + 0.018 * noise(1) + 0.022 * noise(9) + 0.022 * noise(48)
soil = np.clip(0.05 * noise(34) + 0.03 * noise(8) - 0.03, 0, 0.2)[..., None]
save("town_canvas_diff.jpg", np.array((229.0, 224.0, 205.0)) * cloth[..., None] * (1 - soil * np.array((0.5, 0.65, 0.95))))

stone = even(get("gravel_floor_02"), 50)
save("town_ballast_diff.jpg", np.array((118.0, 112.0, 104.0)) * (1 + (stone - 1) * np.array((0.95, 0.95, 0.95))))

rock = get("mossy_rock")
light = (rock @ (.3, .59, .11))[..., None]
rock = light + (rock - light) * 0.72                                                                  # the photo's lichen is a shade too yellow-green for a shaded brook
save("lichen_rock_diff.jpg", even(rock, 60) * np.array((112.0, 113.0, 97.0)) * 1.0)

brick = np.asarray(Image.open(os.path.join(OUT, "town_brick_diff.jpg")).convert("RGB"), float)
M = brick.shape[0]
light = brick @ (.3, .59, .11)
field = lambda sy, sx: (lambda g: g / g.std())(gaussian_filter(rng.standard_normal((M, M)), (sy, sx), mode="wrap"))
joint = np.clip((82 - (brick[..., 0] - brick[..., 2])) / 25, 0, 1)                                     # mortar is gray, brick is not
joint = gaussian_filter(joint, 1.2, mode="wrap")
grain = np.clip((light - gaussian_filter(light, 6, mode="wrap")) / 40, -1, 1)
paint = np.array((226.0, 223.0, 214.0)) * (1 - 0.17 * joint + 0.05 * grain * (1 - joint) + 0.018 * field(40, 40))[..., None]
streak = np.clip(field(120, 3) * 0.6 + field(60, 8) * 0.5 - 0.5, 0, 2)[..., None]                       # rain has drawn the dirt down the wall
paint = paint * (1 - streak * np.array((0.055, 0.065, 0.085)))
chip = np.clip((field(4, 6) * 0.55 + field(1.3, 1.6) * 0.4 + field(40, 40) * 0.7 - 0.5 * joint - 2.3) * 4, 0, 1)[..., None]
save("town_painted_brick_diff.jpg", paint * (1 - chip) + (brick * 0.8 + 30) * chip)

H_, W_ = 1024, 384                                                                                    # one louvered shutter, drawn twice as fine and halved
v, u = np.mgrid[0:H_, 0:W_].astype(float)
slat = (v % 34) / 34                                                                                  # each slat: light at its top edge, falling into shade under the next
face = 0.60 + 0.38 * np.sin(np.clip(slat * 1.25, 0, 1) * np.pi) ** 0.7 - 0.35 * (slat > 0.86)
frame = (u < 52) | (u > W_ - 53) | (v < 62) | (v > H_ - 82) | (abs(v - H_ * 0.52) < 34)
inner = gaussian_filter(frame.astype(float), 5)
tone = np.where(frame, 0.97, face * (1 - 0.35 * np.clip(inner * 2, 0, 1)))                             # the slats lie back, in the frame's shade
tone -= 0.30 * (((abs(u - 52) < 2) | (abs(u - W_ + 53) < 2)) & ((v < 62) | (v > H_ - 82) | (abs(v - H_ * 0.52) < 34)))   # joints of rails and stiles
tone -= 0.12 * ((u < 5) | (u > W_ - 6) | (v < 5) | (v > H_ - 6))
wear = (lambda g: g / g.std())(gaussian_filter(rng.standard_normal((H_, W_)), (9, 2)))
dirt = (lambda g: g / g.std())(gaussian_filter(rng.standard_normal((H_, W_)), (60, 12)))
tone = np.clip(tone * (1 + 0.025 * wear + 0.035 * dirt - 0.07 * np.clip((v - H_ * 0.8) / (H_ * 0.2), 0, 1)), 0.05, 1)
tone = tone.reshape(H_ // 2, 2, W_ // 2, 2).mean((1, 3))
save("town_shutter_diff.jpg", tone[..., None] * np.array((232.0, 230.0, 224.0)))

# the roof shingles' picture had one corner bluer and darker than the rest, which showed on a roof as broad stripes; evened in place (a second run changes nothing)
path = os.path.join(OUT, "town_roof_slate_diff.jpg")
roof = np.asarray(Image.open(path).convert("RGB"), float)
mean = roof.reshape(-1, 3).mean(0)
broad = np.stack([gaussian_filter(roof[..., c], roof.shape[0] * 0.09, mode="wrap") for c in range(3)], -1) / mean
if np.ptp(broad) > 0.06:
    for _ in range(2):
        roof = roof / np.stack([gaussian_filter(roof[..., c], roof.shape[0] * 0.09, mode="wrap") for c in range(3)], -1) * mean
    save("town_roof_slate_diff.jpg", roof)

# cast iron: black paint gone gray with handling, a little rust in the pits (build 3769: lamp posts and stairs were one flat near-black)
cast = even(get("rust_coarse_01"), 40) @ (.3, .59, .11)
cast = 1 + (cast - 1) * 0.55
pits = np.clip((gaussian_filter(cast, 1.2, mode="wrap") * -1 + 1 + 0.10 * noise(26) - 0.10) / 0.12, 0, 1)[..., None] * 0.28
worn = np.clip(0.5 * noise(34) - 0.35, 0, 0.5)[..., None]
iron = np.array((57.0, 57.0, 58.0)) * (1 - worn) + np.array((88.0, 86.0, 82.0)) * worn
save("town_iron_diff.jpg", (iron * (1 - pits) + np.array((84.0, 58.0, 42.0)) * pits) * cast[..., None])
