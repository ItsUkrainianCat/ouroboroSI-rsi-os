# PROTOCOLS_AND_INTEROP.md — Late-2026 Agent Protocol Stack

| Layer | Adopted Standard | Spec / Status (Late 2026) | Transport & Auth | Role in `ouroboros-rsi-os` |
| :--- | :--- | :--- | :--- | :--- |
| **Agent -> Tool / Data** | **MCP** (Model Context Protocol) | **Spec `2026-07-28` (Stateless)**; AAIF / Linux Foundation (donated Dec 2025) | JSON-RPC 2.0; `stdio` or Streamable HTTP; OAuth 2.1; Tasks extension | Exposes `context-mode`, `obsidian-brain`, `fact-engine`, `REA-RE`, hardware nodes. **No sticky sessions** — self-contained auth per call. |
| **Agent -> Agent** | **A2A** (Agent2Agent) | **v1.0 stable** (shipped Mar 12, 2026; LF announcement Apr 2026); AAIF / LF (Aug 2026) | JSON-RPC, gRPC, HTTP+JSON; Agent Cards at well-known URI; SSE/push | Swarm delegation between independent planners, provers, reviewers, and `ruvn` pipeline stages. |
| **Agent -> Human UI** | **AG-UI** | Open-source streaming standard | Event stream | Streams progress, live diffs, and `Ask First` approval cards to Eww, TUI, Web console, and Galaxy S24. |
| **Discovery & Identity** | **AGNTCY** (`@metaharness/agntcy`) | Linux Foundation project | W3C DID + verifiable-credential badges, OASF | Signed agent identities embedded in ADR-011 witness manifests. |
| **Commerce (Opt-In)** | **AP2 / UCP** | Disabled by default | Payment mandates | Enable ONLY if future task explicitly authorizes purchasing/API top-ups. |
| **RETIRED — DO NOT USE** | **IBM ACP** | **Merged into A2A (Aug 2025)** | N/A | **Banned** for new code; migrate legacy specs via A2A REST binding. |

## Security Rule for MCP & A2A
The MCP specification explicitly warns that **tool annotations are untrusted by default** and requires user consent before sensitive tool calls. Every MCP and A2A hop routes through one unified gateway enforcing: explicit allow-list + version pin, per-agent least-privilege identity, user-identity pass-through, timeouts, and immutable receipt logging.

## Swarm Orchestration: `OpenBot` + `AI-Scientist-v2` Bug-Fix Wrapper
- `OpenBot` (`openbot-hub/openbot`) manages FIFO queues, isolated per-agent workspaces, and `stdin`/`stdout`/`stderr` loops into CLI harnesses (`claude`, `codex`, `opencode`).
- **Mandatory `AI-Scientist-v2` Wrapper Guards** (mitigating open GitHub issues, verified at SHA `96bd51617`):
  - `#122`: Catch worker exceptions in `ParallelAgent.step` so one failed node never aborts BFTS tree search.
  - `#123`: Run inside PID namespace/container; replace substring SIGTERM cleanup (`python`/`torch`/`mp`) with cgroup termination.
  - `#124`: Copy PDFs/LaTeX into immutable revision dirs before retry so failed reflections cannot wipe outputs or corrupt `template.tex`.
  - `#125 / #133`: Guard `find_pdf_path_for_review` against missing reflection PDFs and whitelist VLM model names via config (not hardcoded `#96`).
  - `#126`: Auto-inject exact `.npy` structure schema manifest into plot-aggregator prompts.
  - `#127`: Flush stage summaries incrementally after *each* stage, not only after all 4 finish.
  - `#67`: Shim `perform_writeup` signature mismatch (`citations_text`).
  - `#100 / #111`: Add cross-BFTS behavioral drift checks and official Claude Code/Codex adapter bridge.

