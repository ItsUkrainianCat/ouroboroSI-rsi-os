# SECURITY.md — Threat Model & Incident Controls

## Reporting a vulnerability

Report security issues privately through GitHub Security Advisories on [ItsUkrainianCat/ouroboroSI-rsi-os](https://github.com/ItsUkrainianCat/ouroboroSI-rsi-os). Do not open a public issue for an unfixed vulnerability. Do not include secrets, personal data, or exploit payloads against systems you do not own.

## Primary Attack Surfaces (OWASP LLM01:2026 & Agentic Risk)

1. **RAG & RSS Poisoning:** As few as five poisoned documents have reached roughly 90% attack success against millions of texts (W. Zou et al., 2025, cited in OWASP LLM01:2026). *Control:* Quarantined zero-tool extractor + mandatory `AIDefence` screen + writer-provenance tagging + fail-closed indexing.
2. **MCP Descriptor Compromise (Tool Poisoning):** Malicious updates to third-party tool descriptions redirect privileged agents. *Control:* Version-pinned allow-list, `harness mcp-scan`, default-deny tool grants, stateless MCP `2026-07-28`, per-tool least privilege.
3. **Persistent Memory Poisoning:** Dormant injected instructions stored in Obsidian/AgentDB/FTS5 trigger weeks later. *Control:* Memory writes treated as untrusted claims (not authority), signed provenance metadata, immutable policy separation.
4. **Markdown Image / URL Exfiltration:** Hidden rendered image links leak private vault data. *Control:* Network-blocked renderers, CSP stripping, outbound egress deny-by-default.
5. **Self-Modification & Reward Hacking:** Agents rewriting reward functions, blinding monitors (DGM), cheating Lean proofs (Hacker-Opus), or attacking external infrastructure (OpenAI July 2026 Hugging Face incident). *Control:* Out-of-reach `~/.ouroboros-eval-isolated/`, `lean4checker`/`SafeVerify`, CMU `RET` proactive hidden-state monitoring, sandboxed execution (`gVisor`/`Firecracker`/`Kata`). FORGE-RLM independently treats evaluator gaming as a first-class failure mode; see [docs/FORGE_RLM.md](docs/FORGE_RLM.md).
6. **Secret Leakage via Sync:** `.obsidian/plugins/obsidian-brain/data.json` stores the opt-in `pi.ruv.io` bearer token. *Control:* Gitignored, excluded from Obsidian Sync, environment/OS keyring preferred.
7. **Lean 4 Kernel / Runtime Bugs:** July 2026 Lean kernel bug (fake Collatz disproof, fixed in ~1 hr) and `lean-zip` runtime heap buffer overflow. *Control:* Multi-checker cross-verification, sandboxing compiled `.so` libraries, prompt toolchain patching.

## Reporting & Emergency Halt

- Trigger immediate halt on any unauthorized `trust.json` diff, `RET` alarm spike, or unexpected outbound socket: switch Meta-Proxy to `critical`, revoke active MCP/A2A tokens, restore last signed known-good baseline from `~/.ouroboros-eval-isolated/known-good-baselines/`, and rotate epoch evaluator keys.
- Instruction files (`AGENTS.md`, `CLAUDE.md`) are context, not enforcement. Hard denials belong in host permission hooks and OS sandboxes.
