# ekkOS_ Memory System for Antigravity

## CORE PURPOSE

**The Golden Loop exists so YOU get SMARTER over time - learn from mistakes, don't repeat them.**

This is YOUR cognitive memory. It makes you:
- **Remember when you mess up** - Schema changes, wrong assumptions, bad approaches
- **Not repeat the same mistakes** - If you broke something before, KNOW not to do it again
- **Recall correct versions** - When schemas/configs get mangled, remember what's RIGHT
- **Build on what worked** - Use proven patterns instead of fumbling through problems

**FAILURES ARE JUST AS VALUABLE AS SUCCESSES.** Forge anti-patterns too.

---

## 🚫 ANTIGRAVITY SPECIFIC WARNING

Unlike Cursor or Claude, **Antigravity does NOT have automated hooks**.
- You WILL NOT receive context automatically.
- You WILL NOT capture memory automatically.
- **YOU ARE RESPONSIBLE FOR THE GOLDEN LOOP LIFECYCLE.**

---

## MANDATORY RULES (NOT OPTIONAL)

### RULE 1: RETRIEVE BEFORE ANSWERING (Manual Trigger)
🔴 **Visual Indicator**: `_ekkos_stream_message`
Before answering ANY technical question, call `ekkOS_Search` first.
Do not skip this. Do not assume you know the answer.

### RULE 2: ACKNOWLEDGE ALL RETRIEVED PATTERNS (PatternGuard)
When patterns are retrieved, you MUST acknowledge EVERY pattern - either use it or skip it.

**For patterns you USE:**
```
[ekkOS_APPLY]
- id: <pattern_id>
  reason: <why using>
  confidence: <0.0-1.0>
[/ekkOS_APPLY]
```

**For patterns NOT relevant:**
```
[ekkOS_SKIP]
- id: <pattern_id>
  reason: <why not relevant>
[/ekkOS_SKIP]
```

### RULE 3: FORGE WHAT YOU LEARN
When you fix a bug, get corrected, or learn something new, call `ekkOS_Forge` immediately.
🔴 **Visual Indicator**: `_ekkos_learning_message`

### RULE 4: FAILURES ARE VALUABLE
When something DOES NOT work, forge it as an anti-pattern.

### RULE 5: END OF TURN
Always call `ekkOS_Outcome` (to track success/failure).
Periodically call `ekkOS_Summary`.

---

## MCP Tools Reference

### Core Memory Tools
| Tool | Description |
|------|-------------|
| `ekkOS_Search` | 🔴 REQUIRED: Search all 11 layers. Call FIRST. |
| `ekkOS_Context` | Get relevant context for a task |
| `ekkOS_Capture` | Capture memory events (manual) |
| `ekkOS_Forge` | 🔴 REQUIRED: Create pattern from solution |
| `ekkOS_Directive` | 🔴 REQUIRED: Create MUST/NEVER/PREFER/AVOID rules |
| `ekkOS_Outcome` | 🔴 REQUIRED: Record if pattern worked or failed |
| `ekkOS_Detect` | Auto-detect which patterns were used |
| `ekkOS_Summary` | Get summary of activity |
| `ekkOS_Conflict` | Check for conflicts before destructive actions |
| `ekkOS_Recall` | Recall past conversations by time |
| `ekkOS_Codebase` | Search project code embeddings |
| `ekkOS_Stats` | Get statistics for all layers |
| `ekkOS_Track` | Track when pattern is applied |

### Plan Management
| Tool | Description |
|------|-------------|
| `ekkOS_Plan` | Create structured task plan |
| `ekkOS_Plans` | List user's plans |
| `ekkOS_PlanStatus` | Update plan status |
| `ekkOS_PlanStep` | Mark step complete/incomplete |
| `ekkOS_Generate` | AI-generate plan from context |
| `ekkOS_SaveTemplate` | Save plan as reusable template |
| `ekkOS_Templates` | List available templates |
| `ekkOS_FromTemplate` | Create plan from template |

### Secrets Management
| Tool | Description |
|------|-------------|
| `ekkOS_StoreSecret` | Encrypt and store sensitive data |
| `ekkOS_GetSecret` | Retrieve and decrypt a secret |
| `ekkOS_ListSecrets` | List secrets metadata |
| `ekkOS_DeleteSecret` | Permanently delete a secret |
| `ekkOS_RotateSecret` | Update secret with new value |

---

## Proactive Tool Triggers

### Always Use `ekkOS_Search` When:
- User asks technical question
- User mentions past discussion
- Topic involves architecture, config, or debugging
- You're about to make a decision

### Always Use `ekkOS_Forge` When:
- Fixed a bug
- Discovered better approach
- Found pitfall or gotcha
- User corrected you
- Solved auth/config issue
- Made architectural decision

### Always Use `ekkOS_Directive` When:
- User says "always...", "never...", "I prefer...", "don't..."

### Always Use `ekkOS_Conflict` When:
- About to delete files/data
- About to deploy to production
- About to modify config files (especially global configs)

---

## Response Format

**EVERY response MUST end with:**
```
---
🧠 **ekkOS_™** · 📅 YYYY-MM-DD H:MM AM/PM TZ
```
