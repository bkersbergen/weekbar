#!/bin/bash

LABEL="com.bkersbergen.weekbar"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
APP_DEST="$HOME/Applications/WeekBar.app"

echo "Stopping and removing LaunchAgent..."
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
rm -f "$PLIST"

echo "Removing app..."
rm -rf "$APP_DEST"

echo "Done. WeekBar has been uninstalled."
