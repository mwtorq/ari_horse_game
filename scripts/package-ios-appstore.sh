#!/usr/bin/env bash
# Archive + export a signed App Store IPA for HorseGame (native SpriteKit).
# Expects signing material already imported into the runner keychain / profiles dir
# (see .github/workflows/build-ios-ipa.yml), matching dog_show_results_app secret flow.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

PROJECT="HorseGame.xcodeproj"
SCHEME="HorseGame"
BUNDLE_ID="com.timberwilde.ahorsechapter"
CONFIG="Release"
DERIVED="$ROOT/build/DerivedData"
ARCHIVE_PATH="$ROOT/build/HorseGame.xcarchive"
EXPORT_DIR="$ROOT/build/export"
RELEASES="$ROOT/releases"
PROFILE_DIR="$HOME/Library/MobileDevice/Provisioning Profiles"
PROFILE_PATH="${PROFILE_PATH:-$PROFILE_DIR/horsegame.mobileprovision}"

mkdir -p "$DERIVED" "$RELEASES" "$EXPORT_DIR"

if [[ ! -f "$PROFILE_PATH" ]]; then
  # Fall back to the only installed profile if the expected name is absent.
  shopt -s nullglob
  candidates=("$PROFILE_DIR"/*.mobileprovision)
  shopt -u nullglob
  if [[ ${#candidates[@]} -eq 0 ]]; then
    echo "No provisioning profile found under $PROFILE_DIR" >&2
    exit 1
  fi
  PROFILE_PATH="${candidates[0]}"
fi

echo "Using provisioning profile: $PROFILE_PATH"

PROFILE_PLIST="$(mktemp)"
security cms -D -i "$PROFILE_PATH" > "$PROFILE_PLIST"
PROFILE_UUID="$(/usr/libexec/PlistBuddy -c 'Print UUID' "$PROFILE_PLIST")"
PROFILE_NAME="$(/usr/libexec/PlistBuddy -c 'Print Name' "$PROFILE_PLIST")"
TEAM_ID="$(/usr/libexec/PlistBuddy -c 'Print TeamIdentifier:0' "$PROFILE_PLIST")"
# application-identifier is TEAMID.bundle.id — skip cleanly if profile is for another app.
APP_ID="$(/usr/libexec/PlistBuddy -c 'Print Entitlements:application-identifier' "$PROFILE_PLIST" 2>/dev/null || true)"
rm -f "$PROFILE_PLIST"
if [[ -n "${APP_ID:-}" && "$APP_ID" != *".$BUNDLE_ID" && "$APP_ID" != "$BUNDLE_ID" ]]; then
  echo "Provisioning profile application-identifier ($APP_ID) does not match bundle id $BUNDLE_ID; skipping App Store export."
  {
    echo "bundle_id=$BUNDLE_ID"
    echo "signing=skipped-profile-bundle-mismatch"
    echo "profile_application_identifier=$APP_ID"
    echo "profile_must_match=$BUNDLE_ID"
    echo "profile=$PROFILE_NAME"
  } > "$RELEASES/ios-appstore-note.txt"
  exit 0
fi

# Prefer Apple Distribution identity from the temporary signing keychain.
IDENTITY="$(security find-identity -v -p codesigning 2>/dev/null | awk -F'\"' '/Apple Distribution|iPhone Distribution/{print $2; exit}')"
if [[ -z "${IDENTITY:-}" ]]; then
  IDENTITY="$(security find-identity -v -p codesigning 2>/dev/null | awk -F'\"' '/\"/{print $2; exit}')"
fi
if [[ -z "${IDENTITY:-}" ]]; then
  echo "No codesigning identity found in keychain." >&2
  exit 1
fi

echo "Team: $TEAM_ID"
echo "Profile name: $PROFILE_NAME ($PROFILE_UUID)"
echo "Identity: $IDENTITY"

EXPORT_OPTIONS="$(mktemp).plist"
cat > "$EXPORT_OPTIONS" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>method</key>
	<string>app-store-connect</string>
	<key>destination</key>
	<string>export</string>
	<key>signingStyle</key>
	<string>manual</string>
	<key>teamID</key>
	<string>${TEAM_ID}</string>
	<key>uploadSymbols</key>
	<true/>
	<key>stripSwiftSymbols</key>
	<true/>
	<key>signingCertificate</key>
	<string>Apple Distribution</string>
	<key>provisioningProfiles</key>
	<dict>
		<key>${BUNDLE_ID}</key>
		<string>${PROFILE_NAME}</string>
	</dict>
</dict>
</plist>
EOF

echo "==> Archiving $SCHEME"
xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration "$CONFIG" \
  -destination "generic/platform=iOS" \
  -archivePath "$ARCHIVE_PATH" \
  -derivedDataPath "$DERIVED" \
  CODE_SIGN_STYLE=Manual \
  DEVELOPMENT_TEAM="$TEAM_ID" \
  CODE_SIGN_IDENTITY="$IDENTITY" \
  PROVISIONING_PROFILE="$PROFILE_UUID" \
  PROVISIONING_PROFILE_SPECIFIER="$PROFILE_NAME" \
  PRODUCT_BUNDLE_IDENTIFIER="$BUNDLE_ID" \
  archive

echo "==> Exporting IPA"
rm -rf "$EXPORT_DIR"
mkdir -p "$EXPORT_DIR"
xcodebuild \
  -exportArchive \
  -archivePath "$ARCHIVE_PATH" \
  -exportPath "$EXPORT_DIR" \
  -exportOptionsPlist "$EXPORT_OPTIONS"

IPA_SRC="$(find "$EXPORT_DIR" -maxdepth 1 -name '*.ipa' | head -n 1)"
if [[ -z "$IPA_SRC" ]]; then
  echo "Export succeeded but no .ipa was produced in $EXPORT_DIR" >&2
  ls -la "$EXPORT_DIR" >&2 || true
  exit 1
fi

VERSION="$(/usr/libexec/PlistBuddy -c 'Print :ApplicationProperties:CFBundleShortVersionString' "$ARCHIVE_PATH/Info.plist" 2>/dev/null || echo "0.1.0")"
BUILD="$(/usr/libexec/PlistBuddy -c 'Print :ApplicationProperties:CFBundleVersion' "$ARCHIVE_PATH/Info.plist" 2>/dev/null || echo "1")"
IPA_NAME="horse-game-${VERSION}-${BUILD}-appstore.ipa"
IPA_DEST="$RELEASES/$IPA_NAME"
cp "$IPA_SRC" "$IPA_DEST"

{
  echo "bundle_id=$BUNDLE_ID"
  echo "version=$VERSION"
  echo "build=$BUILD"
  echo "ipa=$IPA_NAME"
  echo "team_id=$TEAM_ID"
  echo "profile=$PROFILE_NAME"
  echo "identity=$IDENTITY"
  echo "uploaded=0"
} > "$RELEASES/ios-appstore-note.txt"

echo "IPA ready: $IPA_DEST"

if [[ "${UPLOAD_TO_APP_STORE:-0}" == "1" ]]; then
  if [[ -z "${APP_STORE_CONNECT_API_KEY_ID:-}" || -z "${APP_STORE_CONNECT_ISSUER_ID:-}" ]]; then
    echo "UPLOAD_TO_APP_STORE=1 but API key id/issuer missing." >&2
    exit 1
  fi
  echo "==> Uploading IPA to App Store Connect"
  # altool discovers AuthKey_<KEY_ID>.p8 under API_PRIVATE_KEYS_DIR (set by workflow).
  xcrun altool --upload-app \
    --type ios \
    --file "$IPA_DEST" \
    --apiKey "$APP_STORE_CONNECT_API_KEY_ID" \
    --apiIssuer "$APP_STORE_CONNECT_ISSUER_ID"
  sed -i.bak 's/uploaded=0/uploaded=1/' "$RELEASES/ios-appstore-note.txt" || \
    perl -pi -e 's/uploaded=0/uploaded=1/' "$RELEASES/ios-appstore-note.txt"
  rm -f "$RELEASES/ios-appstore-note.txt.bak"
fi

rm -f "$EXPORT_OPTIONS"
echo "Done."
