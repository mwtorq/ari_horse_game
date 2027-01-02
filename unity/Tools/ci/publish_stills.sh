#!/usr/bin/env bash
# Puts a run's stills on the one-commit branch ci-screenshots, so they can be read at a stable address.
#   publish_stills.sh <folder of .png files> <git url> <run id> <commit> <branch>
# A long list of stills is drawn by several machines of one run (build.yml, job "stills"), and each calls this when it
# is done. Pictures of the same run that are already on the branch are kept beside the new ones; another run's are replaced.
# The push only goes through if the branch is still as it was read, so two machines that finish together can't drop each
# other's pictures: the later one reads the branch again and adds its own.
set -uo pipefail
from="$1"; url="$2"; run="$3"; sha="$4"; ref="$5"; branch=ci-screenshots
if ! ls "$from"/*.png >/dev/null 2>&1; then echo "no screenshot to publish"; exit 0; fi
from="$(cd "$from" && pwd)"
bot=(-c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com")
# Two runs can push at the same moment ("cannot lock ref", run 51511141958), so try again with a growing wait. If every try
# fails the step fails with an error, so lost stills show up on the run.
for i in 1 2 3 4 5 6 7; do
  tmp="$(mktemp -d)"
  cd "$tmp" || exit 1
  git init -q
  old=""
  if git fetch -q --depth=1 "$url" "$branch" 2>/dev/null; then
    old="$(git rev-parse FETCH_HEAD)"
    if git show "$old:README.md" 2>/dev/null | grep -qxF "run: $run"; then
      git checkout -q "$old" -- . && git rm -q --cached -r . && echo "kept $(ls ./*.png 2>/dev/null | wc -l) stills this run published before"
    fi
  fi
  cp "$from"/*.png .
  printf 'Unity editor render of the ranch scene.\n\nrun: %s\ncommit: %s\nbranch: %s\n' "$run" "$sha" "$ref" > README.md
  git checkout -q --orphan "$branch"
  git add ./*.png README.md
  git "${bot[@]}" commit -q -m "Ranch screenshot from run $run [skip ci]"
  # An empty expected value means the branch must not exist yet.
  if git push -q --force-with-lease="$branch:$old" "$url" "$branch"; then
    echo "stills published: $(ls ./*.png | wc -l) (try $i)"; rm -rf "$tmp"; exit 0
  fi
  echo "push to $branch failed (try $i), retrying"
  cd / && rm -rf "$tmp"
  sleep "${RETRY_WAIT:-$((i * 5 + RANDOM % 5))}"
done
echo "::error::Could not publish stills to $branch after 7 tries"
exit 1
