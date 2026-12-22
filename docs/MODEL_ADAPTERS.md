# MODEL_ADAPTERS.md — Plugging ANY SOTA Model into Builder & Runtime Loops

The repository keeps **zero vendor lock-in**: models are replaceable workers behind `@metaharness/router`, host adapters, and OpenAI-compatible/local endpoints.

## A. Plugging Any Model to BUILD This Repository
| Model / Host Family | Entry Context File(s) | Host Config File | Notes |
| :--- | :--- | :--- | :--- |
| **Claude** (Opus/Sonnet via Claude Code / Bedrock) | `CLAUDE.md` (`@AGENTS.md` import) | `.claude/skills/`, `PreToolUse` hooks | Use Plan Mode for Ring 0/Lean; `CLAUDE.local.md` for personal prefs |
| **OpenAI** (Codex / GPT-5.x) | `AGENTS.md` (leaf override: `AGENTS.override.md`) | `.codex/config.toml` (`32 KiB` cap) | Keep `network_access = false` inside sandbox by default |
| **Google Gemini** (Gemini CLI / 3.x Pro) | `GEMINI.md` + `AGENTS.md` | `.gemini/settings.json` | Requires `context.fileName` array to load `AGENTS.md` |
| **GitHub Copilot** (VS Code / Coding Agent) | `AGENTS.md` + `.github/copilot-instructions.md` | `.github/instructions/*.instructions.md` | Glob-scoped Lean/Rust instructions auto-attach |
| **Cursor** | `AGENTS.md` + `.cursor/rules/*.mdc` | Cursor Settings (User Rules) | Legacy `.cursorrules` banned |
| **DeepSeek / Qwen / GLM / Z.AI / MiniMax / OpenRouter** | `AGENTS.md` + `llms.txt` | `.opencode/opencode.json` or OpenRouter proxy | Works cleanly via OpenCode v1.17, `pi-dev`, `hermes`, `openclaw`, `prime-agent` |
| **Local Self-Hosted** (vLLM / SGLang / BitNet) | `AGENTS.md` + `llms.txt` | OpenAI-compatible `http://127.0.0.1:<port>/v1` | Ideal for quarantined zero-tool reader LLM & cheap draft passes |

## B. Multi-Tier Runtime Model Routing (`@metaharness/router`)
1. **Cheap / Local Tier** (small local Qwen/BitNet or Haiku/Flash-class): Quarantined untrusted-text extraction, classification, initial draft ideas, `playtest`/`scout` sweeps.
2. **Workhorse Coding Tier** (Sonnet/Codex/DeepSeek-V4-Flash/Pro-class): Shadow implementation, `REA-RE` mapping, `h1`-style Lean proving retries (cost-effective per PutnamBench preprint curve).
3. **Frontier Escalation Tier** (Opus/GPT-5.x/Gemini 3.x Pro-class): Hard proof repair, adversarial security review, architecture ADRs, empty-patch cascade fallback (as in `@metaharness/darwin` GLM->Opus cascade).
4. **Rule:** Never hardcode model names inside scripts (avoids `AI-Scientist-v2` issue #96). Read from config/env (`MODEL_QUARANTINE`, `MODEL_WORKER`, `MODEL_PROVER`, `MODEL_FRONTIER`) + Meta-Proxy worktree policy.

