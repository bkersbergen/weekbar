#!/bin/bash
set -e

APP=WeekBar
BUNDLE="$APP.app"
SRC="$APP"
OUT="build/$BUNDLE/Contents/MacOS"

rm -rf build/"$BUNDLE"
mkdir -p "$OUT"
mkdir -p build/"$BUNDLE"/Contents/Resources

swiftc "$SRC"/main.swift "$SRC"/AppDelegate.swift \
    -framework Cocoa \
    -o "$OUT/$APP"

cp "$SRC"/Info.plist build/"$BUNDLE"/Contents/Info.plist

echo "Built: build/$BUNDLE"
echo "Run with: open build/$BUNDLE"
