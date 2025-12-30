# ekkos-connect Extension Fixes

**File**: `src/extension.ts` (based on analysis of `out/extension.js`)

## 1. Auth Redirect Issue (`vscode://` vs `antigravity://`)

**Location**: Function `detectCurrentIDE()` and `startAuth()`

### Problem
The extension determines the OAuth callback scheme by checking `vscode.env.appName`. It explicitly checks for 'windsurf', 'cursor', and 'claude', but falls back to 'vscode' for everything else. This causes Antigravity to be treated as standard VS Code, using the `vscode://` scheme which macOS routes to the wrong app.

### Fix
Add detection for Antigravity in `detectCurrentIDE` and map it to the correct scheme in `startAuth`.

#### Code Change 1: `detectCurrentIDE`
```typescript
function detectCurrentIDE() {
    const appName = vscode.env.appName?.toLowerCase() || '';
    
    // [ADD THIS]
    if (appName.includes('antigravity')) {
        return 'antigravity';
    }

    if (appName.includes('windsurf') || appName.includes('codeium')) {
        return 'windsurf';
    }
    // ... existing logic ...
}
```

#### Code Change 2: `startAuth`
```typescript
async function startAuth(context: vscode.ExtensionContext, selectedIde?: string) {
    // ...
    const ideSchemeMap: Record<string, string> = {
        'cursor': 'cursor',
        'windsurf': 'windsurf',
        'claude-code': vscode.env.uriScheme || 'claude',
        'antigravity': 'antigravity', // [ADD THIS]
        'vscode': 'vscode',
        'unknown': vscode.env.uriScheme || 'vscode'
    };
    // ...
}
```

---

## 2. Directive Creation Trust Issue

**Location**: New Command Implementation (e.g., `src/commands.ts` or `src/extension.ts`)

### Problem
The `ekkOS_Directive` MCP tool is blocked by the server ("Source 'unknown'"). The extension currently relies on the user configuring rules manually in `.cursor/rules` or similar, but doesn't offer a UI for creating server-side directives via the API.

### Fix
Implement a new command `ekkos.createDirective` that uses the user's API key to call the REST endpoint, bypassing the untrusted MCP channel.

#### Code Proposal
```typescript
// Register command in activate()
context.subscriptions.push(vscode.commands.registerCommand('ekkos.createDirective', async () => {
    const type = await vscode.window.showQuickPick(['MUST', 'NEVER', 'PREFER', 'AVOID'], { placeHolder: 'Select directive type' });
    if (!type) return;

    const rule = await vscode.window.showInputBox({ placeHolder: 'Enter the rule (e.g., "Always use TypeScript")' });
    if (!rule) return;

    const config = loadConfig(); // Helper to get apiKey
    
    // Call the API endpoint we discovered
    const response = await fetch(`${getMcpApiUrl()}/api/v1/memory/directives`, {
        method: 'POST',
        headers: {
            'Authorization': `Bearer ${config.apiKey}`,
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            type,
            rule,
            priority: 50,
            scope: 'global',
            reason: 'Created via VS Code Command'
        })
    });

    if (response.ok) {
        vscode.window.showInformationMessage('Directive created successfully via ekkOS API!');
    } else {
        vscode.window.showErrorMessage('Failed to create directive.');
    }
}));
```
