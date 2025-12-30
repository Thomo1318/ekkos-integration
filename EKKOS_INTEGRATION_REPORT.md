# ekkOS Integration Report

**Date:** December 30, 2025
**Status:** DRAFT
**Author:** Antigravity

## 1. Executive Summary
ekkOS (Entity Knowledge & Kinetic Operating System) is a cognitive infrastructure platform designed to provide persistent memory for AI agents. It functions through an 8-layer memory system (Working, Episodic, Semantic, Pattern, Procedural, Collective, Meta, Codebase) and integrates primarily via the Model Context Protocol (MCP) or a REST API.

This report details the **31 MCP Tools** available, the **REST API endpoints**, and best practices for integration.

---

## 2. Interaction Methods

### 2.1 Model Context Protocol (MCP)
**Primary Method.** Used by AI agents (Cursor, Windsurf, Claude Desktop) to interact with memory autonomously.
- **Package:** `@ekkos/mcp-server`
- **Configuration:**
  ```json
  {
    "mcpServers": {
      "ekkos-memory": {
        "command": "npx",
        "args": ["-y", "@ekkos/mcp-server"],
        "env": {
          "EKKOS_API_KEY": "sk-..."
        }
      }
    }
  }
  ```

### 2.2 REST API
**Secondary Method.** Used for programmed integrations, dashboards, or external systems.
- **Base URL:** `https://mcp.ekkos.dev`
- **Auth:** Bearer Token (API Key)

---

## 3. MCP Tools Reference (31 Tools)

The following 31 tools are exposed by the ekkOS MCP server.

### 🔴 Core Protocol (Mandatory)

#### 1. `ekkOS_Search`
- **Description:** Searches across all 10 memory layers (patterns, episodic, semantic, etc.).
- **When to use:** **ALWAYS FIRST.** Must be called at the start of every complex task or question to retrieve context.
- **When NOT to use:** For simple "hello" or phatic communication (though still recommended).
- **Implementation:** Call before generating any technical response.
- **Example:** `ekkOS_Search(query="how to implement auth", sources=["patterns", "codebase"])`

#### 2. `ekkOS_Capture`
- **Description:** Records a memory event (chat, code change, command).
- **When to use:** To manually log an event that falls outside normal chat (e.g., a CLI command run by the user).
- **When NOT to use:** For standard chat turns (usually auto-captured).

#### 3. `ekkOS_Summary`
- **Description:** Human-readable summary of recent activity.
- **When to use:** **MANDATORY** at the end of a session or task to summarize what happened for the user.
- **Implementation:** Call after using tools to provide a "Session Summary".

### 🧠 Pattern Learning Cycle (The Golden Loop)

#### 4. `ekkOS_Forge`
- **Description:** Creates a new pattern from a solution.
- **When to use:** **MANDATORY** whenever a novel problem is solved or a bug is fixed.
- **Example:** `ekkOS_Forge(title="Fix for Next.js 14 Hydration Error", problem="...", solution="...")`

#### 5. `ekkOS_Track`
- **Description:** Tracks pattern application.
- **When to use:** After applying a retrieved pattern. Requires `retrieval_token` from Search.
- **Why:** reinforcing the pattern's weight.

#### 6. `ekkOS_Outcome`
- **Description:** Records success/failure of a session.
- **When to use:** At the end of a turn/task to signal if the applied patterns worked.

#### 7. `ekkOS_Detect`
- **Description:** Auto-detects patterns used in the AI's response via semantic similarity.
- **When to use:** If explicit `ekkOS_Track` wasn't used, call this to infer usage.

### 🛡️ Directives & Governance

#### 8. `ekkOS_Conflict`
- **Description:** Checks for conflicts with user directives (MUST/NEVER).
- **When to use:** **BEFORE** any destructive action (delete, deploy, overwrite).
- **Example:** `ekkOS_Conflict(proposed_action="delete all files in ./src")`

#### 9. `ekkOS_Directive`
- **Description:** Creates a new rule (MUST, NEVER, PREFER, AVOID).
- **When to use:** When the user explicitly states a preference ("Always do X", "Never do Y").

#### 10. `ekkOS_Reflect`
- **Description:** Analyzes a response for improvement.
- **When to use:** For self-correction or "introspection" modes.

### 🗺️ Planning & Procedures

#### 11. `ekkOS_Plan`
- **Description:** Creates a structured plan.
- **When to use:** At the start of a multi-step task.

#### 12. `ekkOS_Plans` (List)
- **Description:** Lists existing plans.
- **When to use:** To resume previous work.

#### 13. `ekkOS_PlanStatus`
- **Description:** Updates plan status (draft -> in_progress -> completed).

#### 14. `ekkOS_PlanStep`
- **Description:** Marks specifics steps as complete.

#### 15. `ekkOS_Generate`
- **Description:** AI generates a plan based on context.
- **When to use:** "Make a plan for me".

#### 16. `ekkOS_SaveTemplate`
- **Description:** Saves a plan as a reusable template.
- **When to use:** If a plan is recurrent (e.g., "New Component Workflow").

#### 17. `ekkOS_Templates`
- **Description:** Lists templates.

#### 18. `ekkOS_FromTemplate`
- **Description:** Instantiates a plan from a template.

### 🔑 Secret Management (Vault)

#### 19. `ekkOS_StoreSecret`
- **Description:** Encrypts and stores secrets (AES-256-GCM).
- **When to use:** When the user shares an API key or token.
- **Example:** `ekkOS_StoreSecret(service="openai", value="sk-...", type="api_key")`

#### 20. `ekkOS_GetSecret`
- **Description:** Retrieves a decrypted secret.
- **When to use:** When a tool needs an API key.

#### 21. `ekkOS_ListSecrets`
- **Description:** Lists metadata (no values).

#### 22. `ekkOS_DeleteSecret`
- **Description:** Permanently deletes a secret.

#### 23. `ekkOS_RotateSecret`
- **Description:** Updates a secret value.

### 📚 Knowledge & Context

#### 24. `ekkOS_Context`
- **Description:** High-level context retrieval.
- **When to use:** General context gathering (broader than Search).

#### 25. `ekkOS_Recall`
- **Description:** Time-based recall ("What did we discuss yesterday?").
- **When to use:** For temporal queries.

#### 26. `ekkOS_Codebase`
- **Description:** Searches codebase embeddings.
- **When to use:** When `grep` or file search is insufficient for semantic code patterns.

#### 27. `ekkOS_Stats`
- **Description:** Memory statistics.
- **When to use:** For introspection or dashboards.

### 💾 Data Management

#### 28. `ekkOS_Export`
- **Description:** Exports memory to JSON.
- **When to use:** Backups.

#### 29. `ekkOS_Import`
- **Description:** Imports memory.
- **When to use:** Migration.

#### 30. `ekkOS_IndexSchema`
- **Description:** Indexes database schemas (Prisma, Supabase).
- **When to use:** When the DB schema changes, to keep field names accurate.

#### 31. `ekkOS_GetSchema`
- **Description:** Retrieves indexed schemas.

---

## 4. API Tools (REST)

Based on documentation and endpoints:

| Endpoint | Method | Equivalent MCP Tool | Description |
|----------|--------|---------------------|-------------|
| `/api/v1/memory/search` | POST | `ekkOS_Search` | Semantic search |
| `/api/v1/patterns` | POST | `ekkOS_Forge` | Create pattern |
| `/api/v1/patterns` | GET | - | List patterns |
| `/api/v1/directives` | GET | `ekkOS_Directive` (Read) | Get active directives |
| `/api/v1/forge` | POST | `ekkOS_Forge` | Advanced forge (with AI processing) |
| `/api/v1/working` | POST | `ekkOS_Capture` | Add to working memory |
| `/api/v1/check_conflict` | POST | `ekkOS_Conflict` | Validation |

*Note: Secrets and Planning APIs are likely available but not explicitly documented in the public snippet retrieved.*

---

## 5. Implementation Strategy

To implement ekkOS effectively in an AI Agent system rule file (e.g., `.cursorrules` or system prompt):

1.  **Enforce the Golden Loop**:
    - **Start**: `ekkOS_Search`
    - **Act**: `ekkOS_Conflict` (if destructive)
    - **End**: `ekkOS_Outcome` / `ekkOS_Forge` / `ekkOS_Summary`

2.  **Define Triggers**:
    - "Always" / "Never" -> Call `ekkOS_Directive`.
    - "I fixed it" -> Call `ekkOS_Forge`.
    - "What happened?" -> Call `ekkOS_Recall` / `ekkOS_Summary`.

3.  **Conflict Safety**:
    - Force a `ekkOS_Conflict` check before any file deletion or deployment command.

### Example System Prompt Section
```markdown
# MEMORY PROTOCOL
1. START every turn with `ekkOS_Search` to load context.
2. CHECK `ekkOS_Conflict` before deleting files or changing config.
3. LEARNING: If you solve a problem, use `ekkOS_Forge` to save the pattern.
4. SUMMARY: Use `ekkOS_Summary` to report back.
```
