#!/bin/sh
# Installs the latest QA Browser on a Mac:
#   curl -fsSL https://raw.githubusercontent.com/BekaEn/qa-browser-releases/main/install.sh | sh
# Set QA_BROWSER_DIR to install somewhere other than /Applications.
set -eu

[ "$(uname -s)" = Darwin ] || { echo "This script is for Mac. On Windows use the command in the README." >&2; exit 1; }

# sysctl, not uname -m: a shell running under Rosetta reports x86_64 on an Apple chip
if [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" = 1 ]; then file=QA-Browser-mac-arm64.dmg; else file=QA-Browser-mac-x64.dmg; fi
dest=${QA_BROWSER_DIR:-/Applications}
app="QA Browser.app"

if [ -d "$dest/$app" ] && pgrep -f "$dest/$app/Contents/MacOS/" >/dev/null 2>&1; then
  echo "QA Browser is open. Quit it, then run this again." >&2; exit 1
fi

tmp=$(mktemp -d)
mnt="$tmp/mnt"
trap 'hdiutil detach "$mnt" -quiet 2>/dev/null || true; rm -rf "$tmp"' EXIT

echo "Downloading $file ..."
curl -fL --progress-bar -o "$tmp/$file" "https://github.com/BekaEn/qa-browser-releases/releases/latest/download/$file"

hdiutil attach "$tmp/$file" -nobrowse -readonly -quiet -mountpoint "$mnt"
[ -d "$mnt/$app" ] || { echo "The download does not contain $app." >&2; exit 1; }

# Refuse anything Apple has not notarized for us
spctl -a -t exec "$mnt/$app" || { echo "The app did not pass Apple's check. Nothing was installed." >&2; exit 1; }

mkdir -p "$dest"
rm -rf "$dest/$app.new"
ditto "$mnt/$app" "$dest/$app.new"
rm -rf "$dest/$app"
mv "$dest/$app.new" "$dest/$app"

echo "Installed: $dest/$app"
echo "Open it with:  open \"$dest/$app\""
