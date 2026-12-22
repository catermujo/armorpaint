#!/bin/sh
# Builds the app that Aether's paint step runs with --background:
# macOS (Apple Silicon): paint/build/dd/Build/Products/Release/ArmorPaint.app
# Linux: paint/build/out/ArmorPaint
set -eu
cd "$(dirname "$0")/paint"
if [ "$(uname -s)" = "Darwin" ]; then
	../base/make
	xcodebuild -project build/ArmorPaint.xcodeproj -scheme ArmorPaint -configuration Release \
		-destination 'platform=macOS,arch=arm64' -derivedDataPath build/dd build
else
	../base/make --compile
fi
