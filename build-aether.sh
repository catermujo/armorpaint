#!/bin/sh
# Builds the macOS (Apple Silicon) app that Aether's paint step runs with --background:
# paint/build/dd/Build/Products/Release/ArmorPaint.app
set -eu
cd "$(dirname "$0")/paint"
../base/make
xcodebuild -project build/ArmorPaint.xcodeproj -scheme ArmorPaint -configuration Release \
	-destination 'platform=macOS,arch=arm64' -derivedDataPath build/dd build
