"""Lightens the clear-sky blue of the Poly Haven HDRI toward the concept's soft summer blue, leaving clouds alone.

Source: Poly Haven "kloofendal_48d_partly_cloudy_puresky" 2k (CC0). The source is a deep high-altitude blue;
the concept frame has a pale, slightly cyan sky. Run: python3 prep_sky.py <source.hdr> <out.hdr>
"""
import sys
import bpy
import numpy as np

src, out = sys.argv[-2], sys.argv[-1]
im = bpy.data.images.load(src)
w, h = im.size
a = np.array(im.pixels[:], dtype=np.float32).reshape(h, w, 4)
rgb = a[..., :3]
b = np.maximum(rgb[..., 2], 1e-5)
# clear sky has r/b near 0.28, cloud near 0.8 and up
cloud = np.clip((rgb[..., 0] / b - 0.30) / (0.46 - 0.30), 0, 1)
cloud = cloud * cloud * (3 - 2 * cloud)
sky = np.stack([b * 0.42, b * 1.18, b * 2.7], -1)   # G kept low: Unity's tonemap shoulder turned a greener mix teal
upper = (np.arange(h) / h > 0.5)[:, None]            # only above the horizon
mix = np.where(upper, 1 - cloud, 0)[..., None]
mix = mix * (rgb.max(-1, keepdims=True) < 4.0)        # never touch the sun disc
# clouds: lift toward white so they read as bright cumulus rather than grey
white = rgb * np.array([1.74, 1.80, 1.86], np.float32)
keep = np.where(upper[..., None] & (rgb.max(-1, keepdims=True) < 4.0), white, rgb)
a[..., :3] = keep * (1 - mix) + sky * mix
im.pixels.foreach_set(a.ravel())
im.filepath_raw = out
im.file_format = 'HDR'
im.save()
print("RESULT sky", out)
