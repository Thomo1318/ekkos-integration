#!/bin/bash
set -e

# Configuration
APP_NAME="VSCodeRedirect"
SRC_SCRIPT="../src/VSCodeRedirect.applescript"
DIST_DIR="../dist"
APP_PATH="$DIST_DIR/$APP_NAME.app"

# Ensure clean state
rm -rf "$APP_PATH"
mkdir -p "$DIST_DIR"

echo "Compiling AppleScript..."
osacompile -o "$APP_PATH" "$SRC_SCRIPT"

echo "Configuring Info.plist..."
PLIST="$APP_PATH/Contents/Info.plist"

# Add URL Scheme registration
# This registers the app as a handler for "vscode://" and sets it to run in background
plutil -insert CFBundleURLTypes -xml '
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>VS Code Redirect Handler</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>vscode</string>
        </array>
    </dict>
</array>' "$PLIST"

plutil -insert LSBackgroundOnly -bool true "$PLIST"
plutil -replace CFBundleIdentifier -string "com.devantigravity.vscoderedirect" "$PLIST"

echo "Build complete: $APP_PATH"
echo "To install, run: ./install.sh"
