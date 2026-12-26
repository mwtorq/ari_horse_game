"""The pearl mer-horse's skin (Dec 25, 2026, B1135): the sea skin's shading and scales, but near white with a faint
cool shade along the back. On the blue-green skin its white tint still came out green.

    python3 Tools/blender/mer_pearl.py <mer_skin.jpg> <out.jpg>
"""
import sys

import numpy as np
from PIL import Image

g = np.asarray(Image.open(sys.argv[1]).convert('L'), np.float32) / 255
g = np.clip(g / np.percentile(g, 98), 0, 1) ** 0.32
shade, light = np.array([0.86, 0.87, 0.93]), np.array([1.0, 0.985, 0.96])
col = shade + (light - shade) * g[..., None]
Image.fromarray(np.clip(col * g[..., None] * 245, 0, 255).astype(np.uint8)).save(sys.argv[2], quality=92)
