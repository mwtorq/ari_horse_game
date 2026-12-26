"""Bubbles and regulator breaths for the scuba set (B1524), synthesized; no recordings used.

Run:  python3 -I Tools/make_dive_sounds.py Assets/Sound/Resources/Sound/Dive

Each bubble is a short sine whose pitch is the bubble's own ringing note (Minnaert: about 3.26 / radius in meters, Hz)
and rises a little as it nears the surface, as real bubbles do. A breath out is some hundred of them, thick at the
start; a breath in is band-limited air noise through the regulator. Writes bubbles_01..03.wav and breathe_01..02.wav.
"""
import os
import sys
import wave

import numpy as np

SR = 22050
out = sys.argv[1]
os.makedirs(out, exist_ok=True)


def band(n, lo, hi, r):
    f = np.fft.rfftfreq(n, 1 / SR)
    s = np.fft.rfft(r.standard_normal(n))
    s *= np.exp(-np.clip(lo - f, 0, None) / (lo * 0.4)) * np.exp(-np.clip(f - hi, 0, None) / (hi * 0.4))
    x = np.fft.irfft(s, n)
    return x / np.abs(x).max()


def save(name, x, peak):
    x = x / np.abs(x).max() * peak
    k = int(0.01 * SR)
    x[:k] *= np.linspace(0, 1, k)
    x[-k:] *= np.linspace(1, 0, k)
    with wave.open(os.path.join(out, name + ".wav"), "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes((x * 32767).astype("<i2").tobytes())


for v in range(3):
    r = np.random.default_rng(1524 + v)
    n = int((1.9 + 0.2 * v) * SR)
    x = np.zeros(n)
    for _ in range(230):
        t0 = r.beta(1.3, 2.6) * 1.55
        radius = np.exp(r.normal(np.log(0.0068), 0.45))          # mostly 4 to 11 mm across the radius
        f0 = np.clip(3.26 / radius, 170, 2400)
        dur = min(0.16, 22 / f0)
        t = np.arange(int(dur * SR)) / SR
        ring = np.sin(2 * np.pi * (f0 * t + f0 * r.uniform(0.4, 1.6) * t * t)) * np.exp(-t * 5.5 / dur) * (1 - np.exp(-t * 900))
        a = int(t0 * SR)
        m = min(len(t), n - a)
        x[a:a + m] += ring[:m] * r.uniform(0.3, 1.0) * (radius / 0.0068) ** 0.5
    t = np.arange(n) / SR
    x = x / np.abs(x).max() + 0.10 * band(n, 180, 700, r) * np.exp(-t * 2.2)
    save("bubbles_%02d" % (v + 1), x, 0.7)
for v in range(2):
    r = np.random.default_rng(1600 + v)
    n = int((1.35 + 0.15 * v) * SR)
    t = np.arange(n) / n
    env = np.sin(np.pi * np.clip(t, 0, 1)) ** 0.7 * (1 - 0.35 * t)
    save("breathe_%02d" % (v + 1), (band(n, 500, 1500, r) + 0.25 * band(n, 1800, 3200, r)) * env, 0.4)
