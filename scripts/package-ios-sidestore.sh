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

{
  echo "bundle_id=$BUNDLE_ID"
  echo "version=$VERSION"
  echo "build=$BUILD"
  echo "ipa=$IPA_NAME"
  echo "signing=unsigned-sidestore"
  echo "xcode=$(xcodebuild -version 2>/dev/null | tr '\n' ' ')"
  echo "sdk=$(xcrun --sdk iphoneos --show-sdk-version 2>/dev/null || true)"
} > "$RELEASES/ios-build-note.txt"

echo "SideStore IPA ready: $RELEASES/$IPA_NAME"
