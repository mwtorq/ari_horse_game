#!/usr/bin/env python3
"""Keeps Unity's .meta files between CI builds, inside the cached Library (B1827).

The repository holds no .meta files, so every build started without any import settings: Unity wrote default ones, our
import rules (the AssetPostprocessor classes) changed them again, and about 1,300 pictures, 490 models and 190 sounds
that had not changed were imported afresh, about 12 minutes of every build. With the last build's .meta files back in
place Unity finds the settings unchanged and uses the imported copies already in the Library.

  keep_metas.py restore   after the Library is restored, before Unity starts
  keep_metas.py save      after Unity, before the Library is saved

A change to any import rule must reach every file, also when the rule's GetVersion was not raised. So the saved copy
carries a fingerprint of every script that holds an import rule; when it differs, nothing is restored and Unity imports
everything again, as before. Never fails the build: without the saved files the build is only slower.
"""
import hashlib
import os
import subprocess
import sys
import tarfile

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))   # unity/
KEPT = os.path.join(ROOT, "Library", "ahc-metas.tar")
RULES = os.path.join(ROOT, "Library", "ahc-metas.rules")


def tracked():
    """Every committed file under Assets, and the folders that hold them (a folder has a .meta too)."""
    out = subprocess.run(["git", "-c", "safe.directory=*", "ls-files", "-z", "Assets"], cwd=ROOT, check=True, stdout=subprocess.PIPE).stdout
    files = [p for p in out.decode("utf-8").split("\0") if p and not p.endswith(".meta")]
    names = set(files)
    for p in files:
        d = os.path.dirname(p)
        while d and d != "Assets" and d not in names:
            names.add(d)
            d = os.path.dirname(d)
    return files, names


def fingerprint(files):
    h = hashlib.sha256()
    n = 0
    for p in sorted(files):
        if not p.endswith(".cs"):
            continue
        with open(os.path.join(ROOT, p), "rb") as f:
            text = f.read()
        if b"AssetPostprocessor" in text:
            h.update(p.encode("utf-8") + b"\0" + text + b"\0")
            n += 1
    return h.hexdigest(), n


def save():
    files, names = tracked()
    n = 0
    with tarfile.open(KEPT + ".new", "w", format=tarfile.PAX_FORMAT) as tar:
        for p in sorted(names):
            meta = os.path.join(ROOT, p + ".meta")
            if os.path.isfile(meta):
                tar.add(meta, arcname=p + ".meta")
                n += 1
    os.replace(KEPT + ".new", KEPT)
    with open(RULES, "w") as f:
        f.write(fingerprint(files)[0])
    print(f"[Metas] kept {n} import settings files for the next build ({len(files)} files in Assets)")


def restore():
    files, names = tracked()
    if not os.path.isfile(KEPT) or not os.path.isfile(RULES):
        print("[Metas] the restored Library holds no import settings: Unity imports everything with rules again")
        return
    now, rules = fingerprint(files)
    with open(RULES) as f:
        was = f.read().strip()
    if was != now:
        print(f"[Metas] an import rule changed ({rules} rule scripts): Unity imports everything with rules again")
        return
    n = gone = 0
    with tarfile.open(KEPT) as tar:
        for m in tar:
            if not m.isfile() or not m.name.endswith(".meta") or m.name[:-5] not in names:
                gone += 1                                   # its file was removed or renamed since
                continue
            path = os.path.join(ROOT, m.name)
            if os.path.exists(path):
                continue
            with tar.extractfile(m) as src, open(path, "wb") as dst:
                dst.write(src.read())
            os.utime(path, (m.mtime, m.mtime))
            n += 1
    print(f"[Metas] {n} import settings files put back, {gone} left out (file gone), {rules} rule scripts unchanged")


if __name__ == "__main__":
    try:
        {"save": save, "restore": restore}[sys.argv[1]]()
    except Exception as e:                                  # slower, not broken
        print(f"::warning::Import settings not kept: {e}")
