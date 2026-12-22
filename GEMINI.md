# GEMINI.md — Bridge to Canonical Context

Follow all rules, commands, and boundaries in `./AGENTS.md` verbatim. Load domain manuals under `docs/` and contracts under `specs/` on demand rather than pre-loading the full tree.

## Gemini CLI Specific
- Keep tool responses structured (Markdown tables or YAML over verbose JSON).
- Do not fabricate unverified URLs, benchmark numbers, or external specifications for `FACT` (`fact-engine`).
- Route any shell or build execution through `ctx_execute` when `context-mode` MCP is mounted.

