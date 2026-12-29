"""The pictures and words of the Observation Tower's exhibit (B1717): python3 Tools/world/make_exhibit.py [id ...]
Writes World/Art/Exhibit/<id>.jpg for every panel and screen that build_exhibit.py hangs.
The photos in exhibit_src/ are the project's own concept art, renders and Unity pictures.
Counts are as of Dec 26, 2026.
"""
import glob, math, os, sys, wave, zlib
import numpy as np
from PIL import Image, ImageDraw, ImageFont, ImageOps

HERE = os.path.dirname(os.path.abspath(__file__))
UNITY = os.path.join(HERE, "..", "..")
SRC = os.path.join(HERE, "exhibit_src")
OUT = os.path.join(UNITY, "Assets/World/Art/Exhibit")
FONT = os.path.join(UNITY, "Assets/Fonts/Resources/GameFont/Signika-%s.ttf")
PAPER, INK, GREEN, GOLD, SOFT = (246, 241, 229), (44, 40, 34), (28, 58, 47), (176, 128, 44), (226, 217, 198)
BLUE, RED = (52, 92, 132), (160, 62, 44)
WALL, TIME, STAND = (1216, 800), (976, 800), (768, 512)


def font(size, bold=False):
    return ImageFont.truetype(FONT % ("Bold" if bold else "Regular"), size)


def wrap(d, words, f, w):
    lines, line = [], ""
    for word in words.split():
        t = (line + " " + word).strip()
        if d.textlength(t, font=f) > w and line:
            lines.append(line)
            line = word
        else:
            line = t
    return lines + [line]


class Page:
    def __init__(self, size, title, kicker=""):
        self.im = Image.new("RGB", size, PAPER)
        self.d = ImageDraw.Draw(self.im)
        self.w, self.h = size
        big = size[0] > 800
        self.m = 48 if big else 30
        self.head = 118 if big else 78
        self.d.rectangle((0, 0, self.w, self.head), fill=GREEN)
        self.d.rectangle((0, self.head, self.w, self.head + 6), fill=GOLD)
        s = 60 if big else 42
        while self.d.textlength(title, font=font(s, True)) > self.w - 2 * self.m - (self.d.textlength(kicker, font=font(34)) + 30 if kicker else 0):
            s -= 1
        self.d.text((self.m, self.head / 2), title, font=font(s, True), fill=PAPER, anchor="lm")
        if kicker:
            self.d.text((self.w - self.m, self.head / 2), kicker, font=font(34), fill=(231, 205, 150), anchor="rm")
        self.top = self.head + (40 if big else 24)

    def picture(self, src, box, caption="", center=(0.5, 0.5)):
        x0, y0, x1, y1 = [int(v) for v in box]
        if caption:
            y1 -= 40
            f = font(27)
            assert self.d.textlength(caption, font=f) < x1 - x0 + 10, caption
            self.d.text(((x0 + x1) / 2, y1 + 22), caption, font=f, fill=(100, 88, 70), anchor="mm")
        im = photo(src) if isinstance(src, str) else src
        self.d.rectangle((x0 - 3, y0 - 3, x1 + 2, y1 + 2), fill=GOLD)
        self.im.paste(ImageOps.fit(im, (x1 - x0, y1 - y0), Image.LANCZOS, centering=center), (x0, y0))

    def words(self, points, box, size=33, bullet=True):
        """The points one under another, spread over the box; stops the script when they don't fit."""
        x0, y0, x1, y1 = box
        f, ind = font(size), 30 if bullet else 0
        sets = [wrap(self.d, p, f, x1 - x0 - ind) for p in points]
        lh = size * 1.22
        used = sum(len(s) for s in sets) * lh
        gap = min(size * 0.75, (y1 - y0 - used) / max(1, len(sets) - 1))
        assert gap >= size * 0.28, ("too many words", points[0], y1 - y0, used)
        y = y0
        for s in sets:
            if bullet:
                self.d.ellipse((x0 + 2, y + lh / 2 - 6, x0 + 14, y + lh / 2 + 6), fill=GOLD)
            for line in s:
                self.d.text((x0 + ind, y + lh / 2), line, font=f, fill=INK, anchor="lm")
                y += lh
            y += gap
        return y

    def save(self, name):
        self.im.save(os.path.join(OUT, name + ".jpg"), quality=88)


def photo(n):
    im = Image.open(os.path.join(SRC, n + ".jpg")).convert("RGB")
    return im.rotate(90, expand=True).crop((8, 26, 930, 732)) if n == "sketch" else im


def side(name, title, points, pics, share=0.5, size=33, row=False):
    """Pictures down the left side (or in a row there), words on the right."""
    p = Page(WALL, title)
    x = p.m + (p.w - 2 * p.m) * share
    h = (p.h - p.top - 36 + 18) / len(pics)
    for i, (src, cap, *c) in enumerate(pics):
        if row:
            w = (x - p.m + 14) / len(pics)
            p.picture(src, (p.m + i * w, p.top, p.m + (i + 1) * w - 14, p.h - 36), cap, *(c or [(0.5, 0.5)]))
        else:
            p.picture(src, (p.m, p.top + i * h, x, p.top + (i + 1) * h - 18), cap, *(c or [(0.5, 0.5)]))
    p.words(points, (x + 40, p.top - 4, p.w - p.m, p.h - 40), size)
    p.save(name)


def across(name, title, points, pics, high=0.52, size=33, cols=1):
    """Pictures in a row, words under them."""
    p = Page(WALL, title)
    w = (p.w - 2 * p.m + 24) / len(pics)
    y = p.top + (p.h - p.top) * high
    for i, (src, cap, *c) in enumerate(pics):
        p.picture(src, (p.m + i * w, p.top, p.m + (i + 1) * w - 24, y), cap, *(c or [(0.5, 0.5)]))
    cw, n = (p.w - 2 * p.m + 40) / cols, math.ceil(len(points) / cols)
    for c in range(cols):
        p.words(points[c * n:(c + 1) * n], (p.m + c * cw, y + 22, p.m + (c + 1) * cw - 40, p.h - 30), size)
    p.save(name)


# ---------------------------------------------------------------- drawings

def land():
    """The world's heights as a shaded map."""
    raw = np.frombuffer(zlib.decompress(open(os.path.join(UNITY, "Assets/World/Data/height.bin"), "rb").read()), "<u2")
    n = int(round(len(raw) ** 0.5))
    h = ((np.cumsum(raw.reshape(n, n).astype(np.int64), axis=1) % 65536) / 65535 * 700 - 60)[::-1]
    k = max(1, n // 900)
    h = h[::k, ::k]
    gy, gx = np.gradient(h, 9000 / h.shape[0])
    light = np.clip(0.95 + 1.5 * (gx * 0.7 + gy * 0.7), 0.3, 1.35)
    stops = [(-60, (38, 74, 104)), (-1, (92, 146, 170)), (0, (214, 208, 160)), (30, (150, 176, 112)), (60, (128, 160, 96)), (110, (190, 174, 118)), (200, (170, 138, 108)), (330, (246, 244, 240))]
    c = np.stack([np.interp(h, [s[0] for s in stops], [s[1][i] for s in stops]) for i in range(3)], -1)
    return Image.fromarray(np.clip(c * light[..., None], 0, 255).astype(np.uint8))


def beats():
    """Which hoof lands when, in each gait."""
    im = Image.new("RGB", (560, 560), (252, 249, 241))
    d = ImageDraw.Draw(im)
    gaits = [("Walk", "4 beats", [0, .25, .5, .75], .6), ("Trot", "2 beats", [0, .5, .5, 0], .42),
             ("Canter", "3 beats", [0, .3, .3, .6], .36), ("Gallop", "4 beats", [0, .12, .42, .54], .24)]
    feet = ["back left", "front left", "back right", "front right"]
    order = {"Walk": [0, 1, 2, 3], "Trot": [0, 1, 2, 3], "Canter": [0, 1, 2, 3], "Gallop": [0, 2, 1, 3]}
    colors = [GREEN, GOLD, BLUE, RED]
    for g, (n, b, start, share) in enumerate(gaits):
        y = 16 + g * 122
        d.text((14, y + 40), n, font=font(32, True), fill=INK, anchor="lm")
        d.text((14, y + 74), b, font=font(26), fill=(100, 88, 70), anchor="lm")
        d.rectangle((140, y, 546, y + 106), fill=SOFT)
        for i in range(4):
            s = start[order[n].index(i)]
            for turn in (-1, 0, 1):
                a, e = s + turn, s + turn + share
                a, e = max(0, a), min(1, e)
                if e > a:
                    d.rounded_rectangle((144 + a * 398, y + 5 + i * 25, 144 + e * 398, y + 25 + i * 25), 6, fill=colors[i])
    x = 14
    for i, n in enumerate(feet):
        d.rectangle((x, 520, x + 18, 538), fill=colors[i])
        d.text((x + 24, 529), n, font=font(24), fill=INK, anchor="lm")
        x += 40 + d.textlength(n, font=font(24))
    return im


def waves():
    """Two real sound files of the game, drawn."""
    im = Image.new("RGB", (560, 560), (252, 249, 241))
    d = ImageDraw.Draw(im)
    for i, (n, f) in enumerate((("Gallop on grass", "Hoof/Grass/gallop_01"), ("Gallop on stone", "Hoof/Stone/gallop_01"), ("A whinny", "Horse/Voice/whinny_01"))):
        p = os.path.join(UNITY, "Assets/Sound/Resources/Sound", f + ".wav")
        w = wave.open(p)
        a = np.frombuffer(w.readframes(w.getnframes()), "<i2").reshape(-1, w.getnchannels())[:, 0].astype(float)
        y = 100 + i * 185
        d.text((16, y - 78), n, font=font(28, True), fill=INK, anchor="lm")
        k = np.array_split(np.abs(a), 176)
        top = max(1, np.abs(a).max())
        for j, part in enumerate(k):
            v = max(2, part.max() / top * 58)
            d.line((16 + j * 3, y - v, 16 + j * 3, y + v), fill=(GREEN, BLUE, RED)[i], width=2)
    return im


def steps(names, size=(560, 560)):
    """Boxes with arrows down the page."""
    im = Image.new("RGB", size, (252, 249, 241))
    d = ImageDraw.Draw(im)
    h = (size[1] - 20) / len(names)
    for i, (a, b) in enumerate(names):
        y = 14 + i * h
        d.rounded_rectangle((24, y, size[0] - 24, y + h - 30), 12, fill=GREEN if i % 2 == 0 else BLUE)
        d.text((size[0] / 2, y + (h - 30) / 2 - 17), a, font=font(31, True), fill=PAPER, anchor="mm")
        d.text((size[0] / 2, y + (h - 30) / 2 + 18), b, font=font(26), fill=(224, 222, 206), anchor="mm")
        if i < len(names) - 1:
            d.polygon([(size[0] / 2 - 14, y + h - 27), (size[0] / 2 + 14, y + h - 27), (size[0] / 2, y + h - 5)], fill=GOLD)
    return im


# ---------------------------------------------------------------- panels

def walls():
    side("idea", "It started with her ideas", [
        "A Horse Chapter was created by a 10-year-old and her dad, from the inspiration and ideas she came up with.",
        "On November 10 the whole plan was four words: “ride, care, show, race.”",
        "The story came next: a phone rings in a city apartment, and the farm you knew fifteen years ago needs you.",
        "The plan grew to 42 points, and new ideas still go in every week."],
        [("concept_couch", "Concept art: the phone call")], 0.54)
    side("engine", "The engine: Unity", [
        "A game engine draws the picture, moves the bodies and plays the sounds, up to 60 times a second.",
        "The game first ran in a web browser, then as a native iPhone app. It moved to Unity on November 30.",
        "One Unity project makes every version, so iPhone, iPad, Android and Windows play the same game.",
        "The game’s own rules are about 98,000 lines of code in the language C#."],
        [("first_unity", "The first picture from Unity"), ("yard_drawn", "The same ranch today")], 0.44)
    side("models", "Models made by script", [
        "Buildings are not drawn by hand. A script tells the free program Blender where each wall, window and roof goes.",
        "Change one number and the whole building is made again, with doors you can walk through.",
        "First come bare shapes, then smooth “clay,” then brick, wood and glass.",
        "There are 690 model files, and 55 landmarks in the city alone."],
        [("tower_shapes", "Shapes"), ("tower_clay", "Clay"), ("tower_finished", "Finished")], 0.5, row=True)
    side("horses", "33 breeds, one skeleton", [
        "Two free horse models are the start. Every breed is one of them, reshaped: longer legs, a deeper chest, a finer head.",
        "They share one skeleton, so all of them can walk, jump, eat and lie down.",
        "Nine classic coat colors are painted on top, with dapples, spots and patches.",
        "The smallest is the Falabella, and the tallest is the Shire."],
        [("breeds", "The breeds, and three mer-horses")], 0.48)
    side("gaits", "How the horses move", [
        "Each gait has its own beat. The colored bars show how long each hoof stays on the ground.",
        "The horse’s moves came with the models. More gaits were made by timing each leg again.",
        "The game plants every hoof that carries weight, so feet don’t slide, even on a hill.",
        "Turning, stopping and jumping blend from the feet the horse stands on."],
        [(beats(), "One stride, from left to right")], 0.5)
    side("people", "Riders and townsfolk", [
        "Players and shopkeepers come from MakeHuman, a free tool that shapes bodies and faces.",
        "The people on the city’s sidewalks come from Microsoft’s free Rocketbox set.",
        "Your jog, run and swim are real people’s moves, recorded at Carnegie Mellon University.",
        "In the saddle, the rider follows the horse’s back, and the hands follow the reins."],
        [("people", "Riders above, shopkeepers below")], 0.41)
    across("map", "From pencil to world map", [
        "The world began as this pencil sketch from November 27.",
        "Its corners never moved: desert southwest, tundra southeast, city northeast, sea city northwest.",
        "A script reads the plan and lays out the hills, roads, rivers and towns.",
        "There are 194 places on the map now, and you can travel to every one."],
        [("sketch", "The sketch", (0, 0.5)), (Image.open(os.path.join(UNITY, "Assets/World/Art/Textures/world_map.jpg")).convert("RGB"), "The world today")], 0.59, 30, 2)
    side("ground", "Shaping the land", [
        "The world is about 5.6 miles on each side, cut into 225 square tiles.",
        "Only the tiles near you are drawn in full. The rest wait, so a phone can keep up.",
        "All the heights are stored in one big picture. This is what it looks like in color.",
        "Scripts plant about 315,000 trees and set down 10,000 fences, signs and lamps."],
        [(land(), "The heights, lit from one side")], 0.46)
    across("look", "The drawn look", [
        "The same yard, twice: plain at left, and with its own colors and light at right.",
        "Leaves, grass, rock and brick were painted again with softer, cleaner textures.",
        "The seasons change the leaves and the grass, and winter brings snow.",
        "Every new picture was compared with the one before it."],
        [("yard_plain", "Plain"), ("yard_drawn", "Drawn")], 0.52, 32, 2)
    across("city", "Building the city", [
        "The city has 55 landmarks, from Union Station to this tower.",
        "You can walk into every landmark, and sit on its chairs and benches.",
        "Buses, cars, walkers and riders keep to their lanes.",
        "Far streets turn into a simple picture, so the view from here stays smooth."],
        [("city", "The city from the air"), ("deck", "The deck above you")], 0.56, 32, 2)
    side("sound", "Every sound is real", [
        "The game’s 200 sound files were cut from free recordings that people shared on Freesound.",
        "Hooves sound different on grass, dirt, gravel, wood and stone, and at each gait.",
        "Birds sing by day and owls call by night, and each part of the world has its own sounds.",
        "The shapes at left are three real files from the game."],
        [(waves(), "Louder is taller")], 0.5)
    side("tests", "Tested by robots, then people", [
        "Every change is built and checked by computers before it reaches a phone.",
        "They try to walk into every building and travel to every place on the map.",
        "They measure each person, horse and chair, so nothing floats, sinks or sticks in a wall.",
        "Then a person plays it on a phone and a tablet, and finds what the robots missed.",
        "Every bug and wish gets a number. The list has passed 1,200."],
        [("quarry", "Checked: the way down the Old Quarry"), ("mine", "Checked: the gem mine’s tunnels")], 0.44, size=32)
    side("devices", "From an idea to your phone", [
        "A finished change joins the others, and a new game is made from all of them.",
        "Each build takes about 45 minutes on rented computers, day or night.",
        "The version for iPhone and iPad has to be made on a Mac, so one is borrowed for a few minutes.",
        "More than 3,500 builds have been started since the game moved to one build line."],
        [(steps([("An idea", "someone asks for it"), ("Code and models", "written on a branch"), ("Checks", "built and tested"), ("Three versions", "Apple, Android, Windows"), ("Your device", "ready to play")]), "")], 0.48)
    side("thanks", "Thank you", [
        "Horses: henrysteve973 and Animal Animator (CC BY 4.0).",
        "People: the MakeHuman community and Microsoft Rocketbox.",
        "Motion: the Carnegie Mellon University motion capture database.",
        "Cars: Comrade1280 (CC BY 4.0). Surfaces: Poly Haven.",
        "Sounds: the people of Freesound. Lettering: the Signika typeface.",
        "A 10-year-old and her dad dream up the game and play every version. Claude, an AI made by Anthropic, writes the code and builds the models."],
        [("concept_horses", "Concept art: coats and tack")], 0.46, size=32)


def timeline():
    for i, (when, title, src, points) in enumerate((
        ("Nov 10", "The idea", "concept_couch", ["A 10-year-old and her dad start a horse game from her ideas.", "The first plan is four words: ride, care, show, race."]),
        ("Nov 11–13", "Concept art", "concept_farm", ["Pictures set the goal before any code.", "The white farmhouse and the red barn are still the heart of the game."]),
        ("Nov 26–28", "First playable game", "browser", ["A 3D version runs in a web browser.", "The first iPhone app follows two days later."]),
        ("Nov 27", "The world map", "sketch", ["A pencil sketch puts a town in the middle and a wild land in each corner."]),
        ("Nov 30", "Hello, Unity", "first_unity", ["The ranch is built again in a new engine.", "The light, the grass and the barn come closer to the concept art."]),
        ("Dec 19", "Walk, ride and care", "riding", ["You can walk the ranch, saddle up, and feed and groom your horse.", "351 changes are saved in one day."]),
        ("Dec 22–23", "A whole world", "lake", ["The world grows to 5.6 miles a side, with a city and an Android version."]),
        ("Dec 24–26", "The drawn look", "maple", ["New colors, a sea city, two towers and a Windows version.", "And this exhibit."]))):
        p = Page(TIME, title, when)
        p.picture(src, (p.m, p.top, p.w - p.m, 575), center=(0.5, 0.45))
        p.words(points, (p.m, 598, p.w - p.m, p.h - 24), 34)
        p.save("time%d" % (i + 1))


def stands():
    for name, title, points in (
        ("horse", "A horse in four steps", ["Bones: the skeleton that moves, inside a net of small flat faces.", "Clay: the same net, filled in.", "Coat: one picture wrapped around the body.", "Finished: eyes, mane, tail and tack."]),
        ("gallop", "One gallop stride", ["Eight moments of a single stride, about half a second.", "Look at the horse with all four feet off the ground. For years people argued about whether that really happens.", "It does, once in every stride."]),
        ("relief", "The whole world", ["This is the land you ride on, 3,000 times smaller.", "The hills are 2.6 times too tall, or you would hardly see them.", "Find your ranch, then look for the way to the sea city."]),
        ("building", "The clock tower", ["Shapes: every edge the script draws.", "Clay: the same shapes, filled in.", "Finished: brick, stone and slate.", "The real one is in the city."]),
        ("desk", "A desk like ours", ["One screen for the code and one for the ranch.", "The paper is the pencil map that started it all.", "Have a seat. Nobody minds."]),
        ("ports", "One game, many screens", ["A Windows PC, an iPad, an iPhone and an Android phone, all running the same project.", "A change made once reaches all of them.", "Buttons move to fit each screen."]),
        ("samples", "Made of pictures", ["Every surface is a small picture, repeated.", "Coats, leather, grass, sand, snow and rock: these are the ones you ride past.", "Come close and look for the brush marks."]),
    ):
        p = Page(STAND, title)
        for size in range(46, 30, -2):                       # as large as fits
            try:
                p.words(points, (p.m, p.top, p.w - p.m, p.h - 24), size)
                break
            except AssertionError:
                pass
        p.save(name)


def signs():
    p = Page(WALL, "How this game was made")
    p.picture("yard_drawn", (p.m, p.top, p.w - p.m, 510), center=(0.5, 0.6))
    p.words(["Welcome! A Horse Chapter was created by a 10-year-old and her dad, from the inspiration and ideas she came up with.",
             "Walk the timeline around the elevator, then follow the walls. Choose Read near any panel to see it up close."], (p.m, 540, p.w - p.m, p.h - 24), 38, False)
    p.save("title")
    p = Page(WALL, "The game in numbers", "December 26, 2026")
    tiles = [("33", "horse breeds"), ("194", "places on the map"), ("5.6 mi", "across the world"), ("315,000", "trees"), ("690", "model files"), ("200", "sound files"),
             ("98,000", "lines of C# code"), ("5,200", "saved changes"), ("47", "days since the idea")]
    w, h = (p.w - 2 * p.m + 24) / 3, (p.h - p.top - 34 + 20) / 3
    for i, (n, what) in enumerate(tiles):
        x, y = p.m + (i % 3) * w, p.top + (i // 3) * h
        p.d.rounded_rectangle((x, y, x + w - 24, y + h - 20), 14, fill=SOFT)
        p.d.text((x + (w - 24) / 2, y + h * 0.36), n, font=font(76, True), fill=(GREEN, BLUE, RED)[(i + i // 3) % 3], anchor="mm")
        p.d.text((x + (w - 24) / 2, y + h * 0.71), what, font=font(34), fill=INK, anchor="mm")
    p.save("numbers")


def screens():
    im = Image.new("RGB", (1024, 576), (30, 32, 38))
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, 1024, 44), fill=(46, 49, 58))
    d.text((20, 22), "RanchHorse.cs", font=font(24), fill=(220, 220, 220), anchor="lm")
    code = [("// A horse steps up one gait at a time.", 0), ("void SpeedUp()", 1), ("{", 2), ("    if (stamina < 10 && gait == Gait.Gallop)", 2), ("        return;   // too tired to sprint", 0),
            ("    gait = Next(gait);", 2), ("    beat = StrideFor(gait, breed.legs);", 2), ("    PlantHooves();", 2), ("}", 2)]
    for i, (t, k) in enumerate(code):
        d.text((24, 82 + i * 52), str(i + 1), font=font(28), fill=(100, 104, 116), anchor="lm")
        d.text((76 + 22 * (len(t) - len(t.lstrip())) // 2, 82 + i * 52), t.strip(), font=font(32), fill=[(124, 160, 110), (120, 170, 226), (226, 222, 210)][k], anchor="lm")
    im.save(os.path.join(OUT, "code.jpg"), quality=88)
    im = Image.new("RGB", (1024, 576), (56, 56, 58))
    d = ImageDraw.Draw(im)
    im.paste(ImageOps.fit(photo("yard_drawn"), (720, 440)), (0, 40))
    d.text((14, 20), "Ranch", font=font(24), fill=(226, 226, 226), anchor="lm")
    for i, t in enumerate(("Barn", "House", "Paddock", "Paint horse", "Gate", "Oak tree", "Sun")):
        if i == 3:
            d.rectangle((728, 60 + i * 50, 1018, 104 + i * 50), fill=(60, 96, 148))
        d.text((746, 82 + i * 50), t, font=font(28), fill=(226, 226, 226), anchor="lm")
    for i, c in enumerate(((178, 60, 44), (232, 228, 216), (112, 150, 74), (150, 98, 62), (110, 170, 214), (226, 196, 120))):
        d.rectangle((14 + i * 104, 494, 104 + i * 104, 566), fill=c)
    im.save(os.path.join(OUT, "editor.jpg"), quality=88)
    ImageOps.fit(photo("sketch"), (768, 530)).save(os.path.join(OUT, "sketch.jpg"), quality=86)
    for name, src, size in (("pc", "maple", (1024, 576)), ("tablet", "yard_drawn", (768, 576)), ("phone", "lake", (768, 356)), ("android", "tundra", (768, 356))):
        ImageOps.fit(photo(src), size, Image.LANCZOS).save(os.path.join(OUT, name + ".jpg"), quality=86)


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    signs(), walls(), timeline(), stands(), screens()
    print(len(glob.glob(OUT + "/*.jpg")), "pictures")
