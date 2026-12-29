"""Cuts the tack, gate, door, bucket, pump, pouring and drinking sounds (B140, B141) from free recordings.

Sources, all CC0 (public domain):
  Kenney "RPG Audio" (Kenney Vleugels, kenney.nl; copy on opengameart.org/content/50-rpg-sound-effects): creaks, doors, a metal
      latch, leather and belt handling, metal pots.
  Freesound 275370 (rsn267, "pouring water into the bucket"), 508178 (Breviceps, "Water Pouring Out of Bucket"),
      56270 (Q.K., "Water_Drink": someone drinking a glass of water).
The pump stroke is put together from a creak (the handle) and a gush of the poured water. The horse's drinking is the glass of
water slowed to four fifths, so the swallows are deeper and slower, and made to loop.
Usage: python3 make_action_sounds.py <folder with OGG/ from the Kenney pack and the three Freesound files> <Assets/Sound/Resources/Sound>
One-shots are mono 16-bit wav at 44.1 kHz; the drinking loop is Vorbis.
"""
import os, sys
import numpy as np
import soundfile as sf
from scipy.signal import resample_poly, butter, sosfiltfilt

SRC, OUT = sys.argv[1], sys.argv[2]
SR = 44100


def load(name):
    d, sr = sf.read(os.path.join(SRC, name))
    if d.ndim > 1:
        d = d.mean(1)
    if sr != SR:
        d = resample_poly(d, SR, sr)
    return d.astype(np.float64)


def speed(d, k):                                   # k < 1: slower and deeper
    return resample_poly(d, 1000, int(round(1000 * k)))


def trim(d, floor=0.02, pad=0.01):
    a = np.abs(d)
    on = np.nonzero(a > floor * a.max())[0]
    i0, i1 = max(0, on[0] - int(pad * SR)), min(len(d), on[-1] + int(pad * 4 * SR))
    return d[i0:i1]


def fade(d, a=0.004, b=0.03):
    d = d.copy()
    na, nb = min(len(d) // 2, int(a * SR)), min(len(d) // 2, int(b * SR))
    d[:na] *= np.linspace(0, 1, na)
    d[-nb:] *= np.linspace(1, 0, nb)
    return d


def level(d, peak):
    return d * (peak / max(1e-9, np.abs(d).max()))


def band(d, lo=None, hi=None):
    if lo:
        d = sosfiltfilt(butter(2, lo, 'hp', fs=SR, output='sos'), d)
    if hi:
        d = sosfiltfilt(butter(2, hi, 'lp', fs=SR, output='sos'), d)
    return d


def steady(d, seconds):
    """The stretch of this length with the most even, loudest sound."""
    n, hop = int(seconds * SR), SR // 10
    e = np.array([np.sqrt(np.mean(d[i:i + hop] ** 2)) for i in range(0, len(d) - hop, hop)])
    w = n // hop
    best, at = -1, 0
    for i in range(0, len(e) - w):
        s = e[i:i + w]
        score = s.mean() - 2 * s.std()
        if score > best:
            best, at = score, i
    return d[at * hop:at * hop + n]


def save(key, d, peak=0.7):
    path = os.path.join(OUT, key)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    d = level(d, peak)
    if path.endswith('.ogg'):
        sf.write(path, d, SR, format='OGG', subtype='VORBIS')
    else:
        sf.write(path, d, SR, subtype='PCM_16')
    print('SOUND', key, round(len(d) / SR, 2), 's')


K = lambda n: fade(trim(load('OGG/' + n + '.ogg')))
for i, n in enumerate(('creak1', 'creak2', 'creak3')):
    save(f'Action/Gate/open_{i + 1:02d}.wav', K(n))
for i, n in enumerate(('doorClose_1', 'doorClose_3')):
    save(f'Action/Gate/close_{i + 1:02d}.wav', band(speed(K(n), 0.85), hi=7000))          # a heavier leaf than a house door
for i, n in enumerate(('metalLatch', 'metalClick')):
    save(f'Action/Gate/latch_{i + 1:02d}.wav', K(n), 0.6)
for i, n in enumerate(('doorOpen_1', 'doorOpen_2')):
    save(f'Action/Door/open_{i + 1:02d}.wav', K(n), 0.6)
for i, n in enumerate(('doorClose_2', 'doorClose_4')):
    save(f'Action/Door/close_{i + 1:02d}.wav', K(n), 0.6)
for i, n in enumerate(('metalPot1', 'metalPot2', 'metalPot3')):
    save(f'Action/Bucket/set_{i + 1:02d}.wav', band(speed(K(n), 0.8), hi=9000), 0.55)      # a pail is bigger than a pot
for i, n in enumerate(('handleSmallLeather', 'handleSmallLeather2', 'beltHandle1', 'beltHandle2')):
    save(f'Tack/Saddle/creak_{i + 1:02d}.wav', band(speed(K(n), 0.8), hi=8000), 0.5)       # a saddle: thicker leather
save('Tack/Saddle/mount_01.wav', band(speed(np.concatenate([K('handleSmallLeather2'), K('handleSmallLeather')]), 0.7), hi=7000), 0.6)
save('Tack/Saddle/dismount_01.wav', band(speed(np.concatenate([K('handleSmallLeather'), K('dropLeather')]), 0.75), hi=7000), 0.55)
for i, n in enumerate(('clothBelt', 'clothBelt2')):
    save(f'Tack/Bit/jingle_{i + 1:02d}.wav', band(K(n), lo=900), 0.4)                       # the buckle, not the cloth

into = load('275370_2251150.ogg')
outof = load('508178_9159316.ogg')
save('Action/Water/pour_01.wav', fade(steady(into, 2.6), 0.15, 0.5), 0.6)
save('Action/Water/pour_02.wav', fade(steady(outof, 2.4), 0.1, 0.5), 0.6)
gush = band(steady(outof, 1.2), lo=250)
for i, (creak, k, at) in enumerate((('creak2', 1.5, 0.0), ('creak3', 1.6, 0.3), ('creak1', 1.45, 0.6))):
    handle = level(band(speed(K(creak), k), lo=500), 0.5)[:int(0.45 * SR)]
    water = level(fade(gush[int(at * SR):int((at + 0.55) * SR)], 0.08, 0.3), 0.6)
    d = np.zeros(int(0.25 * SR) + len(water))
    d[:len(handle)] += fade(handle, 0.004, 0.08)
    d[int(0.25 * SR):] += water
    save(f'Action/Pump/stroke_{i + 1:02d}.wav', d, 0.65)

drink = speed(trim(load('56270_91374.ogg'), 0.05), 0.8)
x = int(0.25 * SR)                                   # the end fades into the start, so the loop has no click
loop = drink[x:].copy()
loop[-x:] = loop[-x:] * np.linspace(1, 0, x) + drink[:x] * np.linspace(0, 1, x)
save('Horse/Eat/drink_01.ogg', band(loop, hi=9000), 0.6)
