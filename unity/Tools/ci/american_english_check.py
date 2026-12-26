"""American English check (B1733): no British terms or spellings where the player can read them, or in the README.

User, Dec 26 2026: "stop using British terms - use American terms". Fails the build when one turns up in:
  - a line of game text: a string with a space or a capital letter in unity/Assets/**/*.cs (not Editor code or logs),
  - a landmark sign or landmark shop name (Assets/World/Data/sign_report.json and landmarks.json),
  - lettering painted by the texture and model builders (capitals in unity/Tools/**/*.py strings),
  - README.md, outside quotes and code (the user's own words stay as written).
A word goes in TERMS only if it is wrong in almost any American sentence. Words that are British in one meaning only
(a horse lifts its head, a barrel round) are matched by the phrase around them.
Usage: python3 -I american_english_check.py <repo root>.  Exit 1 with ::error lines when a British term is found.
"""
import json, os, re, sys

root = sys.argv[1] if len(sys.argv) > 1 else "."

TERMS = [   # (pattern, the American term)
    (r"(?:the|a|an|this|that|by|stone|glass) lift(?! (?:of|in|to|from)\b)|(?:the|over|with|their|its|two|both) lifts(?! (?:its|his|her|the|off|up)\b)|(?-i:LIFTS?(?: UP| DOWN)?)", "elevator"),
    (r"lorry|lorries", "truck"), (r"petrol(?: station)?", "gas, gas station"), (r"car parks?", "parking lot, parking garage"),
    (r"number plates?", "license plate"), (r"windscreens?", "windshield"), (r"tyres?", "tire"), (r"kerbs?", "curb"),
    (r"motorways?", "highway"), (r"zebra crossings?", "crosswalk"), (r"horse trams?", "horse-drawn streetcar"),
    (r"horse ?boxe?s?|horseboxes", "horse trailer"), (r"head ?collars?", "halter"), (r"stable rugs?", "stable blanket"),
    (r"rosettes?", "ribbon"), (r"jods|jodphurs", "breeches"), (r"the barrow|barrow full", "wheelbarrow"),
    (r"parcels?", "package"), (r"post ?boxe?s?|letter ?boxe?s?", "mailbox"), (r"post(?:man|men)", "mail carrier"),
    (r"(?:carry|deliver|bring|collect) the post|the post (?:is|goes)", "mail"),
    (r"(?:skate|bike|boat|cycle) hire|for hire desk|hire (?:desk|hut|shop)", "rental"),
    (r"queues?|queued|queue?ing", "line, line up"), (r"sweets|sweet shop|candyfloss", "candy, cotton candy"),
    (r"(?:the|in the|a) tills?|till balanced", "cash register, cash box"), (r"the pitch(?! black)|football pitch|soccer pitch", "field"),
    (r"timetables?", "schedule"), (r"notice ?boards?", "bulletin board"), (r"cloakrooms?", "coat check"),
    (r"rubbish|dust ?bins?|litter bins?", "trash, trash can"), (r"trousers", "pants"), (r"wellies|wellingtons?", "rubber boots"),
    (r"skirting(?: boards?)?", "baseboard"), (r"storeys?", "story"), (r"programmes?", "program"), (r"cheques?", "check"),
    (r"fortnight(?:ly)?", "two weeks"), (r"whilst", "while"), (r"amongst", "among"), (r"learnt", "learned"), (r"mown", "mowed"),
    (r"pyjamas", "pajamas"), (r"aluminium", "aluminum"), (r"mums?", "mom"), (r"maths", "math"), (r"holidaymakers?", "vacationer"),
    (r"(?:look(?:s|ing)?|turn(?:s|ed|ing)?|swing(?:s|ing)?|all|way|walk|ride|lead (?:him|her|it)|come(?:s)?|go(?:es)?) round", "around"),
    (r"(?<!barrel )(?<!jumping )(?<!country )(?<!any )(?<!every )(?<!each )(?<!the )(?<!a )round (?:the|its|it|them|you|your|their|his|her|each|both)", "around"),
    (r"grey\w*", "gray"), (r"\w*colour\w*", "color"), (r"\w*(?:favour|honour|harbour|neighbour|labour|flavour|humour|rumour|armour|parlour|behaviour|vapour)\w*", "-or"),
    (r"(?:kilo|centi|milli)?metres?|litres?|(?:re)?centred?|centres|theatres?|fibres?|louvres?|sombre", "-er"),
    (r"mould\w*|plough\w*|smoulder\w*", "mold, plow, smolder"), (r"jewellers?|jewellery", "jeweler, jewelry"), (r"woollen|cosy|cosier", "woolen, cozy"),
    (r"(?:travel|label|panel|model|level|marvel|signal|tunnel|cancel)l(?:ed|ing|er|ers)", "one l"),
    (r"licences?|defence|offence|practis(?:e|es|ed|ing)", "license, defense, offense, practice"),
    (r"(?:\w*(?:organ|recogn|apolog|special|memor|central|minim|maxim|optim|priorit|summar|emphas|visual|standard|categor)|real|custom|normal|general|final|local)is(?:e|es|ed|ing|ation)", "-ize"),
]
RX = [(re.compile(r"(?<![\w-])(?:" + p + r")(?![\w-])", re.I), us) for p, us in TERMS]
STR = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
found = []


def look(where, n, text):
    for rx, us in RX:
        for m in rx.finditer(text):
            found.append((where, n, m[0], us, text.strip()[:110]))


def walk(folder, ext):
    for d, _, files in os.walk(os.path.join(root, "unity", folder)):
        for f in sorted(files):
            if f.endswith(ext):
                p = os.path.join(d, f)
                yield p, os.path.relpath(p, root).replace(os.sep, "/")


for path, rel in walk("Assets", ".cs"):
    if "/Editor/" in rel:
        continue
    for n, line in enumerate(open(path, encoding="utf-8", errors="replace"), 1):
        if line.lstrip().startswith("//") or "Debug.Log" in line or "Tooltip(" in line:
            continue
        for m in STR.finditer(line):
            s = re.sub(r"\{[^{}]*\}", "0", m[1]).replace("\\n", " ")   # a value in the middle of the text, not words
            if re.search(r"[A-Za-z] |[A-Z]", s) and not s.startswith(("[", ", ")) and "/" not in s.split(" ")[0]:
                look(rel, n, s)

data = os.path.join(root, "unity", "Assets", "World", "Data")
for sign in json.load(open(os.path.join(data, "sign_report.json"), encoding="utf-8"))["signs"]:
    look("unity/Assets/World/Data/sign_report.json (%s)" % sign["model"], 1, sign["text"])
for lm in json.load(open(os.path.join(data, "landmarks.json"), encoding="utf-8"))["landmarks"]:
    for name in [lm.get("title", "")] + lm.get("shopNames", []):
        look("unity/Assets/World/Data/landmarks.json (%s)" % lm["m"], 1, name)

for path, rel in walk("Tools", ".py"):
    if rel.endswith("american_english_check.py"):
        continue
    for n, line in enumerate(open(path, encoding="utf-8", errors="replace"), 1):
        for m in STR.finditer(line):
            if len(m[1]) > 2 and m[1].upper() == m[1] and re.search(r"[A-Z]{3}", m[1]):
                look(rel, n, m[1])

for n, line in enumerate(open(os.path.join(root, "README.md"), encoding="utf-8"), 1):
    look("README.md", n, re.sub(r'"[^"]*"|`[^`]*`|\]\([^)]*\)', " ~ ", line))

for where, n, word, us, text in found:
    print(f"::error file={where.split(' (')[0]},line={n}::British term \"{word}\" (American: {us}) in {where}: {text}")
print(f"American English check: {len(found)} British term(s)")
sys.exit(1 if found else 0)
