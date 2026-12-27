# Counts the devices registered in the Apple account. Prints no names and no device IDs.
import runpy, collections
import sys
src = open("setid.py").read().split("if not registered():")[0]
g = {}; exec(src, g)
s, d = g["call"]("GET", "/v1/devices?limit=200")
if s != 200: sys.exit(f"devices: {s} {d}")
print("devices registered:", dict(collections.Counter((x["attributes"]["deviceClass"], x["attributes"]["status"]) for x in d["data"])))
