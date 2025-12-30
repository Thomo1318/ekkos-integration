# How-To Guide

This guide covers common tasks for the VSCodeRedirect handler.

## 🔨 Building from Source

1.  Navigate to the `scripts` directory:
    ```bash
    cd scripts
    ```
2.  Run the build script:
    ```bash
    ./build.sh
    ```
    This will compile `src/VSCodeRedirect.applescript` into `dist/VSCodeRedirect.app` and configure the `Info.plist` with necessary URL schemes.

## 📦 Installing

1.  Run the install script:
    ```bash
    ./install.sh
    ```
    This copies the app to `~/Applications/` and registers it with LaunchServices.

## 🐛 Troubleshooting

### "Application gets blocked by macOS"
If you see "App can't be opened because it is from an unidentified developer":
1.  Go to **System Settings > Privacy & Security**.
2.  Scroll down to "Security" section.
3.  Click **Open Anyway** next to the block message.

### "It still opens VS Code"
This means `lsregister` hasn't updated or another app has claimed priority.
1.  Run `duti -x vscode` to see who owns the scheme.
2.  Re-run `./install.sh`.
3.  Manually right-click a `vscode://` link (if possible) or use `duti` to force assignment.

## 📝 Modifying the Logic

1.  Edit `src/VSCodeRedirect.applescript`.
2.  Re-run `./build.sh`.
3.  Re-run `./install.sh`.
