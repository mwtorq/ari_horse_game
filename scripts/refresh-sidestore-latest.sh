#!/usr/bin/env bash
# Copy a SideStore IPA into a destination "latest" path only if it looks like a
# full immersive build (not a web-branch stub ~273KB).
#
# Usage:
#   ./scripts/refresh-sidestore-latest.sh <source.ipa> <dest-latest.ipa> [min-bytes]
#
# Default min size: 50_000_000 (50 MB). #39 world-map stubs are ~0.3 MB and must
# never overwrite media/horse-game-latest-sidestore.ipa.
set -euo pipefail

SRC=${1:?source ipa required}
DEST=${2:?dest latest ipa required}
MIN=${3:-50000000}

if [[ ! -f "$SRC" ]]; then
  echo "missing source: $SRC" >&2
  exit 1
fi

SIZE=$(wc -c <"$SRC" | tr -d ' ')
NOTE="${SRC%.ipa}-build-note.txt"
# also accept sibling ios-build-note.txt from CI artifact unzip
if [[ ! -f "$NOTE" && -f "$(dirname "$SRC")/ios-build-note.txt" ]]; then
  NOTE="$(dirname "$SRC")/ios-build-note.txt"
fi

echo "source=$SRC size=$SIZE min=$MIN"

if (( SIZE < MIN )); then
  echo "REFUSE: IPA is below min size ($SIZE < $MIN) — treating as stub (e.g. #39 web CI)." >&2
  if [[ -f "$NOTE" ]]; then
    echo "--- build note ---" >&2
    cat "$NOTE" >&2 || true
  fi
  exit 2
fi

mkdir -p "$(dirname "$DEST")"
cp -f "$SRC" "$DEST"
echo "wrote $DEST ($SIZE bytes)"

if [[ -f "$NOTE" ]]; then
  DEST_NOTE="${DEST%.ipa}-build-note.txt"
  # normalize name for horse-game-latest-sidestore-build-note.txt style
  if [[ "$(basename "$DEST")" == "horse-game-latest-sidestore.ipa" ]]; then
    DEST_NOTE="$(dirname "$DEST")/horse-game-latest-sidestore-build-note.txt"
  fi
  cp -f "$NOTE" "$DEST_NOTE"
  echo "wrote $DEST_NOTE"
fi
