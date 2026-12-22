#!/usr/bin/env python3
"""Markdown link check and light lint for the public repository."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SKIP_PREFIXES = ("docs/source/",)
LINK_RE = re.compile(r"\[([^\]]+)\]\(([^)]+)\)")
SECRET_RE = re.compile(
    r"(ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|BEGIN (?:RSA |OPENSSH )?PRIVATE KEY)"
)


def iter_markdown() -> list[Path]:
    files: list[Path] = []
    for path in ROOT.rglob("*"):
        if not path.is_file():
            continue
        if path.suffix.lower() not in {".md", ".mdc"}:
            continue
        rel = path.relative_to(ROOT).as_posix()
        if rel.startswith(SKIP_PREFIXES):
            continue
        files.append(path)
    return sorted(files)


def check_file(path: Path) -> list[str]:
    errors: list[str] = []
    rel = path.relative_to(ROOT).as_posix()
    text = path.read_text(encoding="utf-8")
    if text.startswith("\ufeff"):
        errors.append(f"{rel}: UTF-8 BOM is not allowed")
    if SECRET_RE.search(text):
        errors.append(f"{rel}: possible secret material")
    for i, line in enumerate(text.splitlines(), 1):
        if line.endswith(" ") or line.endswith("\t"):
            errors.append(f"{rel}:{i}: trailing whitespace")
        if "\t" in line:
            errors.append(f"{rel}:{i}: tab character")
    for match in LINK_RE.finditer(text):
        target = match.group(2).strip()
        if target.startswith(("http://", "https://", "mailto:")):
            continue
        if target.startswith("#"):
            continue
        clean = target.split("#", 1)[0]
        if not clean:
            continue
        dest = (path.parent / clean).resolve()
        try:
            dest.relative_to(ROOT)
        except ValueError:
            errors.append(f"{rel}: link escapes repo: {target}")
            continue
        if not dest.exists():
            errors.append(f"{rel}: broken link {target}")
    return errors


def main() -> int:
    errors: list[str] = []
    files = iter_markdown()
    if not files:
        print("no markdown files found", file=sys.stderr)
        return 1
    for path in files:
        errors.extend(check_file(path))
    required = [
        "AGENTS.md",
        "README.md",
        "STATUS.md",
        "NEXT_STEPS.md",
        "llms.txt",
        "llms-full.txt",
        "LICENSE",
        "CONTRIBUTING.md",
        "SECURITY.md",
        "CODE_OF_CONDUCT.md",
        "SPONSORS.md",
    ]
    for rel in required:
        if not (ROOT / rel).exists():
            errors.append(f"missing required file {rel}")
    if errors:
        print("\n".join(errors))
        return 1
    print(f"markdown check PASS ({len(files)} files)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
