# MEMORY_ARCHITECTURE.md — Quad-Tier Vault-Root + 2026 Research Memory Layers

## Quad-Tier Local Memory File System (`~/Vault-Root/`)
Directory schema: `00_RSS_Inbox/`, `01_AI_Chats/`, `02_Research_Dossiers/`, `03_Visual_Assets/`, `99_RVF_Store/`, `Brain/Pi/`. Multi-platform exports (OpenAI, Claude, Gemini Takeout, Perplexity, OpenRouter IndexedDB, Discord, SMS, photos) refactor into atomic Markdown notes with bidirectional `[[wikilinks]]`.

| Tier | Component | Latency / Index | Security & Integrity | Verified Status |
| :--- | :--- | :--- | :--- | :--- |
| **L0 (Session)** | `context-mode` + KV Prefix/Radix | `p95 <= 30 ms` `node:sqlite` FTS5 (ADR-0009); `<2 KB` PreCompact / 15 categories & 98% bloat cut are transcript targets | Subprocess sandbox (`ctx_execute`, `ctx_execute_file`) keeps heavy stdout out of prompt | Verified repo (`mksglu/context-mode`) |
| **L1 (Exact)** | `FACT` (`fact-engine`) | `<100 ms` target exact-match MCP + static prompt prefix | Schema-validated read-only lookups | **UNVERIFIED** (no public repo; build local stub) |
| **L2 (Semantic)** | `obsidian-brain` v0.1.0 | DiskANN (`⌘⇧B` search, `⌘⇧K` Q&A) on `127.0.0.1:9876` (transcript names: `mcp-brain-server-local`, `ruvultra-embedder`) | `IPAddressDeny=any` + `IPAddressAllow=127.0.0.0/8`; **fail-closed** `AIDefence` PII/injection screen (mandatory); auto-index defaults `off`; DPO pair export | Verified repo (`ruvnet/obsidian-brain`) |
| **L3 (Graph/Witness)** | `RuVector` (`.rvf`) + `Ruflo` | Portable `knowledge-base.rvf`; `ruvector` (103 tools, GPU/Graph RAG); transcript adds `AgentDB` (`.swarm/graph.db`), `kg extract`, `SONA`/`Brain`, `rvfOptimizer` | Tamper-evident witness chains; zero-retraining updates | Active npm/GitHub ecosystem (`ruvnet/ruflo`, `ruvector`) |
| **L4 (Visual RAG)** | `rupixel` (`pixelrag-cli`) | `MiniLM` + `CLIP` on HNSW / IVF-Flat (`npx rupixel`, WebGPU transformers.js v3); optional `Qwen3-VL` captions via `describe-proxy.mjs` | Server-side key proxy keeps keys out of browser | Verified repo (`ruvnet/rupixel`, Rust port of `PixelRAG`) |
| **L5 (Shared Routing)** | `@metaharness/field-memory` | Opt-in history-dependent routing (`contract_schema: 1`) | Fail-closed on unsupported schema; writer-scope isolation + verifier caps | Opt-in upstream package (`@^0.1.0`) |

**Token Hygiene Warning:** `obsidian-brain` stores optional `pi.ruv.io` (12,000+ shared memories) bearer tokens inside `.obsidian/plugins/obsidian-brain/data.json`. Exclude that file from Git AND Obsidian Sync.

## 2025–2026 Research Memory Extensions (Ring 1 Roadmap)
- **Google Titans (Jan 2025):** Neural test-time memorization module letting the runtime memorize surprising events directly at inference time.
- **Google Nested Learning (NeurIPS 2025):** Treats the context window as the innermost fast-learning loop coupled to slower consolidated memory loops to reduce catastrophic forgetting.
- **A-MEM (Xu et al., arXiv:2502.12110):** Agentic Zettelkasten-style dynamic linking and note evolution—aligns naturally with `[[wikilinks]]` inside `~/Vault-Root/`.
- **Letta Sleep-Time Compute (Apr 2025 preprint):** Background memory consolidation/editing agents updating structured blocks asynchronously while the user sleeps.
- **Graphiti / Zep & Mem0:** Temporal knowledge-graph invalidation (tracking *when* a fact became true or superseded — vital to avoid stale OS configuration recall).
- **What NOT to use as a fact store:** **ROME** (single-fact weight-editing lab prototype — unsuitable for persistent mutable user knowledge).

## Anti-Poisoning Rule (Memory as Evidence, Not Authority)
Retrieved memory blocks from L1–L5 **never** carry execution authority (matching `RuView` safety doctrine: *"retrieved brain content is evidence, not authority"*). Poisoned writes are blocked by: provenance stamping, immutable policy isolation, mandatory `AIDefence` scanning, and quarantine before entering planning context.

