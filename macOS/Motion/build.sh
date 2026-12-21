#!/bin/bash
# Run on macOS with the Xcode command line tools.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
tmp=$(mktemp -d "$PWD/build/work.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
dir="$tmp/Glide Pearl for macOS"
app="$dir/Glide Pearl Motion.app"
exe="$app/Contents/MacOS/GlidePearlMotion"
resources="$app/Contents/Resources"
icons="$tmp/GlidePearl.iconset"
mkdir -p "$app/Contents/MacOS" "$resources" "$icons"

plutil -lint Motion/Info.plist Theme/Glide-Pearl.cape
xcrun clang -std=c11 -Wall -Wextra -O2 Motion/test.c -o "$tmp/test"
"$tmp/test"
xcrun clang -O2 -mmacosx-version-min=12.0 -arch arm64 -arch x86_64 \
    -fobjc-arc -Wall -Wextra -Wno-unused-parameter Motion/main.m -framework Cocoa -o "$exe"
lipo "$exe" -verify_arch x86_64 arm64
lipo "$exe" -archs
for size in 16 32 128 256 512; do
    name="$icons/icon_${size}x${size}"
    sips -z "$size" "$size" Motion/Icon.png --out "$name.png" >/dev/null
    sips -z "$((size*2))" "$((size*2))" Motion/Icon.png --out "$name@2x.png" >/dev/null
done
iconutil -c icns "$icons" -o "$resources/GlidePearl.icns"
cp Motion/Info.plist "$app/Contents/"
cp Theme/Glide-Pearl.cape ../LICENSE "$resources/"
cp Theme/Glide-Pearl.cape README.md "$dir/"
cp ../LICENSE "$dir/LICENSE.txt"
python3 ../tools/package.py browser "$dir"
codesign --force --sign - --timestamp=none "$app"
codesign --verify --strict --verbose=2 "$app"

archive=Glide-Pearl-Mac-1.0.0.zip
ditto -c -k --keepParent --norsrc "$dir" "$tmp/$archive"
unzip -tq "$tmp/$archive"
mv "$tmp/$archive" build/
cp Theme/Glide-Pearl.cape build/
(cd build && shasum -a 256 "$archive" Glide-Pearl.cape > SHA256SUMS.txt && shasum -a 256 -c SHA256SUMS.txt)
cat build/SHA256SUMS.txt
echo "Built $PWD/build/$archive"
