#!/usr/bin/env bash
# Build HorseGame for iphonesimulator, launch with -StartScene, capture PNGs.
# Usage: scripts/sim-screenshots.sh [out_dir]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

PROJECT="HorseGame.xcodeproj"
SCHEME="HorseGame"
BUNDLE_ID="com.timberwilde.ahorsechapter"
CONFIG="Debug"
DERIVED="$ROOT/build/sim-preview-DerivedData"
OUT="${1:-$ROOT/releases/sim-preview}"
# Prefer an existing preinstalled device name; discovery still falls back via simctl list -j.
DEVICE_NAME="${SIM_DEVICE_NAME:-iPhone 16}"
BOOTSTATUS_TIMEOUT_SEC="${SIM_BOOTSTATUS_TIMEOUT_SEC:-300}"

mkdir -p "$DERIVED" "$OUT"

echo "==> Selecting Xcode 26 if present"
for c in /Applications/Xcode_26.3.app /Applications/Xcode_26.2.app /Applications/Xcode_26.1.1.app /Applications/Xcode_26.0.1.app; do
  if [ -d "$c" ]; then
    sudo xcode-select -s "$c" || true
    break
  fi
done
xcodebuild -version

echo "==> Resetting simulators (shutdown all)"
xcrun simctl shutdown all 2>/dev/null || true

echo "==> Picking an existing preinstalled iPhone from simctl list -j (never create)"
UDID="$(xcrun simctl list devices available -j | DEVICE_NAME="$DEVICE_NAME" python3 -c '
import json, os, sys
want = os.environ.get("DEVICE_NAME", "iPhone 16")
d = json.load(sys.stdin)
cands = []
for runtime, devs in d.get("devices", {}).items():
    for dev in devs:
        if not dev.get("isAvailable", True):
            continue
        name = dev.get("name", "")
        if "iPhone" not in name:
            continue
        # Prefer exact name, then name contains want, then any iPhone.
        rank = 2
        if name == want:
            rank = 0
        elif want in name:
            rank = 1
        # Prefer iOS 26 runtimes, then newer-looking runtime strings.
        ios26 = 0 if "26" in runtime or "iOS-26" in runtime else 1
        cands.append((rank, ios26, runtime, name, dev["udid"]))
if not cands:
    raise SystemExit("no available preinstalled iPhone simulator in simctl list -j")
cands.sort()
rank, ios26, runtime, name, udid = cands[0]
print(udid, file=sys.stdout)
print(f"selected name={name!r} runtime={runtime} udid={udid}", file=sys.stderr)
')"

echo "==> Erase + boot $UDID"
xcrun simctl erase "$UDID" 2>/dev/null || true
xcrun simctl boot "$UDID"

echo "==> Waiting for boot (timeout ${BOOTSTATUS_TIMEOUT_SEC}s)"
# Avoid indefinite "Waiting on BackBoard" hangs (#1262 / #1264).
# bootstatus -b can Alarm-clock out even when the device is already Booted — treat Booted as success.
is_booted() {
  xcrun simctl list devices -j | UDID="$UDID" python3 -c '
import json, os, sys
want = os.environ["UDID"]
d = json.load(sys.stdin)
for _runtime, devs in d.get("devices", {}).items():
    for dev in devs:
        if dev.get("udid") == want:
            state = (dev.get("state") or "").lower()
            sys.exit(0 if state == "booted" else 1)
sys.exit(1)
'
}

set +e
if command -v timeout >/dev/null 2>&1; then
  timeout "$BOOTSTATUS_TIMEOUT_SEC" xcrun simctl bootstatus "$UDID" -b
  boot_rc=$?
else
  # macOS often lacks GNU timeout; use perl alarm (exit 142 on SIGALRM).
  perl -e 'alarm shift; exec @ARGV' "$BOOTSTATUS_TIMEOUT_SEC" xcrun simctl bootstatus "$UDID" -b
  boot_rc=$?
fi
set -e

if ! is_booted; then
  echo "bootstatus rc=$boot_rc and device not Booted — opening Simulator.app and polling"
  open -a Simulator --args -CurrentDeviceUDID "$UDID" 2>/dev/null || true
  xcrun simctl boot "$UDID" 2>/dev/null || true
  booted=0
  for _ in $(seq 1 60); do
    if is_booted; then
      booted=1
      break
    fi
    sleep 2
  done
  if [ "$booted" -ne 1 ]; then
    echo "Simulator $UDID never reached Booted (bootstatus_rc=$boot_rc)" >&2
    xcrun simctl list devices | head -80 >&2 || true
    exit 1
  fi
fi
echo "Using simulator $UDID (bootstatus_rc=${boot_rc:-0})"

echo "==> Building for iphonesimulator"
xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration "$CONFIG" \
  -destination "id=$UDID" \
  -derivedDataPath "$DERIVED" \
  -quiet \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  PRODUCT_BUNDLE_IDENTIFIER="$BUNDLE_ID" \
  build

APP="$(find "$DERIVED/Build/Products" -name 'HorseGame.app' -type d | head -1)"
if [ -z "$APP" ] || [ ! -d "$APP" ]; then
  echo "HorseGame.app not found under $DERIVED" >&2
  find "$DERIVED/Build/Products" -maxdepth 3 -type d 2>/dev/null | head -40 >&2 || true
  exit 1
fi
echo "App: $APP"

echo "==> Installing"
xcrun simctl uninstall "$UDID" "$BUNDLE_ID" 2>/dev/null || true
xcrun simctl install "$UDID" "$APP"

CRASH_DIR="$OUT/crash"
mkdir -p "$CRASH_DIR"
# Dual capture budget: build ~7m + six scenes. Ranch densify wait is long on purpose —
# do not shorten; screenshot only after ranch stream 100% (tip/washer counts).
# Ranch buildWorld is sync on main before first SCN frame (~40s+ on sim) — ready must outlast it.
READY_TIMEOUT_SEC="${SIM_READY_TIMEOUT_SEC:-40}"
DENSIFY_TIMEOUT_SEC="${SIM_DENSIFY_TIMEOUT_SEC:-240}"
LAUNCH_TIMEOUT_SEC="${SIM_LAUNCH_TIMEOUT_SEC:-20}"

# True if HorseGame is still a live process on this simulator.
app_is_running() {
  if xcrun simctl spawn "$UDID" launchctl list 2>/dev/null | grep -E 'HorseGame|com\.timberwilde\.ahorsechapter' >/dev/null 2>&1; then
    return 0
  fi
  if xcrun simctl spawn "$UDID" sh -c 'ps -A -o pid,comm 2>/dev/null | grep -i "[H]orseGame"' >/dev/null 2>&1; then
    return 0
  fi
  return 1
}

# Host-side pid for sample/spindump (Apple Silicon sim runs app as host process).
app_host_pid() {
  # Prefer launchctl PID column on the sim.
  local line pid
  line="$(xcrun simctl spawn "$UDID" launchctl list 2>/dev/null | grep -E 'HorseGame|com\.timberwilde\.ahorsechapter' | head -1 || true)"
  if [ -n "$line" ]; then
    pid="$(echo "$line" | awk '{print $1}')"
    if [[ "$pid" =~ ^[0-9]+$ ]]; then
      echo "$pid"
      return 0
    fi
  fi
  # Host pgrep fallback
  pgrep -f 'HorseGame\.app/HorseGame' 2>/dev/null | head -1 || true
}

collect_crash_artifacts() {
  local scene="$1"
  local reason="${2:-unknown}"
  local dest="$CRASH_DIR/$scene"
  mkdir -p "$dest"
  echo "==> Collecting crash/hang artifacts for $scene ($reason) -> $dest"
  echo "$reason" >"$dest/reason.txt"

  # Screenshot of whatever is on screen (frozen UI / SpringBoard).
  set +e
  xcrun simctl io "$UDID" screenshot "$dest/hang-screenshot.png" 2>"$dest/hang-screenshot.err"
  set -e

  # Unified log for the last 2 minutes
  set +e
  xcrun simctl spawn "$UDID" log show --predicate 'process == "HorseGame"' --last 2m --style compact \
    >"$dest/log-show-HorseGame.txt" 2>"$dest/log-show-HorseGame.err"
  set -e

  xcrun simctl spawn "$UDID" launchctl list >"$dest/launchctl-list.txt" 2>/dev/null || true

  local pid
  pid="$(app_host_pid || true)"
  if [ -n "${pid:-}" ]; then
    echo "sampling pid=$pid for 5s" >&2
    echo "$pid" >"$dest/pid.txt"
    set +e
    if command -v sample >/dev/null 2>&1; then
      sample "$pid" 5 -file "$dest/sample.txt" 2>"$dest/sample.err"
    else
      echo "sample not available" >"$dest/sample.err"
    fi
    if command -v spindump >/dev/null 2>&1; then
      # spindump often needs root; still try — best-effort.
      spindump "$pid" 5 -file "$dest/spindump.txt" 2>"$dest/spindump.err" || \
        sudo -n spindump "$pid" 5 -file "$dest/spindump.txt" 2>>"$dest/spindump.err" || true
    else
      echo "spindump not available" >"$dest/spindump.err"
    fi
    set -e
  else
    echo "no HorseGame pid for sample/spindump" >"$dest/sample.err"
  fi

  # Simulator DiagnosticReports (.ips / .crash)
  local diag_roots=(
    "$HOME/Library/Logs/DiagnosticReports"
    "$HOME/Library/Developer/CoreSimulator/Devices/$UDID/data/Library/Logs/DiagnosticReports"
  )
  for root in "${diag_roots[@]}"; do
    if [ -d "$root" ]; then
      find "$root" -type f \( -name '*HorseGame*' -o -name '*ahorsechapter*' \) -mmin -30 -print 2>/dev/null \
        | while read -r f; do
            cp -f "$f" "$dest/" 2>/dev/null || true
          done
    fi
  done

  echo "crash artifacts:" >&2
  ls -la "$dest" >&2 || true
}

# Path to the app's Caches dir (where SimReadyMarker writes).
app_caches_dir() {
  local data
  data="$(xcrun simctl get_app_container "$UDID" "$BUNDLE_ID" data 2>/dev/null || true)"
  if [ -n "$data" ] && [ -d "$data/Library/Caches" ]; then
    echo "$data/Library/Caches"
  fi
}

# Only accept a real rendered-frame marker file.
wait_for_ready() {
  local scene="$1"
  local marker="sim-ready-$scene"
  local deadline=$((SECONDS + READY_TIMEOUT_SEC))
  local caches=""
  echo "==> Waiting for real $marker from rendered frame (timeout ${READY_TIMEOUT_SEC}s)"
  while [ "$SECONDS" -lt "$deadline" ]; do
    if ! app_is_running; then
      echo "HorseGame is not running while waiting for $scene" >&2
      collect_crash_artifacts "$scene" "exited-during-ready-wait"
      return 1
    fi
    if [ -z "$caches" ]; then
      caches="$(app_caches_dir || true)"
    fi
    if [ -n "$caches" ] && [ -f "$caches/$marker" ]; then
      echo "ready marker found: $caches/$marker"
      return 0
    fi
    sleep 1
  done
  echo "timeout waiting for ready marker $marker (no rendered-frame mark)" >&2
  collect_crash_artifacts "$scene" "ready-timeout-no-rendered-frame"
  return 1
}

wait_for_densify_done() {
  local scene="$1"
  local densify_off="$2"
  local marker="sim-densify-done-any"
  local ranch100="sim-densify-ranch-100.txt"
  local t0=$SECONDS
  local deadline=$((SECONDS + DENSIFY_TIMEOUT_SEC))
  local caches=""
  if [ "$densify_off" = "1" ]; then
    echo "==> DensifyOff — densify idle marker expected immediately"
  elif [ "$scene" = "ranch" ]; then
    echo "==> Waiting for ranch stream 100% ($ranch100, timeout ${DENSIFY_TIMEOUT_SEC}s) — not first-look"
  else
    echo "==> Waiting for densify complete ($marker, timeout ${DENSIFY_TIMEOUT_SEC}s)"
  fi
  local last_progress_echo=0
  while [ "$SECONDS" -lt "$deadline" ]; do
    if ! app_is_running; then
      echo "HorseGame exited while waiting for densify ($scene) after $((SECONDS - t0))s" >&2
      return 1
    fi
    if [ -z "$caches" ]; then
      caches="$(app_caches_dir || true)"
    fi
    if [ "$scene" = "ranch" ] && [ "$densify_off" != "1" ]; then
      if [ -n "$caches" ] && [ -f "$caches/$ranch100" ]; then
        echo "ranch stream 100% after $((SECONDS - t0))s:"
        cat "$caches/$ranch100"
        cp -f "$caches/$ranch100" "$OUT/ranch-densify-100.txt" 2>/dev/null || true
        if [ -f "$caches/sim-densify-progress.log" ]; then
          echo "==> densify progress log (rate=):"
          tail -n 40 "$caches/sim-densify-progress.log"
          cp -f "$caches/sim-densify-progress.log" "$OUT/ranch-densify-progress.log" 2>/dev/null || true
        fi
        return 0
      fi
      # Emit progress every 15s so stalls are measurable in CI even before 100%.
      if [ -n "$caches" ] && [ -f "$caches/sim-densify-progress.log" ]; then
        local elapsed=$((SECONDS - t0))
        if [ $((elapsed - last_progress_echo)) -ge 15 ]; then
          echo "==> densify progress @ ${elapsed}s (tail):"
          tail -n 8 "$caches/sim-densify-progress.log" || true
          last_progress_echo=$elapsed
        fi
      fi
    elif [ -n "$caches" ] && [ -f "$caches/$marker" ]; then
      echo "densify done marker found after $((SECONDS - t0))s: $caches/$marker"
      return 0
    fi
    # Worldmap densify is synchronous — ready frame is enough.
    if [ "$scene" = "worldmap" ]; then
      echo "worldmap: skip densify-stream wait (sync apply)"
      return 0
    fi
    sleep 1
  done
  local waited=$((SECONDS - t0))
  echo "timeout waiting for densify done ($scene) after ${waited}s (limit ${DENSIFY_TIMEOUT_SEC}s) — measured stream duration; screenshotting anyway" >&2
  if [ -n "$caches" ]; then
    echo "caches densify files:" >&2
    ls -la "$caches"/sim-densify-* 2>/dev/null >&2 || true
    if [ -f "$caches/$ranch100" ]; then
      cat "$caches/$ranch100" >&2 || true
    fi
    if [ -f "$caches/sim-densify-progress.log" ]; then
      echo "==> densify progress log on timeout (rate=):" >&2
      cat "$caches/sim-densify-progress.log" >&2 || true
      cp -f "$caches/sim-densify-progress.log" "$OUT/${scene}-densify-progress.log" 2>/dev/null || true
    fi
  fi
  # Scrape unified log for densify lines if marker never landed.
  set +e
  xcrun simctl spawn "$UDID" log show --predicate 'eventMessage CONTAINS "[densify]"' --last 5m --style compact \
    2>/dev/null | tee "$OUT/${scene}-densify-100.ulog.txt" | tail -n 40 >&2 || true
  set -e
  return 0
}

# Launch with a hard deadline. On timeout: sample/spindump the hung app FIRST,
# then SIGKILL the simctl process group. Killing first hides the freeze and
# can leave crash artifacts empty (c34a path sampled only after kill).
simctl_launch_deadline() {
  local secs="$1"
  local out_stem="$2"
  shift 2
  # Own process group so we can kill simctl + children without touching the app
  # (simulator daemon owns the app process).
  perl -e 'setpgrp(0,0); exec @ARGV' "$@" &
  local lpid=$!
  local i=0
  while kill -0 "$lpid" 2>/dev/null; do
    if [ "$i" -ge "$secs" ]; then
      echo "simctl launch deadline ${secs}s — sample/spindump BEFORE kill ($out_stem)" >&2
      collect_crash_artifacts "$out_stem" "launch-timeout-before-kill"
      # Kill simctl's process group only — app should still be alive for the dump above.
      kill -KILL -"$lpid" 2>/dev/null || kill -KILL "$lpid" 2>/dev/null || true
      wait "$lpid" 2>/dev/null || true
      return 142
    fi
    sleep 1
    i=$((i + 1))
  done
  wait "$lpid"
  return $?
}

# densify_off=0|1  out_stem=opening|ranch|...  extra launch args follow
capture() {
  local scene="$1"
  local densify_off="${2:-0}"
  local out_stem="${3:-$scene}"
  shift 3 || true
  local extra_args=("$@")
  local png="$OUT/${out_stem}.png"
  local launch_cmd=(xcrun simctl launch "$UDID" "$BUNDLE_ID" -StartScene "$scene")
  if [ "$densify_off" = "1" ]; then
    launch_cmd+=(-DensifyOff)
  fi
  if [ "${#extra_args[@]}" -gt 0 ]; then
    launch_cmd+=("${extra_args[@]}")
  fi
  echo "==> Launch ${launch_cmd[*]} → $png"
  xcrun simctl terminate "$UDID" "$BUNDLE_ID" 2>/dev/null || true
  # Clear prior ready markers in the data container if present.
  local caches
  caches="$(app_caches_dir || true)"
  if [ -n "$caches" ]; then
    rm -f "$caches"/sim-ready-* "$caches"/sim-densify-done-* "$caches"/sim-densify-ranch-* "$caches"/sim-diag-log.txt 2>/dev/null || true
  fi

  # simctl launch can block until UIApplication finishes launching. Heavy/frozen
  # main-thread work hangs here — hard-deadline; sample BEFORE kill.
  local launch_rc
  echo "==> simctl launch (hard deadline ${LAUNCH_TIMEOUT_SEC}s)"
  set +e
  simctl_launch_deadline "$LAUNCH_TIMEOUT_SEC" "$out_stem" "${launch_cmd[@]}"
  launch_rc=$?
  set -e
  echo "simctl launch rc=$launch_rc"

  local launch_timed_out=0
  if [ "$launch_rc" -eq 124 ] || [ "$launch_rc" -eq 142 ] || [ "$launch_rc" -eq 143 ]; then
    launch_timed_out=1
    echo "simctl launch timed out after ${LAUNCH_TIMEOUT_SEC}s (rc=$launch_rc) — hang dump already taken before kill"
  elif [ "$launch_rc" -ne 0 ]; then
    echo "simctl launch failed rc=$launch_rc" >&2
    collect_crash_artifacts "$out_stem" "launch-failed-rc-$launch_rc"
    exit 1
  fi

  sleep 2
  if ! app_is_running; then
    echo "HorseGame exited immediately after launch ($out_stem)" >&2
    collect_crash_artifacts "$out_stem" "exited-immediately"
    exit 1
  fi

  if [ "$launch_timed_out" -eq 1 ]; then
    # Already dumped before kill. Still require a real rendered-frame ready marker.
    echo "launch handshake timed out; waiting for ready marker anyway ($out_stem)"
  fi

  if ! wait_for_ready "$scene"; then
    echo "ready wait failed for $scene — requiring rendered-frame marker" >&2
    # Best-effort preview screenshot at OUT root too (artifact may still upload).
    xcrun simctl io "$UDID" screenshot "$png" 2>/dev/null || true
    exit 1
  fi

  if ! app_is_running; then
    echo "HorseGame died after ready marker ($out_stem)" >&2
    collect_crash_artifacts "$out_stem" "died-after-ready"
    exit 1
  fi

  # Ranch/opening: wait until Soft/washer densify finishes before the "normal" shot.
  if [ "$scene" = "ranch" ] || [ "$scene" = "opening" ]; then
    wait_for_densify_done "$scene" "$densify_off" || true
  fi

  case "$scene" in
    # After ranch stream 100%, give overlay forceIdle + deferred grass a beat to settle.
    ranch) sleep 4 ;;
    worldmap) sleep 1 ;;
    *) sleep 2 ;;
  esac

  if ! app_is_running; then
    echo "HorseGame not running before screenshot ($out_stem)" >&2
    collect_crash_artifacts "$out_stem" "died-before-screenshot"
    exit 1
  fi

  echo "==> Screenshot $png"
  xcrun simctl io "$UDID" screenshot "$png"
  if [ ! -s "$png" ]; then
    echo "empty screenshot $png" >&2
    collect_crash_artifacts "$out_stem" "empty-screenshot"
    exit 1
  fi
  ls -la "$png"

  # Pull sim-diag material/light dump to stdout + OUT for the artifact.
  caches="$(app_caches_dir || true)"
  if [ -n "$caches" ] && [ -f "$caches/sim-diag-log.txt" ]; then
    echo "==> sim-diag log for $out_stem"
    cat "$caches/sim-diag-log.txt"
    cp -f "$caches/sim-diag-log.txt" "$OUT/${out_stem}.sim-diag.txt" 2>/dev/null || true
  fi
  # Also scrape unified log for [sim-diag] lines (stdout path when file missing).
  set +e
  xcrun simctl spawn "$UDID" log show --predicate 'eventMessage CONTAINS "[sim-diag]"' --last 90s --style compact \
    2>/dev/null | tail -n 80 | tee "$OUT/${out_stem}.sim-diag.ulog.txt" || true
  set -e

  if ! app_is_running; then
    echo "HorseGame died right after screenshot ($out_stem)" >&2
    collect_crash_artifacts "$out_stem" "died-after-screenshot"
    exit 1
  fi
}

# SIM_CAPTURE_MATRIX=1 — root-cause isolation matrix (DensifyOff to fit 15m).
# Default — normal + DensifyOff dual capture.
if [ "${SIM_CAPTURE_MATRIX:-0}" = "1" ]; then
  echo "==> SIM_CAPTURE_MATRIX — ranch/opening diagnostic variants"
  # Baselines (already known broken; DensifyOff)
  capture opening 1 opening-densifyoff
  capture ranch 1 ranch-densifyoff
  # Ranch isolations
  capture ranch 1 ranch-diag-grassoff -SimDiagBaseGrassOff
  capture ranch 1 ranch-diag-ridercapsule -SimDiagRiderCapsule
  capture ranch 1 ranch-diag-riderblinn -SimDiagRiderBlinn
  # Opening isolations
  capture opening 1 opening-diag-noibl -SimDiagOpeningNoIBL
  capture opening 1 opening-diag-dimlights -SimDiagOpeningDimLights
  capture opening 1 opening-diag-nohdr -SimDiagOpeningNoHDR
  capture opening 1 opening-diag-nobg -SimDiagOpeningNoBackground
else
  # Normal (densify on) — ranch waits for densify complete.
  capture opening 0 opening
  capture ranch 0 ranch
  capture worldmap 0 worldmap
  # Isolation (densify off) — same scenes for A/B.
  capture opening 1 opening-densifyoff
  capture ranch 1 ranch-densifyoff
  capture worldmap 1 worldmap-densifyoff
fi

ls -la "$OUT"
echo "SIM_SCREENSHOTS_OK out=$OUT"
