#!/usr/bin/env python3
"""Builds docs/archive/, the weekly markdown archive of the project (backlog B1858).

Usage: build_archive.py <repo> <private history folder>

<repo> is a checkout of the `archive` branch with origin/ongoing and origin/main fetched. The private folder is
never committed, because the repository is public. It holds:
  raw/*.json, raw/*.txt    saved pages of the project chat and its threads
  raw/typed-chat.tsv       "UTC time<TAB>text", project-chat messages saved by hand
  raw/typed-threads.tsv    "UTC time<TAB>thread id<TAB>text"
  raw/typed-cursor.tsv     "UTC time<TAB>text", the user's messages in the Cursor chat
  threads.tsv              "thread id<TAB>title"
  project-instructions.md  the project's standing instructions
  now.md                   what is being worked on, written fresh for each run
  cursor/*.md              documents handed over from Cursor
  private-words.txt        words to take out, one per line ("word => replacement" is allowed)
Pull requests and releases are read from GitHub with `gh api`.
"""
import datetime
import glob
import json
import os
import re
import subprocess
import sys
from zoneinfo import ZoneInfo

CENTRAL = ZoneInfo('America/Chicago')
SLUG = 'mwtorq/ari_horse_game'
CHAT = 'Project chat'
CURSOR_CHAT = 'Cursor chat'

# Every pattern below is removed from every file this script writes.
REDACTIONS = [
    (r'[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}', '[email removed]'),
    (r'\b[0-9A-F]{8}-[0-9A-F]{16}\b', '[device ID removed]'),
    (r'\b[0-9a-fA-F]{40}\b(?=[^\n]{0,20}(?:UDID|device))', '[device ID removed]'),
    (r'https?://(?:appdistribution\.firebase|firebasestorage|[\w.-]*firebaseapp|testflight\.apple)[^\s)>"|]*',
     '[private link removed]'),
    (r'https?://(?:claude\.ai|claude\.com)/[^\s)>"|]*', '[Claude link removed]'),
    (r'https?://(?:www\.)?cursor\.com/agents[^\s)>"|]*', '[Cursor link removed]'),
    (r'https?://[\w-]+\.(?:vercel\.app|onrender\.com|netlify\.app|apps\.grok\.bot)[^\s)>"|]*', '[private link removed]'),
    (r'\bAIza[\w-]{30,}', '[key removed]'),
    (r'\b(?:gh[pousr]_\w{20,}|github_pat_\w{20,}|sk-[\w-]{20,}|xox[abp]-[\w-]{10,})', '[key removed]'),
    (r'-----BEGIN [A-Z ]+-----[\s\S]*?-----END [A-Z ]+-----', '[key removed]'),
    (r'\b(?=[A-Z0-9]*\d)(?=[A-Z0-9]*[A-Z]{2})[A-Z0-9]{10}\b', '[ID removed]'),
    (r'\b\d:\d{9,}:(?:ios|android|web):[0-9a-f]+', '[ID removed]'),
    (r'\b(?:chan|cmsg|user|session|cse)_01\w{20,}', '[ID removed]'),
    (r'(?:/Users/|C:\\Users\\|/home/)(?!user\b)[^\s/\\]+', '[local folder]'),
]


def load_private_words(folder):
    path = os.path.join(folder, 'private-words.txt')
    if not os.path.exists(path):
        sys.exit('private-words.txt is missing: refusing to write a public archive without it')
    rules = []
    for line in open(path, encoding='utf-8'):
        line = line.strip()
        if line and not line.startswith('#'):
            word, _, new = line.partition(' => ')
            rules.append((r'(?<!\w)' + re.escape(word) + r'(?!\w)', new or '[name removed]'))
    return rules


def clean(text, words):
    for pattern, new in words:
        text = re.sub(pattern, new, text, flags=re.I)
    for pattern, new in REDACTIONS:
        text = re.sub(pattern, new, text)
    return text


def git(repo, *args):
    return subprocess.run(['git', '-C', repo, *args], check=True, capture_output=True, text=True).stdout


def github(path):
    return json.loads(subprocess.run(['gh', 'api', path], check=True, capture_output=True, text=True).stdout)


def central(stamp):
    return datetime.datetime.fromisoformat(stamp.replace('Z', '+00:00')).astimezone(CENTRAL)


def clock(when):
    return when.strftime('%I:%M %p').lstrip('0')


# ---------------------------------------------------------------- prompts

def message_text(message):
    body = message.get('body') or ''
    names = re.findall(r'(?:file_name|name|filename)="([^"]+)"', body)
    body = re.sub(r'<untrusted-uploads[\s\S]*?(?:</untrusted-uploads[^>]*>|$)', '', body)
    body = re.sub(r'<!--.*?-->\n?', '', body)
    for item in message.get('attachments') or []:
        name = item.get('file_name') or item.get('name') if isinstance(item, dict) else None
        if name and name not in names:
            names.append(name)
    body = body.strip()
    if names and '[' + names[0] not in body:
        body = (body + ' [attached: ' + ', '.join(names) + ']').strip()
    return body


def is_usage_reading(text):
    """Readings of the user's plan meter are private and say nothing about the game."""
    return text == '[usage meter reading]' or re.fullmatch(r'\d{1,3} ?%', text) is not None


def read_prompts(folder):
    titles = {}
    path = os.path.join(folder, 'threads.tsv')
    if os.path.exists(path):
        titles = dict(line.rstrip('\n').split('\t', 1) for line in open(path, encoding='utf-8') if '\t' in line)
    found = {}

    def add(stamp, place, text):
        text = text.strip()
        key = (stamp[:19], place)
        if text and not is_usage_reading(text) and len(text) > len(found.get(key, '')):
            found[key] = text

    for path in sorted(glob.glob(os.path.join(folder, 'raw', '*'))):
        if path.endswith('.tsv'):
            continue
        raw = open(path, encoding='utf-8').read()
        if path.endswith('.json'):
            raw = json.loads(raw)[0]['text']
        page, _ = json.JSONDecoder().raw_decode(raw[raw.index('{"'):])
        place = titles.get(page.get('thread_id'), 'A thread') if page.get('thread_id') else CHAT
        for message in page['messages']:
            if message['author'] == 'user':
                add(message['created_at'], place, message_text(message))
    for name in ('typed-chat.tsv', 'typed-cursor.tsv', 'typed-threads.tsv'):
        path = os.path.join(folder, 'raw', name)
        for line in open(path, encoding='utf-8') if os.path.exists(path) else []:
            parts = line.rstrip('\n').split('\t')
            if len(parts) < 2:
                continue
            place = {'typed-chat.tsv': CHAT, 'typed-cursor.tsv': CURSOR_CHAT}.get(name) or titles.get(parts[1], 'A thread')
            add(parts[0], place, parts[-1].replace('\\n', '\n'))
    # The message that starts a thread shows in the chat and in the thread: keep the chat's copy.
    seen, out = set(), []
    for (stamp, place), text in sorted(found.items(), key=lambda kv: (kv[0][0], kv[0][1] != CHAT)):
        if (stamp, text) not in seen:
            seen.add((stamp, text))
            out.append((central(stamp + 'Z' if not stamp.endswith('Z') else stamp), place, text))
    return out


def prompt_block(when, place, text):
    quoted = '\n'.join('> ' + line if line.strip() else '>' for line in text.split('\n'))
    where = {CHAT: '', CURSOR_CHAT: ' (in Cursor)'}.get(place, f' (in the thread "{place}")')
    return f'**{clock(when)}**{where}\n\n{quoted}\n'


# ---------------------------------------------------------------- backlog and pull requests

def backlog_rows(text):
    rows, section = [], ''
    for line in text.split('\n'):
        if line.startswith('## '):
            section = line[3:].strip()
        cells = [c.strip() for c in re.split(r'(?<!\\)\|', line)]
        if section == 'Open' and len(cells) > 4 and re.fullmatch(r'\*{0,2}[A-Z]+\d+\w*\*{0,2}', cells[1]):
            rows.append((cells[1].strip('*'), cells[2], cells[3]))
    return rows


def backlog_group(status):
    low = status.lower()
    if re.match(r'(done|confirmed|superseded|dropped|cancel|closed|withdrawn|rule|standing)', low):
        return 'closed'
    if re.search(r'\b(built|merged|fixed|fix built|shipped|awaiting|awaits)\b', low) and not low.startswith(('in progress', 'partly')):
        return 'check'
    return 'open'


def short(text, limit=160):
    return text if len(text) <= limit else text[:limit].rsplit(' ', 1)[0] + '...'


def pull_requests():
    pulls, page = [], 1
    while True:
        batch = github(f'repos/{SLUG}/pulls?state=all&sort=created&direction=asc&per_page=100&page={page}')
        pulls += batch
        if len(batch) < 100:
            return pulls
        page += 1


def line_for(pull):
    return f'- [#{pull["number"]}]({pull["html_url"]}) {pull["title"]}'


# ---------------------------------------------------------------- writing

def main():
    repo, folder = sys.argv[1], sys.argv[2]
    words = load_private_words(folder)
    out = os.path.join(repo, 'docs', 'archive')
    now = datetime.datetime.now(CENTRAL)
    updated = f'{now:%b} {now.day}, {now.year}, {clock(now)} Central'

    def write(name, text):
        path = os.path.join(out, name)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, 'w', encoding='utf-8') as handle:
            handle.write(clean(text, words).rstrip() + '\n')

    def private(name):
        path = os.path.join(folder, name)
        return open(path, encoding='utf-8').read().strip() if os.path.exists(path) else ''

    def ongoing(path):
        return git(repo, 'show', 'origin/ongoing:' + path)

    # Prompts, one file per day.
    prompts = read_prompts(folder)
    days = {}
    for when, place, text in prompts:
        days.setdefault(when.date(), []).append((when, place, text))
    for day, items in days.items():
        blocks = '\n'.join(prompt_block(*item) for item in items)
        write(f'prompts/{day}.md', f'# Prompts, {day:%A, %B} {day.day}, {day.year}\n\n'
              f'{len(items)} messages, word for word, times in Central. Private details are taken out.\n\n{blocks}')

    # Copies of the rule, decision and backlog files as they stand on `ongoing`.
    def copied(source, name):
        write(name, f'<!-- Weekly copy of {source} on the ongoing branch, {updated}. Edit the original, not this. -->\n\n'
              + ongoing(source))

    copied('CLAUDE.md', 'instructions/repo-rules.md')
    copied('docs/preferences.md', 'instructions/preferences.md')
    copied('docs/design-decisions.md', 'decisions/design-decisions.md')
    copied('docs/request-backlog.md', 'decisions/request-backlog.md')
    copied('docs/build-handoff.md', 'cursor/build-handoff.md')
    copied('docs/game-design-42.md', 'cursor/game-design-42.md')
    copied('docs/world-map-guide.md', 'cursor/world-map-guide.md')
    write('instructions/project-instructions.md',
          f'# Project instructions\n\nThe standing instructions every session of the project gets, as of {updated}.\n\n'
          + private('project-instructions.md'))
    handed_over = []
    for path in sorted(glob.glob(os.path.join(folder, 'cursor', '**', '*.md'), recursive=True)):
        name = os.path.relpath(path, os.path.join(folder, 'cursor'))
        write('cursor/original/' + name, open(path, encoding='utf-8').read())
        handed_over.append(name)

    if handed_over:
        write('cursor/original/README.md', '# Documents handed over from Cursor\n\nAs they stood when the work moved, '
              'Dec 18, 2026. They are history: newer rules and decisions win.\n\n'
              + ''.join(f'- [{n}]({n})\n' for n in sorted(handed_over, key=lambda n: (n.count('/'), n))))

    # Pull requests.
    pulls = pull_requests()
    by_day = {}
    for pull in pulls:
        if pull['merged_at']:
            by_day.setdefault(central(pull['merged_at']).date(), []).append(pull)
    text = f'# Everything merged, newest day first\n\nUpdated {updated}. Each link has the full description of the change.\n'
    for day in sorted(by_day, reverse=True):
        text += f'\n## {day:%b} {day.day}, {day.year}\n\n'
        for pull in sorted(by_day[day], key=lambda p: p['merged_at'], reverse=True):
            text += line_for(pull) + f' (into `{pull["base"]["ref"]}`)\n'
    write('pull-requests.md', text)

    # The page to start from.
    open_pulls = [p for p in pulls if p['state'] == 'open' and p['head']['ref'] != 'archive']
    last_main = max((p['merged_at'] for p in pulls if p['merged_at'] and p['title'].startswith('MAIN:')), default='')
    log = git(repo, 'log', '--first-parent', '--format=%s', 'origin/main..origin/ongoing')
    waiting = sorted({int(n) for n in re.findall(r'(?:\(#|pull request #)(\d+)', log)})
    waiting = [p for p in pulls if p['number'] in waiting and p['base']['ref'] == 'ongoing']
    groups = {'open': [], 'check': [], 'closed': []}
    for row in backlog_rows(ongoing('docs/request-backlog.md')):
        groups[backlog_group(row[2])].append(row)
    releases = [r for r in github(f'repos/{SLUG}/releases?per_page=20') if r['tag_name'] == 'unity-dev-latest']
    latest = ''
    if releases:
        run = re.search(r'run (\d+)', releases[0]['name'] or '')
        latest = f'- Latest download: [unity-dev-latest]({releases[0]["html_url"]})'
        if run:
            info = github(f'repos/{SLUG}/actions/runs/{run[1]}')
            latest += f', build {info["run_number"]} ([run {run[1]}]({info["html_url"]}))'
        latest += '.\n'
    head = git(repo, 'log', '-1', '--format=%h', 'origin/ongoing').strip()
    recent = [p for p in prompts if (now - p[0]).days < 3]

    def bullets(items, empty):
        return ''.join(items) if items else f'{empty}\n'

    day_list = ''.join(f'- [{d:%a, %b} {d.day}](prompts/{d}.md): {len(days[d])} messages\n' for d in sorted(days, reverse=True))
    write('START-HERE.md', f'''# Start here: pick up A Horse Chapter where it left off

Updated {updated}. A new copy is made every day at 5 AM Central, and each one covers everything since the copy before it.

This page is enough to resume the work in a new session, with any assistant. It gives the state of the game, what is
unfinished, and where every prompt, instruction and decision is kept.

## How to resume

1. Read [the repo rules](instructions/repo-rules.md) and [the project instructions](instructions/project-instructions.md). They are standing orders from the user. When two rules disagree, the newer one wins.
2. Read "What was happening" and "Not finished" below.
3. Before you change a part of the game, look it up in [the design decisions](decisions/design-decisions.md) and [the backlog](decisions/request-backlog.md), so that nothing already decided is asked or undone.
4. Work on a branch from `ongoing`, and open the pull request into `ongoing`. The user merges.
5. This page is a weekly copy. Check GitHub for anything newer than the date above.

To give this to a new assistant, paste: "Read docs/archive/START-HERE.md in the ari_horse_game repo, follow its steps, and tell me what is unfinished before you start."

## What the game is

- A Horse Chapter is a realistic 3D horse game for iPhone, iPad, Android and Windows PC, all from one Unity 6.3 project in `unity/`.
- The older Swift app (`HorseGame/`) and web version (`web-3d-game/`) are kept for reference.
- The [README](../../README.md) lists every feature. The [42-point design](cursor/game-design-42.md) is the full scope.

## Where the code stands

- `ongoing` is the working branch, at `{head}`. `main` gets a pull request titled "MAIN: ..." after every 10 merges.
{latest}- Builds run on GitHub Actions only, from `.github/workflows/build.yml`. There is no Mac.

## What was happening

{private('now.md') or 'Nothing was noted for this week.'}

### Open pull requests

{bullets([line_for(p) + f' (into `{p["base"]["ref"]}`)' + chr(10) for p in open_pulls], 'None.')}
### In `ongoing`, not yet in `main`

{bullets([line_for(p) + chr(10) for p in waiting], 'None.')}
## Not finished

{len(groups['open'])} backlog items are open, planned or in progress. Details are in [the backlog](decisions/request-backlog.md) under each ID.

{bullets([f'- **{i}** {t} ({short(s)})' + chr(10) for i, t, s in groups['open']], 'None.')}
{len(groups['check'])} more are built and wait for the user to check them in the game. The newest 40:

{bullets([f'- **{i}** {t}' + chr(10) for i, t, s in sorted(groups['check'], key=lambda r: -int(re.sub(r'[^0-9]', '', r[0]) or 0))[:40]], 'None.')}
## The user's last three days of messages

{chr(10).join(f'- {w:%b} {w.day}, {clock(w)}: ' + ' / '.join(x for x in t.split(chr(10)) if x.strip())[:400] for w, pl, t in recent) or 'None.'}

## The full record

- **Prompts**: {len(prompts)} messages, word for word, one file per day.
{''.join('  ' + line + chr(10) for line in day_list.splitlines())}- **Instructions**: [repo rules](instructions/repo-rules.md), [project instructions](instructions/project-instructions.md), [preferences](instructions/preferences.md).
- **Decisions**: [design decisions](decisions/design-decisions.md) and [request backlog](decisions/request-backlog.md).
- **From Cursor (Nov 10 to Dec 18, 2026)**: [build handoff](cursor/build-handoff.md), with the key prompts of that time, [42-point design](cursor/game-design-42.md), [world map guide](cursor/world-map-guide.md){f', [the chat with Cursor]({'cursor/original/cursor-chat.md'})' if 'cursor-chat.md' in handed_over else ''}{f' and [{len(handed_over)} original documents](cursor/original/README.md)' if handed_over else ''}.
- **What was built**: [every merged pull request](pull-requests.md).

## What is left out

The repository is public. Names, email addresses, device IDs, private links, secret values and readings of the user's plan meter are taken out. Attached pictures and files are listed by name only. The assistant's own replies are not included, except short parts of the chat with Cursor; what they led to is in the decisions, the backlog and the pull requests.
''')
    print(f'{len(prompts)} prompts over {len(days)} days, {len(pulls)} pull requests, '
          f'{len(groups["open"])} open and {len(groups["check"])} built backlog rows, last main merge {last_main}')


if __name__ == '__main__':
    main()
