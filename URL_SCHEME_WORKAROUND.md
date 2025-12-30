# Workaround: GitHub Auth Redirect for Antigravity

**Problem**: The custom Antigravity IDE uses the `antigravity://` URI scheme, but the ekkOS extension's GitHub OAuth flow redirects to `vscode://`. On macOS, this launches standard VS Code instead of Antigravity, breaking the authentication loop.

**Solution**: A compiled AppleScript application (`VSCodeRedirect.app`) registered as the default handler for `vscode://`.

---

## 1. The Script (AppleScript)
We utilized the `on open location` handler which is available to AppleScript applets. Shell scripts inside `.app` bundles often fail to receive the URL argument correctly on macOS.

```applescript
on open location this_url
    log "Received URL: " & this_url
    
    -- Check if it is a vscode URL
    if this_url starts with "vscode://" then
        -- Replace scheme with antigravity://
        set new_url to "antigravity://" & text 10 of this_url
        
        log "Redirecting to: " & new_url
        
        -- Open with system default for antigravity:// (which is Antigravity)
        do shell script "open \"" & new_url & "\""
    else
        -- Pass through verification
        display dialog "Received non-vscode URL: " & this_url
    end if
end open location
```

## 2. Compilation
The script was compiled using `osacompile` to create a proper macOS Bundle Structure.

```bash
osacompile -o /Users/admin/Applications/VSCodeRedirect.app /tmp/VSCodeRedirect.applescript
```

## 3. Info.plist Configuration
The `Info.plist` had to be modified to:
1.  Register support for the `vscode` URL scheme.
2.  Set `LSBackgroundOnly` to `1` (true) so the app runs silently without a dock icon.

## 4. Registration
We used `duti` and `lsregister` to force macOS to recognize our new app as the owner of the scheme.

```bash
# Register with LaunchServices
/System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/LaunchServices.framework/Versions/A/Support/lsregister -f /Users/admin/Applications/VSCodeRedirect.app

# Set as default handler
duti -s com.user.VSCodeRedirect vscode
```

## 5. Verification
To test if it works, run:
```bash
open vscode://test/callback
```
This should launch Antigravity (if the URL was valid) or at least switch focus to it, rather than opening VS Code.
