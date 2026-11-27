#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ $# -gt 1 || ( $# -eq 1 && "$1" != --release ) ]]; then
  echo "Usage: $0 [--release]" >&2
  exit 2
fi

identity="${SNOWPLAY_SIGN_IDENTITY:--}"
profile="${SNOWPLAY_NOTARY_PROFILE:-}"
output=dist
check_package=(python3 Scripts/check-package.py)
if [[ "${1:-}" == --release || -n "$profile" ]]; then
  if [[ "$identity" == - || -z "$profile" ]]; then
    echo "A public release requires SNOWPLAY_SIGN_IDENTITY (Developer ID Application) and SNOWPLAY_NOTARY_PROFILE." >&2
    exit 1
  fi
  output=dist/release
  check_package+=(--notarized)
fi

# One download for both Apple Silicon and Intel Macs.
if [[ "${SNOWPLAY_LOCAL_TOOLCHAIN_WORKAROUND:-0}" == 1 ]]; then
  build=(Scripts/local-build.sh)
else
  build=(swift)
fi
# Build each slice separately. This also supports Command Line Tools installations.
for arch in arm64 x86_64; do
  "${build[@]}" build -c release --triple "$arch-apple-macosx13.0" --scratch-path ".build/package-$arch"
done
arm_bin="$("${build[@]}" build -c release --triple arm64-apple-macosx13.0 --scratch-path .build/package-arm64 --show-bin-path)"
intel_bin="$("${build[@]}" build -c release --triple x86_64-apple-macosx13.0 --scratch-path .build/package-x86_64 --show-bin-path)"

# Stage a fresh bundle so removed resources cannot leak into a new release.
mkdir -p "$output"
stage="$(mktemp -d "$PWD/$output/.package.XXXXXX")"
trap 'rm -rf "$stage"' EXIT
app="$stage/SnowPlay.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
lipo -create "$arm_bin/SnowPlay" "$intel_bin/SnowPlay" -output "$app/Contents/MacOS/SnowPlay"
cp Packaging/Info.plist "$app/Contents/Info.plist"
for bundle in "$arm_bin"/SnowPlay_*.bundle; do
  cp -R "$bundle" "$app/Contents/Resources/"
done

sign_options=(--force --sign "$identity")
if [[ "$identity" != - ]]; then
  sign_options+=(--options runtime --timestamp)
fi
codesign "${sign_options[@]}" "$app"
codesign --verify --strict "$app"
lipo "$app/Contents/MacOS/SnowPlay" -verify_arch arm64 x86_64
if [[ -n "$profile" ]]; then
  notary_auth=(--keychain-profile "$profile")
  if [[ -n "${SNOWPLAY_NOTARY_KEYCHAIN:-}" ]]; then
    notary_auth+=(--keychain "$SNOWPLAY_NOTARY_KEYCHAIN")
  fi
  ditto -c -k --keepParent "$app" "$stage/notarize.zip"
  result="$stage/notary-result.json"
  if ! xcrun notarytool submit "$stage/notarize.zip" "${notary_auth[@]}" \
    --wait --timeout 45m --output-format json > "$result"; then
    cat "$result" >&2
    exit 1
  fi
  cat "$result"
  python3 - "$result" <<'PY'
import json
import sys

with open(sys.argv[1]) as result:
    submission = json.load(result)
if submission.get("status") != "Accepted":
    sys.exit("Apple has not accepted this submission. Use notarytool log with the submission ID for details.")
PY
  xcrun stapler staple "$app"
fi
ditto -c -k --keepParent "$app" "$stage/SnowPlay-macOS.zip"
(cd "$stage" && shasum -a 256 SnowPlay-macOS.zip > SHA256SUMS.txt)
"${check_package[@]}" "$stage/SnowPlay-macOS.zip"
rm -rf "$output/SnowPlay.app"
mv "$app" "$output/SnowPlay.app"
mv "$stage/SnowPlay-macOS.zip" "$stage/SHA256SUMS.txt" "$output/"
printf 'Built %s\n' "$PWD/$output/SnowPlay-macOS.zip"
