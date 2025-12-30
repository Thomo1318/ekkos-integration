# VSCodeRedirect Handler

**Version**: 1.0.0
**Author**: Antigravity Dev Team

A lightweight macOS application designed to intercept `vscode://` URL schemes (commonly used by GitHub OAuth callbacks) and redirect them to `antigravity://`. This solves the authentication flow breakage in the custom Antigravity IDE.

## 📂 Repository Structure

```
vscode-redirect-handler/
├── dist/                   # Compiled Application (Post-compilation)
│   └── VSCodeRedirect.app
├── docs/                   # Documentation
├── scripts/                # Build and Install scripts
│   ├── build.sh
│   └── install.sh
├── src/                    # Source Code
│   └── VSCodeRedirect.applescript
├── CHANGELOG.md
├── HOWTO.md
└── README.md
```

## 🚀 Quick Start

1.  **Build**
    ```bash
    cd scripts
    ./build.sh
    ```

2.  **Install**
    ```bash
    ./install.sh
    ```

3.  **Verify**
    run `open vscode://test` in terminal. It should open Antigravity.

## 🛠️ How It Works
The application is a compiled AppleScript bundle (`.app`) that listens for the `open location` event. It parses the incoming URL, replaces the `vscode` scheme with `antigravity`, and forwards the request to the system, which routes `antigravity://` links to your custom IDE.

## 📋 Requirements
- macOS (tested on Sonoma/Sequoia)
- `duti` (optional, for setting default handler automatically)
