#!/usr/bin/env node
/**
 * scripts/verify-all-hosts.mjs — Check that host context entry files exist.
 * Live headless host runs are Phase 1 work; this script verifies the pickup surface.
 */
import { existsSync, readFileSync } from "node:fs";
import { resolve } from "node:path";

const root = resolve(new URL("..", import.meta.url).pathname);
const required = [
  "AGENTS.md",
  "CLAUDE.md",
  "GEMINI.md",
  ".gemini/settings.json",
  ".github/copilot-instructions.md",
  ".github/instructions/lean-and-rust.instructions.md",
  ".cursor/rules/00-core-invariants.mdc",
  ".cursor/rules/10-formal-proofs.mdc",
  ".codex/config.toml",
  ".opencode/opencode.json",
  "llms.txt",
  "llms-full.txt",
  "STATUS.md",
  "NEXT_STEPS.md",
  "tasks.json",
  "docs/HANDOFF.md",
  "docs/RLM_HANDOFF.md",
];

let failed = 0;
for (const rel of required) {
  const path = resolve(root, rel);
  if (!existsSync(path)) {
    console.error(`[verify-all-hosts] missing ${rel}`);
    failed = 1;
  }
}

const agents = readFileSync(resolve(root, "AGENTS.md"), "utf8");
if (agents.startsWith("---")) {
  console.error("[verify-all-hosts] AGENTS.md must be plain Markdown with no YAML frontmatter");
  failed = 1;
}
if (Buffer.byteLength(agents, "utf8") > 32768) {
  console.error("[verify-all-hosts] AGENTS.md exceeds Codex 32 KiB ceiling");
  failed = 1;
}

const claude = readFileSync(resolve(root, "CLAUDE.md"), "utf8");
if (!claude.includes("@AGENTS.md")) {
  console.error("[verify-all-hosts] CLAUDE.md must import @AGENTS.md");
  failed = 1;
}

if (failed) {
  process.exit(1);
}
console.log("[verify-all-hosts] PASS (context files present; live host runs remain Phase 1)");
