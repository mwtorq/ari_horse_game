#!/usr/bin/env bash
# Upload one build to Firebase App Distribution: the iPhone and iPad IPA (B1787) or the Android APK (B1866).
# Usage: firebase_send.sh <file> <pull request list>
#   The list holds one "- #N title" line for each pull request since the last published build.
# Env: FIREBASE_APP, FIREBASE_KEY (the service account's JSON), GH_TOKEN, NOTIFY_LABEL, OWNER_GROUP.
#
# Firebase can't share a build without an email. So every build goes to the owner's own group, "Every build
# (owner only)", and the other testers get it only when a pull request in it has the label (B1790, B1845).
set -euo pipefail
FILE="$1"
PRS="$2"
TMP="${RUNNER_TEMP:?}"
SUMMARY="${GITHUB_STEP_SUMMARY:-/dev/null}"
FB="${FIREBASE_CLI:-npx --yes firebase-tools@16.0.1}"

export GOOGLE_APPLICATION_CREDENTIALS="$TMP/firebase-key.json"
trap 'rm -f "$GOOGLE_APPLICATION_CREDENTIALS"' EXIT
(umask 077 && printf '%s' "$FIREBASE_KEY" > "$GOOGLE_APPLICATION_CREDENTIALS")

NOTES="$TMP/firebase-notes.txt"
{
  echo "Build $GITHUB_RUN_NUMBER (run $GITHUB_RUN_ID)"
  grep '^- ' "$PRS" 2>/dev/null | head -40 || true
} > "$NOTES"

# Labels are read now, so one added while the build runs still counts. The list covers every pull request
# since the last published build, so a label also counts when a newer build replaced its own.
NOTIFY=""
for n in $(grep -oE '^- #[0-9]+' "$PRS" 2>/dev/null | grep -oE '[0-9]+' || true); do
  labels="$(gh api "repos/$GITHUB_REPOSITORY/pulls/$n" --jq '.labels[].name' || echo "(could not read the labels of #$n)" >&2)"
  case $'\n'"$labels"$'\n' in *$'\n'"$NOTIFY_LABEL"$'\n'*) NOTIFY="$NOTIFY #$n" ;; esac
done

# The testers' description lists everything since the last build they got, not only this build's part (B1870).
# The Mac job has no checkout, so the script is downloaded there. A problem leaves the short list above.
TESTER_NOTES="$(dirname "$0")/firebase_notes.py"
if [ -n "$NOTIFY" ]; then
  if [ ! -f "$TESTER_NOTES" ]; then
    gh api -H "Accept: application/vnd.github.raw" \
      "repos/$GITHUB_REPOSITORY/contents/unity/Tools/ci/firebase_notes.py?ref=$GITHUB_SHA" > "$TESTER_NOTES" || true
  fi
  if python3 "$TESTER_NOTES" write "$PRS" "$TMP/tester-notes.txt"; then
    NOTES="$TMP/tester-notes.txt"
  else
    echo "::warning title=Firebase::The testers' description lists only this build's pull requests; see this step's log."
  fi
fi

$FB appdistribution:groups:list --project "$(printf '%s' "$FIREBASE_KEY" | jq -r .project_id)" --json > "$TMP/groups.json"
if [ -n "$NOTIFY" ]; then
  # Every tester group gets the build: an invite link joins whichever group it was made for.
  GROUPS_CSV="$(jq -r '[.result.groups[].name | split("/") | last] | join(",")' "$TMP/groups.json")"
  if [ -z "$GROUPS_CSV" ]; then echo "Firebase has no tester group yet" >&2; exit 1; fi
else
  GROUPS_CSV="$(jq -r --arg own "$OWNER_GROUP" '[.result.groups[].name | split("/") | last | select(. == $own)] | join(",")' "$TMP/groups.json")"
fi
SHARE=()
if [ -n "$GROUPS_CSV" ]; then SHARE=(--groups "$GROUPS_CSV"); fi

# The tool prints a link that downloads the file for an hour, and anyone can read this log.
OUT="$TMP/firebase-out.txt"
CODE=0
$FB appdistribution:distribute "$FILE" \
  --app "$FIREBASE_APP" ${SHARE[@]+"${SHARE[@]}"} --release-notes-file "$NOTES" > "$OUT" 2>&1 || CODE=$?
sed -E 's#https?://[^[:space:]]+#(link hidden)#g' "$OUT"
if [ "$CODE" != 0 ]; then exit "$CODE"; fi

if [ -n "$NOTIFY" ]; then
  python3 "$TESTER_NOTES" mark || echo "::warning title=Firebase::Could not record this build as sent, so the next testers' description may repeat its changes."
  echo "Email testers: yes. Sent build $GITHUB_RUN_NUMBER to the Firebase testers (label on$NOTIFY)." | tee -a "$SUMMARY"
else
  if [ -n "$GROUPS_CSV" ]; then who="sent it to the owner's group only"; else who="told nobody (the owner's group is missing)"; fi
  echo "Email testers: no. Uploaded build $GITHUB_RUN_NUMBER to Firebase and $who: no pull request in it has the '$NOTIFY_LABEL' label." | tee -a "$SUMMARY"
fi
