"""Keep the README's "Status as of <date> (through PR N)" line current.

Run by the fold-docs job of build.yml after each merge into ongoing.
It reads the PR number from the head commit's subject ("... (#N)" or "Merge pull request #N"),
and moves the line forward only (never to an older PR), with today's date (US Central time).
"""
import datetime
import re
import subprocess
import sys

README = "README.md"
LINE = re.compile(r"^Status as of [A-Z][a-z]+ \d{1,2}, \d{4} \(through PR (\d+)\)", re.M)


def head_pr():
    subject = subprocess.check_output(["git", "log", "-1", "--format=%s"], text=True)
    m = re.search(r"\(#(\d+)\)\s*$", subject) or re.search(r"Merge pull request #(\d+)", subject)
    return int(m.group(1)) if m else None


def main():
    pr = int(sys.argv[1]) if len(sys.argv) > 1 else head_pr()
    text = open(README, encoding="utf-8").read()
    m = LINE.search(text)
    if not m or pr is None or pr <= int(m.group(1)):
        print("README status line unchanged.")
        return
    now = datetime.datetime.now(datetime.timezone.utc) - datetime.timedelta(hours=6)
    new = f"Status as of {now:%B} {now.day}, {now.year} (through PR {pr})"
    text = text[:m.start()] + new + text[m.end():]
    open(README, "w", encoding="utf-8").write(text)
    print(f"README status line now: {new}")


if __name__ == "__main__":
    main()
