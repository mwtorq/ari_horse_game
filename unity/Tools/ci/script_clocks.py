#!/usr/bin/env python3
"""Puts a clock around every script's Update, LateUpdate and OnGUI before the build compiles (B2042).

The Memory page's Heat lines name the scripts that take the most time, use up the most memory or hold the game up
(unity/Assets/Device/ScriptClock.cs). The busiest ones are clocked in their sources; this adds the rest in the build
machine's own copy only, so the sources in the repository stay as they are. Each change stays on its line, so line
numbers in errors and crash reports still match.

    python3 -I unity/Tools/ci/script_clocks.py unity

The same for iPhone, iPad, Android and Windows. Never commit what it changes.
"""
import pathlib
import re
import sys

METHOD = re.compile(r'^([ \t]*)void (Update|LateUpdate|OnGUI)\(\)(?=[ \t]*(?:\{|=>|//|$))', re.M)
CLASS = re.compile(r'\bclass\s+(\w+)\s*:\s*[\w., ]*\bMonoBehaviour\b')
WHAT = {'Update': '', 'LateUpdate': ' late', 'OnGUI': ' screen'}


def main(root):
    assets = pathlib.Path(root) / 'Assets'
    names = []
    files = 0
    for path in sorted(assets.rglob('*.cs')):
        parts = path.relative_to(assets).parts
        if 'Editor' in parts or 'Plugins' in parts or path.name == 'ScriptClock.cs':
            continue
        raw = path.read_bytes()
        text = raw.decode('utf-8-sig')

        def clock(m):
            line = text[m.start():text.find('\n', m.end()) if text.find('\n', m.end()) >= 0 else len(text)]
            if 'ScriptClock.' in line:
                return m.group(0)                          # already clocked in its source
            before = CLASS.findall(text[:m.start()])
            names.append((before[-1] if before else path.stem) + WHAT[m.group(2)])
            n = len(names) - 1
            own = m.group(2) + 'Clocked'
            return (f'{m.group(1)}void {m.group(2)}() {{ long clock0 = DeviceFit.ScriptClock.Start(); try {{ {own}(); }} '
                    f'finally {{ DeviceFit.ScriptClock.StopMore({n}, clock0); }} }} void {own}()')

        new = METHOD.sub(clock, text)
        if new != text:
            bom = b'\xef\xbb\xbf' if raw.startswith(b'\xef\xbb\xbf') else b''
            path.write_bytes(bom + new.encode('utf-8'))
            files += 1
    listing = ', '.join('"' + n + '"' for n in names)
    (assets / 'Device' / 'ScriptClockNames.cs').write_text(
        '// Written by Tools/ci/script_clocks.py for this build only.\n'
        'namespace DeviceFit\n{\n    public static partial class ScriptClock\n    {\n'
        f'        static partial void More(ref string[] more) => more = new[] {{ {listing} }};\n    }}\n}}\n', encoding='utf-8')
    print(f'{len(names)} methods in {files} scripts clocked')
    if len(names) < 100:
        sys.exit('script_clocks: far fewer methods than the game has, something is wrong')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else 'unity')
