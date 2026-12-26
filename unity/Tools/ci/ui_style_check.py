"""UI style check (B704): every button and every bit of text in the game uses the shared look.

User, Dec 23 2026: "use this font for all text in the game" and "not all buttons are using the font or the button
style". The look lives in two places: Assets/Fonts (GameFont, Signika) and Assets/UiLook (GameSkin: leather buttons,
SpeechBubble). This fails the build when game code goes around them:
  - a button drawn with GUI.Button / GUI.RepeatButton / GUI.Toggle / GUILayout.* directly (use RanchHud.Button,
    which dresses the style in leather and Signika),
  - a style given its own background texture, or an empty new GUIStyle() (copy GUI.skin.button / label, or use
    GUIStyle.none for a picture-only button),
  - a font other than GameFont (LegacyRuntime.ttf, an OS font, a Resources font, a .font = that isn't GameFont),
  - Screen.width / height / safeArea / dpi read directly (use GameScreen, B706),
  - a screen that opens a panel (RanchHud.PanelWidth / Centered) without setting GUI.depth, so the HUD can draw over it,
  - a texture baker in unity/Tools that letters with a system font instead of the repo's Signika.
Usage: python3 -I ui_style_check.py <repo root>.  Exit 1 with ::error lines when something breaks the rule.
"""
import os, re, sys

root = sys.argv[1] if len(sys.argv) > 1 else "."
assets = os.path.join(root, "unity", "Assets")
tools = os.path.join(root, "unity", "Tools")
OWN = ("Assets/Fonts/", "Assets/UiLook/")          # the look's own code may do all of this
errors = []

RULES = [
    (re.compile(r"\bGUI(Layout)?\.(Button|RepeatButton|Toggle)\s*\("), "draws a button directly; use RanchHud.Button so it gets the leather style and Signika", ("Assets/Ranch/Scripts/RanchHud.cs",)),
    (re.compile(r"\bGUILayout\.(Button|RepeatButton|Toggle|Label|Box)\s*\("), "uses GUILayout; draw with RanchHud.Button / RanchHud.Label", ()),
    (re.compile(r"\.(normal|hover|active|focused|onNormal|onHover|onActive|onFocused)\.background\s*="), "gives a style its own background; buttons take the leather from GameSkin", ()),
    (re.compile(r"new\s+GUIStyle\s*(\(\s*\)|\{)"), "makes an empty GUIStyle; copy GUI.skin.button or GUI.skin.label (or use GUIStyle.none for a picture button)", ()),
    (re.compile(r"LegacyRuntime\.ttf|CreateDynamicFontFromOSFont|Resources\.Load<Font>|Font\.CreateDynamic"), "loads a font other than the game font; use HorseChapter.Fonts.GameFont.Regular", ()),
    (re.compile(r"\bGUI\.(BeginScrollView|EndScrollView)\b"), "draws a scroll bar that squeezes its list; use RanchHud.BeginScroll / EndScroll (touch scrolling, no bar, B1429)", ("Assets/Ranch/Scripts/RanchHud.cs",)),
    (re.compile(r"(?<![A-Za-z0-9_.])(UnityEngine\.)?Screen\.(width|height|safeArea|dpi)\b"), "reads Screen directly; use GameScreen.width / height / safeArea / dpi so the CI stills can lay out at device sizes", ("Assets/Device/GameScreen.cs",)),
    (re.compile(r"\.font\s*=\s*(?!\s*(HorseChapter\.Fonts\.)?GameFont\.Regular|\s*font\s*;|\s*null\s*;)"), "sets a font other than GameFont.Regular", ()),
]

for dirpath, _, files in os.walk(assets):
    for f in files:
        if not f.endswith(".cs"):
            continue
        path = os.path.join(dirpath, f)
        rel = os.path.relpath(path, os.path.join(root, "unity")).replace(os.sep, "/")
        if rel.startswith(OWN) or "/Editor/" in rel:
            continue
        for n, line in enumerate(open(path, encoding="utf-8", errors="replace"), 1):
            code = line.split("//", 1)[0]
            for rx, why, allowed in RULES:
                if rx.search(code) and rel not in allowed:
                    errors.append((rel, n, why))

# A panel's screen sets GUI.depth in front of the HUD while it is open (B1431), in any file of the same partial class.
panels, fronts = {}, set()
for dirpath, _, files in os.walk(assets):
    for f in files:
        if not f.endswith(".cs") or f == "RanchHud.cs" or "Editor" in dirpath.split(os.sep):
            continue
        path = os.path.join(dirpath, f)
        key = os.path.join(dirpath, f.split(".")[0])
        for n, line in enumerate(open(path, encoding="utf-8", errors="replace"), 1):
            code = line.split("//", 1)[0]
            if re.search(r"\bGUI\.depth\s*=", code):
                fronts.add(key)
            if re.search(r"\bRanchHud\.(PanelWidth|Centered)\s*\(", code):
                panels.setdefault(key, (os.path.relpath(path, os.path.join(root, "unity")).replace(os.sep, "/"), n))
for key, (rel, n) in sorted(panels.items()):
    if key not in fronts:
        errors.append((rel, n, "opens a panel but never sets GUI.depth; set it negative while the panel is open and 0 when closed, so the coins and buttons of the HUD can't draw over it"))

# Texture bakers: system fonts are allowed only for shop goods packaging (product labels are art, not game text).
for dirpath, _, files in os.walk(tools):
    for f in files:
        if not f.endswith(".py") or f in ("shop_goods.py", "ui_style_check.py"):
            continue
        path = os.path.join(dirpath, f)
        rel = os.path.relpath(path, os.path.join(root, "unity")).replace(os.sep, "/")
        for n, line in enumerate(open(path, encoding="utf-8", errors="replace"), 1):
            if "/usr/share/fonts" in line.split("#", 1)[0]:
                errors.append((rel, n, "letters a texture with a system font; use Assets/Fonts/Resources/GameFont/Signika-*.ttf"))

for rel, n, why in errors:
    print(f"::error file=unity/{rel},line={n},title=UI style::{rel}:{n} {why}")
print(f"UI style check: {len(errors)} problem(s)")
sys.exit(1 if errors else 0)
