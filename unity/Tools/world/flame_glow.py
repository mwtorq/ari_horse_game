"""Writes flame_card_glow.png, the campfire flame cards' glow (B2111): the painted flame's own color where the card is solid, black
where it is see-through, so the card's square never glows. Run it again after flame_card_diff.png changes.

    python3 -I unity/Tools/world/flame_glow.py
"""
import os
import numpy as np
from PIL import Image

T = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets/World/Art/Textures/Town') + '/'
a = np.asarray(Image.open(T + 'flame_card_diff.png').convert('RGBA'), np.float32)
k = np.clip(a[..., 3:] / 90.0, 0, 1)
Image.fromarray((a[..., :3] * k + 0.5).astype(np.uint8)).save(T + 'flame_card_glow.png', optimize=True)
