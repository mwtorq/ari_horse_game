#!/usr/bin/env bash
# Build an unsigned IPA for SideStore / sideloading (native SpriteKit HorseGame).
# No Apple signing secrets required — codesign is ad-hoc / disabled for device IPA packaging.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

PROJECT="HorseGame.xcodeproj"
SCHEME="HorseGame"
BUNDLE_ID="com.timberwilde.horse_game"
CONFIG="Release"
DERIVED="$ROOT/build/sidestore-DerivedData"
BUILD_DIR="$ROOT/build/sidestore"
RELEASES="$ROOT/releases"
APP_NAME="HorseGame.app"

mkdir -p "$DERIVED" "$BUILD_DIR" "$RELEASES"

echo "==> Building unsigned iphoneos app for SideStore"
xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration "$CONFIG" \
  -destination "generic/platform=iOS" \
  -derivedDataPath "$DERIVED" \
  -archivePath "$BUILD_DIR/HorseGame.xcarchive" \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  PRODUCT_BUNDLE_IDENTIFIER="$BUNDLE_ID" \
  archive

APP_PATH="$BUILD_DIR/HorseGame.xcarchive/Products/Applications/$APP_NAME"
if [[ ! -d "$APP_PATH" ]]; then
  echo "Archive missing app at $APP_PATH" >&2
  find "$BUILD_DIR" -name '*.app' 2>/dev/null | head >&2 || true
  exit 1
fi

# Prefer CFBundleShortVersionString / CFBundleVersion from the built Info.plist.
INFO="$APP_PATH/Info.plist"
VERSION="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$INFO" 2>/dev/null || echo "0.1.0")"
BUILD="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleVersion' "$INFO" 2>/dev/null || echo "1")"
IPA_NAME="horse-game-${VERSION}-${BUILD}-sidestore.ipa"

PAYLOAD="$BUILD_DIR/Payload"
rm -rf "$PAYLOAD"
mkdir -p "$PAYLOAD"
cp -R "$APP_PATH" "$PAYLOAD/"

(
  cd "$BUILD_DIR"
  rm -f "$IPA_NAME"
  zip -qr "$IPA_NAME" Payload
)

cp "$BUILD_DIR/$IPA_NAME" "$RELEASES/$IPA_NAME"

IPA_PATH="$RELEASES/$IPA_NAME"
IPA_BYTES=$(wc -c <"$IPA_PATH" | tr -d ' ')
# Immersive trees ship Models / scnassets and must produce a fat IPA (≥50MB).
# Mainline SpriteKit trees stay thin (~0.3MB); warn only — do not fail those.
HAS_MODELS=0
if [[ -d "$ROOT/HorseGame/Models" ]] || compgen -G "$ROOT/HorseGame/"*.scnassets >/dev/null 2>&1; then
  HAS_MODELS=1
fi
MIN_FAT=${SIDESTORE_MIN_FAT_BYTES:-50000000}

{
  echo "bundle_id=$BUNDLE_ID"
  echo "version=$VERSION"
  echo "build=$BUILD"
  echo "ipa=$IPA_NAME"
  echo "ipa_bytes=$IPA_BYTES"
  echo "has_models=$HAS_MODELS"
  echo "signing=unsigned-sidestore"
  echo "xcode=$(xcodebuild -version 2>/dev/null | tr '\n' ' ')"
  echo "sdk=$(xcrun --sdk iphoneos --show-sdk-version 2>/dev/null || true)"
} > "$RELEASES/ios-build-note.txt"

echo "SideStore IPA ready: $IPA_PATH ($IPA_BYTES bytes, has_models=$HAS_MODELS)"

if (( HAS_MODELS == 1 && IPA_BYTES < MIN_FAT )); then
  echo "FATAL: immersive tree produced thin SideStore IPA ($IPA_BYTES < $MIN_FAT)." >&2
  echo "Refusing to upload a stub that could overwrite Steve's latest playable build." >&2
  exit 3
fi

if (( HAS_MODELS == 0 && IPA_BYTES < MIN_FAT )); then
  echo "NOTE: thin SideStore IPA ($IPA_BYTES bytes) — expected on mainline SpriteKit; do not refresh media/horse-game-latest-sidestore.ipa from this artifact."
fi
