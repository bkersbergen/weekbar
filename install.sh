#!/bin/bash
set -e

LABEL="com.bkersbergen.weekbar"
APP_DEST="$HOME/Applications/WeekBar.app"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"

echo "Building..."
bash "$(dirname "$0")/build.sh"

echo "Installing app to ~/Applications..."
mkdir -p "$HOME/Applications"
rm -rf "$APP_DEST"
cp -R "$(dirname "$0")/build/WeekBar.app" "$APP_DEST"

echo "Installing LaunchAgent..."
cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>$APP_DEST/Contents/MacOS/WeekBar</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
</dict>
</plist>
EOF

# Boot out any existing instance first
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true

launchctl bootstrap "gui/$(id -u)" "$PLIST"

echo ""
echo "Done. WeekBar is now running and will start automatically at login."
echo "To uninstall: bash uninstall.sh"
