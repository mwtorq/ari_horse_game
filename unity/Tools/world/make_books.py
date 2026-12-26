"""Book spines for the city's bookcases (B1655): Assets/World/Art/Textures/Town/town_books_diff.jpg.

The shelves held plain colored blocks. This draws rows of real-looking bindings, all original: leather with raised
bands and gilt, cloth with paper labels, matched sets and paperbacks, each rounded and shaded, a little worn.

Atlas 2048 x 1024: 8 x 4 cells of 256 px, each 0.2 m of shelf holding whole books (the art stops at cell edges, so a
box can show any run of neighboring cells). The last cell is page edges, for the tops of the books.

Run: python3 -I unity/Tools/world/make_books.py   (needs numpy, scipy and pillow; deterministic)
"""
import os
import numpy as np
from scipy import ndimage as nd
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "..", "Assets", "World", "Art", "Textures", "Town", "town_books_diff.jpg"))
T, COLS, ROWS = 256, 8, 4
LEATHER = ((96, 44, 30), (74, 30, 26), (58, 38, 26), (112, 70, 40), (34, 48, 40), (30, 38, 58), (46, 28, 34), (128, 88, 54))
CLOTH = ((132, 40, 36), (44, 72, 104), (56, 92, 66), (164, 128, 62), (92, 88, 84), (190, 176, 144), (110, 58, 84), (38, 86, 92), (176, 96, 48))
GILT, PAPER = np.float32((206, 168, 92)), np.float32((224, 212, 184))


def marks(rng, w, h):
    """A line or two of unreadable gilt lettering, w x h."""
    m = nd.gaussian_filter(rng.random((h, w)), (0.4, 0.9)) > 0.52
    m[:, :1] = m[:, -1:] = False
    return m


def spine(rng, w, h, kind, col):
    """One binding, w x h pixels, seen from the back."""
    img = np.ones((h, w, 3), np.float32) * np.float32(col)
    grain = nd.gaussian_filter(rng.random((h, w)), 0.8 if kind == "cloth" else 1.6)
    img *= (1 + (0.5 if kind == "leather" else 0.28) * (grain - 0.5) * 2)[..., None]
    y = np.arange(h)
    if kind == "leather":
        n = 4 if h > 190 else 3
        for k in range(1, n + 1):                                              # raised bands with a gilt line either side
            c = int(h * k / (n + 1))
            img[c - 3:c] *= 1.45
            img[c:c + 3] *= 0.62
            img[c - 6:c - 5] = img[c + 5:c + 6] = GILT * 0.8
        a, b = int(h / (n + 1)) + 9, int(2 * h / (n + 1)) - 9                      # a title panel under the first band
        if w >= 15:
            img[a:b, 2:w - 2] = np.float32((90, 26, 24) if col[0] < 80 else (30, 24, 20)) * (0.9 + 0.2 * grain[a:b, 2:w - 2, None])
            for q in range(3):
                t = a + 5 + q * 10
                if t + 5 < b:
                    m = marks(rng, w - 8, 5)
                    img[t:t + 5, 4:w - 4][m] = GILT
    else:
        for c in (int(h * 0.07), int(h * 0.1), int(h * 0.93)):
            img[c:c + 2] = (GILT if kind == "cloth" else PAPER) * 0.85
        a = int(h * rng.uniform(0.16, 0.24))
        L = int(h * rng.uniform(0.34, 0.5))
        if rng.random() < 0.4 and w >= 14:                                       # a pasted paper label
            img[a - 4:a + L + 4, 2:w - 2] = PAPER * 0.92
            ink = np.float32((50, 40, 34))
        else:
            ink = GILT if kind == "cloth" else PAPER
        tw = max(4, min(9, w - 9))                                              # the title runs down the spine
        x0 = (w - tw) // 2
        m = marks(rng, L, tw).T
        img[a:a + L, x0:x0 + tw][m] = ink
        t = int(h * 0.86)
        img[t:t + 5, w // 2 - 3:w // 2 + 3] = ink * 0.9
    u = (np.arange(w) + 0.5) / w * 2 - 1
    img = np.minimum(img * 1.4, 235)                                              # rooms are dim: keep the bindings readable
    img *= (1.06 - 0.62 * np.abs(u) ** 3.2 - 0.10 * u)[None, :, None]             # the round of the back
    img *= (1 - 0.35 * np.exp(-y / 3.0) - 0.45 * np.exp(-(h - 1 - y) / 5.0))[:, None, None]
    return img


def cell(seed):
    """0.2 m of shelf: whole books side by side, dark above the shorter ones."""
    rng = np.random.default_rng(seed)
    out = np.ones((T, T, 3), np.float32) * np.float32((20, 14, 10))
    same = seed % 4 == 0                                                       # every fourth cell is a matched set
    n = int(rng.integers(5, 8)) if same else int(rng.integers(5, 10))
    ws = np.ones(n) if same else rng.uniform(0.6, 1.5, n)
    edge = np.round(np.concatenate([[0], np.cumsum(ws) / ws.sum()]) * T).astype(int)
    kind0, col0, h0 = "leather", LEATHER[seed // 4 % len(LEATHER)], int(T * rng.uniform(0.9, 0.99))
    for k in range(n):
        w = edge[k + 1] - edge[k]
        if same:
            kind, col, h = kind0, col0, h0
        else:
            kind = ("leather", "cloth", "cloth", "paper")[rng.integers(0, 4)]
            pal = LEATHER if kind == "leather" else CLOTH
            col, h = pal[rng.integers(0, len(pal))], int(T * rng.uniform(0.74, 0.99))
            if kind != "leather":                                                # cloth fades on the shelf
                col = np.float32(col) * 0.62 + np.mean(col) * 0.2
        out[T - h:, edge[k]:edge[k + 1]] = spine(rng, w, h, kind, col)
    return out


def pages():
    rng = np.random.default_rng(5)
    return PAPER * (0.72 + 0.4 * nd.gaussian_filter1d(rng.random((T, T)), 6, axis=0))[..., None]


def main():
    a = np.zeros((ROWS * T, COLS * T, 3), np.float32)
    for i in range(ROWS * COLS):
        r, c = divmod(i, COLS)
        a[r * T:(r + 1) * T, c * T:(c + 1) * T] = cell(100 + i) if i < ROWS * COLS - 1 else pages()
    Image.fromarray(np.clip(a, 0, 255).astype(np.uint8)).save(OUT, quality=90)
    print("wrote", OUT)


if __name__ == "__main__":
    main()
