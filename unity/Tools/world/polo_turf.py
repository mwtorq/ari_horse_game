"""The polo field's turf (B1984): one even green. It is mown up and down in broad bands, as a field roller leaves it. The share of dry
grass is set from the band and a fixed pattern, never added to, so it can run any number of times: python3 -I polo_turf.py <Assets/World/Data>"""
import os, sys, zlib
import numpy as np

at = os.path.join(sys.argv[1], "splat.bin")
splat = np.frombuffer(zlib.decompress(open(at, "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
D, GRASS, FIELD = 9000.0 / 3840, 0, 3
j0, j1, i0, i1 = [int(round((v + 4500) / D)) for v in (-2548.5, -2451.5, -319.0, -81.0)]
part = splat[i0:i1, j0:j1]
turf = part[..., GRASS].astype(int) + part[..., FIELD]
band = (np.arange(j1 - j0) // 4) % 2
speck = np.random.default_rng(1118).uniform(-0.05, 0.05, turf.shape)
dry = np.round(turf * np.clip(np.where(band, 0.42, 0.10)[None, :] + speck, 0, 1)).astype(int)
new = part.copy()
new[..., FIELD], new[..., GRASS] = dry, turf - dry
n = int((new != part).any(-1).sum())
part[:] = new
if n:
    open(at, "wb").write(zlib.compress(splat.tobytes(), 9))
print("polo turf: %d cells changed" % n)
