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

capture() {
  local scene="$1"
  local png="$OUT/${scene}.png"
  echo "==> Launch -StartScene $scene"
  xcrun simctl terminate "$UDID" "$BUNDLE_ID" 2>/dev/null || true
  xcrun simctl launch "$UDID" "$BUNDLE_ID" -StartScene "$scene"
  case "$scene" in
    ranch) sleep 25 ;;
    worldmap) sleep 12 ;;
    *) sleep 8 ;;
  esac
  echo "==> Screenshot $png"
  xcrun simctl io "$UDID" screenshot "$png"
  if [ ! -s "$png" ]; then
    echo "empty screenshot $png" >&2
    exit 1
  fi
  ls -la "$png"
}

capture opening
capture ranch
capture worldmap

ls -la "$OUT"
echo "SIM_SCREENSHOTS_OK out=$OUT"
