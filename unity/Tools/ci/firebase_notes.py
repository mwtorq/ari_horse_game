#!/usr/bin/env python3
"""The Firebase description of a build that goes to the testers: everything merged since the last one they got (B1870).

  firebase_notes.py write <pull request list> <notes file>   before the upload: write the description
  firebase_notes.py mark                                     after it: record in Firebase that testers got this build

"mark" adds a last line to the build's description, "Sent to testers: commit <sha>". The next "write" reads the
newest one back, so nothing is stored anywhere else and a send that failed doesn't count. The iPhone and Android
apps each keep their own. With no such line yet, it starts at the newest merged pull request with the label that
is not in this build.
Env: FIREBASE_APP, GOOGLE_APPLICATION_CREDENTIALS (the key's file), GH_TOKEN, NOTIFY_LABEL, GITHUB_*.
The log is public, so this prints counts and commits only, never an ID or a token.
"""
import base64, json, os, re, subprocess, sys, time
from urllib.parse import quote, urlencode

API = "https://firebaseappdistribution.googleapis.com/v1/"
REPO, SHA, RUN = os.environ["GITHUB_REPOSITORY"], os.environ["GITHUB_SHA"], os.environ["GITHUB_RUN_NUMBER"]
MARK = re.compile(r"^Sent to testers: commit ([0-9a-f]{40})", re.M)
MERGE = re.compile(r"^Merge pull request #(\d+)|\(#(\d+)\)$")
LIMIT = 15000  # characters; Firebase refuses very long notes


def gh(path):
    return json.loads(subprocess.run(["gh", "api", path], check=True, capture_output=True, text=True).stdout)


def curl(url, method="GET", token=None, body=None, form=None):
    """Curl rather than urllib: some Macs' Python has no certificates. The token goes in on stdin, not the command line."""
    lines = [f'url = "{url}"', f'request = "{method}"']
    if token:
        lines.append(f'header = "Authorization: Bearer {token}"')
    if body is not None:
        lines += ['header = "Content-Type: application/json"', "data = " + json.dumps(json.dumps(body))]
    if form is not None:
        lines.append("data = " + json.dumps(urlencode(form)))
    r = subprocess.run(["curl", "-sS", "--fail", "--max-time", "60", "-K", "-"], input="\n".join(lines),
                       capture_output=True, text=True)
    if r.returncode:
        raise RuntimeError(f"Firebase request failed (curl {r.returncode}): {r.stderr.strip()[:80]}")
    return json.loads(r.stdout or "{}")


def firebase_token():
    path = os.environ["GOOGLE_APPLICATION_CREDENTIALS"]
    key = json.load(open(path))
    b64 = lambda b: base64.urlsafe_b64encode(b).rstrip(b"=")
    now = int(time.time())
    claim = {"iss": key["client_email"], "scope": "https://www.googleapis.com/auth/cloud-platform",
             "aud": key["token_uri"], "iat": now, "exp": now + 1800}
    text = b64(b'{"alg":"RS256","typ":"JWT"}') + b"." + b64(json.dumps(claim).encode())
    pem = path + ".pem"
    try:
        with os.fdopen(os.open(pem, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600), "w") as f:
            f.write(key["private_key"])
        sig = subprocess.run(["openssl", "dgst", "-sha256", "-sign", pem], input=text, check=True, capture_output=True).stdout
    finally:
        if os.path.exists(pem):
            os.remove(pem)
    return curl(key["token_uri"], "POST", form={"grant_type": "urn:ietf:params:oauth:grant-type:jwt-bearer",
                                                "assertion": (text + b"." + b64(sig)).decode()})["access_token"]


def releases(token):
    """This app's builds in Firebase, newest first."""
    app = os.environ["FIREBASE_APP"].strip()
    page = ""
    while True:
        d = curl(f"{API}projects/{app.split(':')[1]}/apps/{app}/releases?pageSize=100&pageToken={quote(page)}", token=token)
        yield from d.get("releases", [])
        page = d.get("nextPageToken", "")
        if not page:
            return


def last_sent(in_build):
    for r in releases(firebase_token()):
        m = MARK.search(r.get("releaseNotes", {}).get("text", ""))
        if m and m.group(1) != SHA:
            return m.group(1), "Firebase"
    best = None
    for page in range(1, 6):
        for p in gh(f"repos/{REPO}/pulls?state=closed&base=ongoing&sort=updated&direction=desc&per_page=100&page={page}"):
            labeled = os.environ["NOTIFY_LABEL"] in [x["name"] for x in p["labels"]]
            if labeled and p["merged_at"] and p["number"] not in in_build and (best is None or p["merged_at"] > best["merged_at"]):
                best = p
        if best:
            break
    if best is None:
        return None, "nothing"
    return best["merge_commit_sha"], f"the label on #{best['number']}"


def merged_since(base):
    """Pull requests merged into ongoing after base, oldest first."""
    seen, page = [], 1
    while True:
        commits = gh(f"repos/{REPO}/compare/{base}...{SHA}?per_page=100&page={page}")["commits"]
        for c in commits:
            m = MERGE.search(c["commit"]["message"].split("\n")[0])
            n = int(m.group(1) or m.group(2)) if m else 0
            if n and n not in seen:
                seen.append(n)
        if len(commits) < 100:
            return seen
        page += 1


def write(listed, out):
    in_build = [int(n) for n in re.findall(r"^- #(\d+)", open(listed).read(), re.M)]
    base, source = last_sent(in_build)
    if base is None:
        raise RuntimeError("no earlier build went to testers")
    numbers = merged_since(base)
    numbers += [n for n in in_build if n not in numbers]
    game, other = [], []
    for n in reversed(numbers):
        p = gh(f"repos/{REPO}/pulls/{n}")
        if p["base"]["ref"] != "ongoing":
            continue
        files = gh(f"repos/{REPO}/pulls/{n}/files?per_page=100")
        title = re.sub(r"\s*\((?:B\d+(?:, )?)+\)", "", p["title"]).strip()
        (game if any(f["filename"].startswith("unity/Assets/") for f in files) else other).append("- " + title)
    day = gh(f"repos/{REPO}/commits/{base}")["commit"]["committer"]["date"][:10]
    day = time.strftime("%b %d, %Y", time.strptime(day, "%Y-%m-%d")).replace(" 0", " ")
    text = f"Build {RUN}\n\nEverything new since the last build sent to testers ({day}):\n"
    text += "\n".join(game or ["- No changes to the game itself"])
    if other:
        text += "\n\nBehind the scenes:\n" + "\n".join(other)
    if len(text) > LIMIT:
        kept = text[:LIMIT].rsplit("\n", 1)[0]
        text = kept + f"\n- and {text[len(kept):].count(chr(10) + '- ')} more"
    open(out, "w").write(text + "\n")
    print(f"Tester notes: {len(game)} game changes and {len(other)} others since {base[:9]} (from {source}).")


def mark():
    token = firebase_token()
    for r in releases(token):
        if r.get("buildVersion") == RUN:
            text = r.get("releaseNotes", {}).get("text", "")
            if not MARK.search(text):
                text = f"{text.rstrip()}\n\nSent to testers: commit {SHA}"
                curl(f"{API}{r['name']}?updateMask=release_notes.text", "PATCH", token, {"name": r["name"], "releaseNotes": {"text": text}})
            print(f"Recorded build {RUN} as sent to testers.")
            return
    raise RuntimeError(f"build {RUN} is not in Firebase's list")


if __name__ == "__main__":
    write(*sys.argv[2:4]) if sys.argv[1] == "write" else mark()
