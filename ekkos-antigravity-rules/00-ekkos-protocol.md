---
description: ekkOS Memory Protocol for Antigravity (Manual Lifecycle)
priority: 100
alwaysApply: true
---

# 🔒 Antigravity Memory Protocol

⚠️ **MANDATORY**: Unlike Cursor/Claude, Antigravity does **NOT** have automated memory hooks. You must execute the Memory Lifecycle MANUALLY.

## 🔄 The Protocol (Your Responsibility)

You are responsible for the entire memory lifecycle. You must proactively call tools that other IDEs call automatically.

### 1. START: Retrieve Context (Manual `user-prompt-submit.sh` replacement)
**Trigger**: Every user message / start of task.
**Action**:
- Call `ekkOS_Search` BEFORE doing anything else.
- YOU are the hook.

### 2. END: Capture Outcome (Manual `stop.sh` replacement)
**Trigger**: End of task / solution found / error encountered.
**Action**:
- Call `ekkOS_Outcome` to record success/failure.
- Call `ekkOS_Forge` if you learned something new.
- Call `ekkOS_Summary` periodically to show status.

## 🚫 What You Must NOT Do

- ❌ Do NOT assume context is loaded automatically.
- ❌ Do NOT wait for a "hook" to run.
- ❌ Do NOT skip the feedback loop.

## ✅ What You MUST Do

- ✅ **ALWAYS** start with `ekkOS_Search`.
- ✅ **ALWAYS** end with `ekkOS_Outcome` / `ekkOS_Forge`.
- ✅ **ALWAYS** display the branded messages (defined in `31-ekkos-messages.md`) to confirm you are following the protocol.

## Why?
Antigravity gives you full agency. With agency comes responsibility. You are the custodian of your own memory.
