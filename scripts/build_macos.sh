#!/bin/bash
# Keep the build tree outside the checkout. The runtime searches parent
# directories for assets, but assets/default.xbe alone is not a full disc.
set -euo pipefail
[[ $# == 1 ]] || { echo "Usage: $0 /path/to/disc.iso" >&2; exit 2; }
iso=$(python3 -I -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$1")
cd "$(dirname "$0")/.."
build="${HR_BUILD_DIR:-$PWD/../hunter-build-arm64}"
dest="${HR_APP_DIR:-$PWD/../Hunter Redeemer}"
mkdir -p "$build" "$dest"
build=$(cd "$build" && pwd -P)
dest=$(cd "$dest" && pwd -P)
case "$dest/" in "$PWD/"*) echo "Choose HR_APP_DIR outside the checkout" >&2; exit 2;; esac
tmp=$(mktemp -d "$build/xbe.XXXXXX")
python3 -I tools/xiso.py "$iso" extract "$tmp" default.xbe
xbe=$(find "$tmp" -type f -iname default.xbe -print -quit)
case "$(shasum -a 1 "$xbe" | cut -d ' ' -f 1)" in
    525a4148a80ade2caceae903883a1822c1518aec) echo "PAL edition" ;;
    2a63ac32ed2343d4e33219b27131685f55dbd92d) echo "US edition" ;;
    *) echo "Unsupported default.xbe" >&2; exit 1 ;;
esac
mkdir -p assets
if [[ -f assets/default.xbe ]] && ! cmp -s "$xbe" assets/default.xbe; then
    echo "Different assets/default.xbe already present. Preserve it and use a separate checkout." >&2
    exit 1
fi
if [[ ! -f assets/default.xbe ]]; then cp "$xbe" assets/default.xbe; fi
unlink "$xbe"
rmdir "$tmp"
cmake -S . -B "$build" -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES=arm64 -DXBE_SYSTEM_SDL3=ON
cmake --build "$build" --target HunterRedeemer --parallel "${HR_JOBS:-6}"
app="$dest/Hunter Redeemer.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp "$build/HunterRedeemer" "$app/Contents/MacOS/"
cp scripts/macos-Info.plist "$app/Contents/Info.plist"
codesign --force --sign - "$app"
printf '%s\n' "$iso" > "$dest/game_path.txt"
if [[ ! -e "$dest/settings.toml" ]]; then
    printf '%s\n' 'display_mode = "windowed"' 'width = 960' 'height = 540' 'share_shaders = false' > "$dest/settings.toml"
fi
echo "$app"
