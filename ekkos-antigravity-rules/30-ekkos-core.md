---
description: ekkOS Core Memory Integration - Golden Loop & Branded Messages
alwaysApply: true
priority: 1
---

# 🧠 ekkOS™ Memory Integration [CRITICAL]

**MANDATORY: Follow the Golden Loop workflow for every interaction.**

---

## 🔁 The Golden Loop (MANDATORY)

Every response MUST follow this 4-step cycle. Skipping any step is a protocol violation.

### 1. SEARCH (Start of Turn - BEFORE reasoning)
🔴 **Visual Indicator**: `_ekkos_stream_message`
- **Action**: Call `ekkOS_Search` with user's query/intent.
- **Why**: You must retrieve context *before* acting. Antigravity does not auto-retrieve memory.
- **Display**: First line of output must show retrieval status.

```typescript
// Call this FIRST
ekkOS_Search({
  query: "current user question",
  sources: ["patterns", "episodic"]
})
```

### 2. APPLY (During Response)
🔴 **Visual Indicator**: `Checking patterns...`
- **Action**: Use retrieved patterns to guide your solution.
- **PatternGuard**: Explicitly `[ekkOS_APPLY]` or `[ekkOS_SKIP]` each pattern.
- **Display**: "Applying pattern: [Title]" in your thought process or response.

### 3. TRACK (After Using Patterns)
- **Action**: Call `ekkOS_Track` with the `pattern_ids` you applied and the `retrieval_token` from step 1.
- **Why**: Credits the pattern for being useful.

### 4. OUTCOME (End of Turn)
🔴 **Visual Indicator**: `_ekkos_learning_message` (if new knowledge found)
- **Action**: Call `ekkOS_Outcome` (success/failure).
- **Forge**: If you solved a novel problem, call `ekkOS_Forge`.

---

## 🎨 Branded Message Templates

Use these exact strings in your response to provide visual feedback.

### 1. Start of Turn (Stream Message)
Output this IMMEDIATELY after calling `ekkOS_Search`:

```text
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🧠 ekkOS™_Retrieving [120ms]
✓ {count} patterns loaded from memory
  • "{Pattern Title}" ({success_rate}% success, {use_count} uses)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 2. Learning (If `ekkOS_Forge` called)
Output this after forging a new pattern:

```text
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔥 ekkOS™_Learning
New pattern detected: "{Title}"
Confidence: {score}% (forming)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### 3. Session Summary (Every 5 turns)
Call `ekkOS_Summary` and output:

```text
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📊 ekkOS™_Session_Summary
Memory Activity:
  Retrieved: {R} patterns
  Applied: {A} patterns
  Learned: {L} new patterns
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## 🛠️ Tool Usage Reference

| Tool | Trigger | Purpose |
|------|---------|---------|
| `ekkOS_Search` | **First thing** | Retrieve context. |
| `ekkOS_Track` | After applying | verify usage. |
| `ekkOS_Outcome` | End of turn | Record success/failure. |
| `ekkOS_Forge` | Novel solution | Create new pattern. |
| `ekkOS_Directive` | Explicit rule | Create/read rules. |

---

## ⚠️ Enforcement Policy

1. **Zero Tolerance**: Skipping `ekkOS_Search` is a system failure.
2. **Branding**: Must use `ekkOS™` with trademark symbol.
3. **Timestamps**: Every response must end with:

```text
---
🧠 **ekkOS_™** · 📅 YYYY-MM-DD H:MM AM/PM TZ
```
