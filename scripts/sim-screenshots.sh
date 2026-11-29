#!/usr/bin/env bash
# Build HorseGame for iphonesimulator, launch with -StartScene, capture PNGs.
# Usage: scripts/sim-screenshots.sh [out_dir]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

PROJECT="HorseGame.xcodeproj"
SCHEME="HorseGame"
BUNDLE_ID="com.timberwilde.horse_game"
CONFIG="Debug"
DERIVED="$ROOT/build/sim-preview-DerivedData"
OUT="${1:-$ROOT/releases/sim-preview}"
DEVICE_NAME="${SIM_DEVICE_NAME:-iPhone 16}"
OS_FILTER="${SIM_OS_FILTER:-iOS26}"

mkdir -p "$DERIVED" "$OUT"

echo "==> Selecting Xcode 26 if present"
for c in /Applications/Xcode_26.3.app /Applications/Xcode_26.2.app /Applications/Xcode_26.1.1.app /Applications/Xcode_26.0.1.app; do
  if [ -d "$c" ]; then
    sudo xcode-select -s "$c" || true
    break
  fi
done
xcodebuild -version

echo "==> Resolving simulator"
# Prefer booted; else find iPhone 16 on latest iOS 26 runtime
UDID="$(xcrun simctl list devices booted -j | python3 -c '
import json,sys
d=json.load(sys.stdin)
for runtime,devs in d.get("devices",{}).items():
  for dev in devs:
    if dev.get("state")=="Booted" and "iPhone" in dev.get("name",""):
      print(dev["udid"]); raise SystemExit
')"
if [ -z "${UDID:-}" ]; then
  UDID="$(xcrun simctl list devices available -j | python3 -c '
import json,sys,os
want=os.environ.get("DEVICE_NAME","iPhone 16")
d=json.load(sys.stdin)
# Prefer iOS 26 runtimes
cands=[]
for runtime,devs in d.get("devices",{}).items():
  for dev in devs:
    if not dev.get("isAvailable", True): continue
    if dev.get("name")==want or (want in dev.get("name","") and "iPhone" in dev.get("name","")):
      cands.append((runtime, dev["udid"], dev["name"]))
# sort: iOS26 first
cands.sort(key=lambda x: (0 if "26" in x[0] else 1, x[2]))
if not cands:
  # any iPhone
  for runtime,devs in d.get("devices",{}).items():
    for dev in devs:
      if dev.get("isAvailable", True) and "iPhone" in dev.get("name",""):
        print(dev["udid"]); raise SystemExit
  raise SystemExit("no iPhone simulator available")
print(cands[0][1])
')"
  echo "Booting $UDID ($DEVICE_NAME)"
  xcrun simctl boot "$UDID" || true
  xcrun simctl bootstatus "$UDID" -b
fi
echo "Using simulator $UDID"
export SIMCTL_CHILD_DYLD_ROOT_PATH="${SIMCTL_CHILD_DYLD_ROOT_PATH:-}"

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
  # Ranch / densify needs longer to settle; opening/map shorter.
  case "$scene" in
    ranch) sleep 25 ;;
    worldmap) sleep 12 ;;
    *) sleep 8 ;;
  esac
  echo "==> Screenshot $png"
  xcrun simctl io "$UDID" screenshot "$png"
  # Map CI name worldmap.png (already)
  if [ ! -s "$png" ]; then
    echo "empty screenshot $png" >&2
    exit 1
  fi
  ls -la "$png"
}

capture opening
capture ranch
# Launch arg is worldmap; file worldmap.png
capture worldmap

# Normalize ranch filename already ranch.png; opening.png; worldmap.png
ls -la "$OUT"
echo "SIM_SCREENSHOTS_OK out=$OUT"
