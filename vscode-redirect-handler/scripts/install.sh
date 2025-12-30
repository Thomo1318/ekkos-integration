#!/bin/bash
set -e

APP_NAME="VSCodeRedirect"
DIST_DIR="../dist"
APP_PATH="$DIST_DIR/$APP_NAME.app"
INSTALL_DIR="$HOME/Applications"
INSTALLED_APP="$INSTALL_DIR/$APP_NAME.app"

echo "Installing $APP_NAME to $INSTALL_DIR..."

# Create ~/Applications if it doesn't exist
mkdir -p "$INSTALL_DIR"

# Copy app (remove old version if exists)
rm -rf "$INSTALLED_APP"
cp -R "$APP_PATH" "$INSTALL_DIR/"

echo "Registering with LaunchServices..."
# Force registration with lsregister
/System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/LaunchServices.framework/Versions/A/Support/lsregister -f "$INSTALLED_APP"

# Set as default handler for vscode schema using duti (if available)
if command -v duti &> /dev/null; then
    echo "Setting as default handler for vscode://..."
    duti -s com.devantigravity.vscoderedirect vscode
else
    echo "⚠️ 'duti' is not installed. You may need to manually select the app properly if it doesn't work automatically."
fi

echo "✅ Installation Complete."
