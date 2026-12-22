# SOURCE_INTEGRITY.md — Source integrity and late-2026 reality-check ledger

This ledger is adapted from the Gemini blueprint preserved at [source/gemini-blueprint.md](source/gemini-blueprint.md). It exists so builder agents do not propagate architectural bugs, deprecated protocols, or overstated capability claims.

Reconstructed files (`policy/trust.json`, `policy/capability-table.json`, `policy/rvm.manifest.toml`, HCI service names) are **proposed specifications**. They are not quotations of unread notebook originals. The original notebook container identifier is redacted in the preserved blueprint copy.

| Topic / Component | Notebook Transcript Claim | Verified Late-2026 Reality & Evidence | Repository Design Decision |
| :--- | :--- | :--- | :--- |
| Notebook container | Cites full notebook chats and embedded references | Only 11 OS chat turns were readable; the binary notebook container could not be opened | Label reconstructed files as **proposed specs**; never fabricate verbatim originals |
| REA acronym collision | Early turns: Reverse Engineer Anything; later turns: Reflexive Evolutionary Architecture | Public MIT repo `morluto/rea` is the reverse-engineering MCP server/CLI | Split into **REA-RE** and **REA-Evo** |
| MetaHarness hosts & CLI | 9 host adapters; `ruvn doctor` verifies kernel | Late-2026 notes add Prime Agent (10 hosts). `harness doctor` validates harnesses; `ruvn` is a separate research front-end | Support 10 hosts; branch on score schema; reserve `ruvn` for Ring 2 epistemic gating |
| context-mode | 15 event categories, &lt;2 KB snapshots, 17 hosts, 98% bloat cut | Public `mksglu/context-mode` confirms SQLite FTS5 and ADR-0009 `p95 <= 30 ms`; the other figures trace only to the transcript | Pin latency target to ADR-0009; treat other figures as design targets pending measurement |
| FACT / fact-engine | Sub-100 ms exact-match MCP cache | No public repository or independent specification found | Disabled-by-default local stub tagged UNVERIFIED |
| obsidian-brain | Loopback brain server, auto-index, named embedders | `ruvnet/obsidian-brain` is fail-closed; auto-index off by default; Sync can expose `data.json` | Auto-index opt-in; exclude `data.json`; `pi.ruv.io` opt-in |
| WiFi Veil (ESP32-C6) | Live firmware claims and throughput figures | `ruvnet/RuView` marks `wifi-veil/` as SYNTHETIC / L0 only | Strict SYNTHETIC vs LIVE tagging; separate hardware track |
| AI-Scientist-v2 | Runs cleanly | Open issues document worker abort, host SIGTERM cleanup, retry data loss, and other bugs | PID/network-isolated container or microVM with shims |
| Lean 4 guarantees | Zero possibility of violating safety | Certora documents trust assumptions, a July 2026 kernel bug, and runtime issues; proof generation remains a bottleneck | Pin `v4.32.0`; multi-checker audits; sandbox runtimes |
| Assembly live patching | `mprotect(RWX)` + `rep movsb` | Torn instructions, ICache coherency, W^X/CET conflicts | Ban raw RWX text patching in Ring 0 |
| vLLM logits hook | Inline subprocess / KV mutation | V1/V2 logits APIs are evolving; blocking the forward pass is unsafe | Non-blocking observer + out-of-band execution |
| Agent protocols | Ad-hoc MCP/CLI wiring | MCP `2026-07-28` is stateless; A2A v1.0 is current; IBM ACP retired into A2A | Ban IBM ACP |
| True RSI status | Closed-loop self-accelerating OS | Current systems are RSI-adjacent; evaluator gaming is the dominant failure mode | Isolate evaluator, logging, and rollback; human intent gates |

Optional late-2026 packages named in the blueprint (Rune, `@ruvnet/ruvector-verified-wasm`) stay behind feature flags.

## Redaction note

The preserved blueprint copy replaces the internal notebook container identifier with `[REDACTED-NOTEBOOK-ID]`. No API keys or personal home-network details were present in the attached source.
