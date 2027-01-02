"""Draws the foot of every grass and wildflower tuft together, so a tuft grows from one clump and opens out toward its tips.

The tuft pictures were cut from a wide strip of grass: as broad at the foot as at the tips, with a ruler-straight lower
edge. Where tufts stood apart, at the edge of a path, on a beach or under trees, each one read as a flat green star or
a cut-out block (B1984, build 3765). This narrows each tile toward its foot and leaves the tips where they are.

Safe to run twice: a finished picture carries the text mark fan=1. Run it again after anything that repaints an atlas.
Run from unity/: python3 -I Tools/style/fan_tufts.py
"""
import os
import numpy as np
from PIL import Image, PngImagePlugin

HERE = os.path.dirname(os.path.abspath(__file__))
A = os.path.join(HERE, "..", "..", "Assets")
FILES = ["Ranch/Art/Textures/ground_tuft_atlas.png", "Style/Resources/Style/Tex/ground_tuft_atlas.png",
         "Style/Resources/Style/Tex/ground_tuft_winter_atlas.png"] + \
        [f"Rider/Resources/Seasons/ground_tuft_{s}_atlas.png" for s in ("fall", "frost", "winter")]
FOOT = 0.40          # width of a tuft's foot as a share of its tips'
OPEN = 0.72          # share of the height at which it has opened out fully


def fan(im):
    a = np.asarray(im.convert("RGBA")).astype(np.float32)
    H, W = a.shape[:2]
    th, tw = H // 2, W // 4
    rgb, al = a[..., :3], a[..., 3:]
    pre = np.concatenate([rgb * al / 255.0, al], -1)            # so clear pixels lend no color
    out = np.zeros_like(pre)
    rgb_out = rgb.copy()
    x = np.arange(tw) + 0.5
    for j in range(2):
        for i in range(4):
            t = pre[j * th:(j + 1) * th, i * tw:(i + 1) * tw]
            flat = rgb[j * th:(j + 1) * th, i * tw:(i + 1) * tw]
            # each tile's foot sits a little off its middle, and is a little wider or narrower than the next one's
            mid = tw * (0.5 + 0.05 * ((i * 3 + j * 5) % 5 - 2) / 2)
            foot = FOOT + 0.05 * ((i * 2 + j * 3) % 3 - 1)
            for y in range(th):
                up = min(1.0, (th - 1 - y) / (th * OPEN))
                s = foot + (1 - foot) * np.sin(up * np.pi / 2)
                wide = 1.0 / s
                n = max(1, int(np.ceil(wide * 2)))               # several reads per pixel where it is drawn together
                row, seen = np.zeros((tw, 4), np.float32), 0
                for k in range(n):
                    sx = mid + (x + (k + 0.5) / n - 0.5 - mid) * wide - 0.5
                    x0 = np.floor(sx).astype(int)
                    f = (sx - x0)[:, None]
                    def at(ix):
                        ok = (ix >= 0) & (ix < tw)
                        return t[y, np.clip(ix, 0, tw - 1)] * ok[:, None]
                    row += at(x0) * (1 - f) + at(x0 + 1) * f
                out[j * th + y, i * tw:(i + 1) * tw] = row / n
                # the color behind clear pixels is the row's own mean, so small copies of the picture keep no dark rim
                w = t[y, :, 3:].sum()
                if w > 0: rgb_out[j * th + y, i * tw:(i + 1) * tw] = t[y, :, :3].sum(0) * 255.0 / w
    al2 = out[..., 3:]
    col = np.where(al2 > 1, out[..., :3] * 255.0 / np.maximum(al2, 1e-3), rgb_out)
    return Image.fromarray(np.concatenate([col, al2], -1).clip(0, 255).round().astype(np.uint8), "RGBA")


def drawn_together(im):
    """True for a picture with the mark, and for a season copy made from a finished one (the copy loses the mark)."""
    if im.info.get("fan") == "1": return True
    a = np.asarray(im.convert("RGBA"))[..., 3] > 127
    H, W = a.shape
    wide = []
    for j in range(2):
        for i in range(4):
            on = np.flatnonzero(a[(j + 1) * H // 2 - 6:(j + 1) * H // 2, i * W // 4:(i + 1) * W // 4].any(0))
            wide.append((on[-1] - on[0]) / (W / 4) if len(on) else 0)
    return max(wide) < 0.6


def main():
    for f in FILES:
        p = os.path.normpath(os.path.join(A, f))
        if not os.path.exists(p):
            print("missing", f); continue
        im = Image.open(p)
        if drawn_together(im):
            print("already drawn together:", f); continue
        out = fan(im)
        mark = PngImagePlugin.PngInfo()
        for k, v in im.info.items():
            if isinstance(v, str): mark.add_text(k, v)
        mark.add_text("fan", "1")
        out.save(p, optimize=True, pnginfo=mark)
        print("drawn together:", f)


if __name__ == "__main__":
    main()
