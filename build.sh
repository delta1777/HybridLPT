#!/bin/bash
set -euo pipefail
echo '28beddb7e17dd46ebbf6a900942fc6ea9f42c4dda12148761c67cbce5d54da31  PlantsVsZombies.dll' | shasum -a 256 -c -
base=https://github.com/godotengine/godot-builds/releases/download/4.8-stable/Godot_v4.8-stable_mono
mkdir -p out
OUT="$PWD/out"
T="$HOME/Library/Application Support/Godot/export_templates/4.8.stable.mono"
mkdir -p "$T"
cd "$RUNNER_TEMP"
curl -fLsS --retry 3 "${base}_macos.arm64.zip" -o editor.zip
curl -fLsS --retry 3 "${base}_export_templates.tpz" -o templates.zip
echo '71418f020fb7e90fdf87c8ff5c2dc9c260b650bde52fada4ba55d191cb9e6f22  editor.zip' | shasum -a 256 -c -
echo 'f2c760514f465d963bd50a213e3f13c8eac1dd225cd2ed1985f854e80ff79cfd  templates.zip' | shasum -a 256 -c -
ditto -x -k editor.zip .
unzip -jo templates.zip 'templates/ios.zip' -d "$T"
G=$(find "$PWD" -path '*/Contents/MacOS/Godot' -type f -print -quit)
test -x "$G"
cd "$GITHUB_WORKSPACE"
xcodebuild -version
dotnet --version
"$G" --version
"$G" --headless --path project --import
"$G" --headless --path project --verbose --export-release iOS "$OUT/Hybrid.ipa"
xcodebuild -quiet -project "$OUT/Hybrid.xcodeproj" -scheme Hybrid -configuration Release \
  -destination 'generic/platform=iOS' -derivedDataPath "$OUT/Derived" \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" DEVELOPMENT_TEAM="" build
cd "$OUT"
APP="$OUT/Derived/Build/Products/Release-iphoneos/Hybrid.app"
LIB="$APP/Frameworks/PlantsVsZombies.framework/PlantsVsZombies"
xcrun lipo "$LIB" -verify_arch arm64
xcrun nm -gU "$LIB" > symbols.txt
grep -q godotsharp_game_main_init symbols.txt
test -s "$APP/Hybrid.pck"
mkdir Payload
ditto "$APP" Payload/Hybrid.app
/usr/bin/zip -qry Native.zip Payload

