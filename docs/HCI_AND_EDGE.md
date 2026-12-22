# HCI_AND_EDGE.md — Bluefin OS, Galaxy S24, Voice Buddy & WiFi Veil (`SYNTHETIC/L0`)

> **Notebook Provenance Note:** Original source files (`bluefin_focus.py`, `rss_pipe_with_pixels.py`, KWGT XML) resided inside the unreadable notebook container; exact names, colors, keywords, and Tasker variables below come strictly from the readable transcript and represent **target specifications** to implement under `services/`.

## 1. Bluefin OS Desktop Control Plane
- Host OS: **Bluefin** (container-native Fedora Silverblue derivative, immutable base host + Flatpaks + layered/containerized daemons so ASI experiments never corrupt host root).
- Focus TUI: `services/bluefin-tui/bluefin_focus.py` (Python Rich, drop-down **Ptyxis** terminal) paired with **Wayland Eww** widgets.
- Live Sync: `inotifywait` systemd user units watch `todos.md`, `quick_notepad.md`, and `~/Vault-Root/00_RSS_Inbox/` for instant screen updates.

## 2. Galaxy S24 Symbiotic Interface (ADHD-Optimized "Rule of 1")
- **KWGT + Tasker Dashboard:** OLED cyber-minimalist palette (`#FF0F111A` slate background, `#FF00E5FF` electric cyan accent) showing **one** active task (`%TODO_ACTIVE`) to reduce Zeigarnik-effect overwhelm, tactile micro-vibrate completion (`Toggle_Task`), and external working-memory scratchpad (`%NOTEPAD_TEXT`).
- **Sync Path:** Push updates via authenticated local LAN/Tailscale WebSocket or AG-UI event stream; never expose unauthenticated control ports.

## 3. Proactive Local Voice Bridge ("Brain Buddy")
- Stack: Local **Whisper STT** + **Piper / Kokoro TTS** running loopback-only.
- Functions: (a) intercepts rough voice notes and upgrades them into structured SDD/context-engineered prompts; (b) pings user over audio when background swarms reach an architectural fork or block at an `Ask First` gate (`trust.json`, `capability-table.json`, Ring 0 invariant edits, epoch promotions).

## 4. Autonomous Sensory Ingestion (`rss_pipe_with_pixels.py`)
- Polls Reddit (`.rss`), Google News, and RSSHub/Nitter bridges for X and LinkedIn, filtering for high-signal terms (`agent`, `architecture`, `vector`, `workflow`, `breakthrough`).
- Writes Markdown notes with `<!-- rupixel:render-target -->` hooks into `~/Vault-Root/00_RSS_Inbox/` **after** quarantined extraction + `AIDefence` screening. Cross-references discoveries against shelved project specs.

## 5. ESP32-C6 Hardware & `wifi-veil` Privacy Model — Mandatory Honesty Separation
- **Hardware Track (`RuView` ADR-110 / ADR-370):** `ESP32-C6` firmware substrate (Wi-Fi 6 / 802.15.4 / TWT / LP-core, `v0.7.0-esp32`) with verified flashing, OTA rollback, and **no flashing over HTTP transport**. Read-only by default; hardware reads require explicit device-access grant.
- **VEIL Reference Model (`wifi-veil/`, ADR-288/289/290/294/295):** Standalone, dependency-free Rust workspace (`crates/wifi-veil-sim/`, empty `[workspace]`, forbids committing `Cargo.lock`) modeling keyed Givens rotations (with transcript referencing `src/bin/veil.rs` and FNV-1a proof witnesses).
  - **CRITICAL HONESTY LABEL:** All `wifi-veil` reference outputs (including the transcript's "~97–98% link throughput" and chance re-ID claim) are **`SYNTHETIC / L0` simulation results**. The crate does **NOT** drive radios, read OS entropy, or emit RF. Any claim of live physical RF protection requires separate real-hardware qualification and OTA proof logs.
  - **CI Guard (`scripts/ci-guard.sh`, added Phase 0):** Scans git-tracked files under `crates/wifi-veil-sim/` for missing `SYNTHETIC` / `"never jamming"` labels, forbidden `Cargo.lock`, build artifacts, and dishonest hardware-validation language.
- **`RuView` baseline accuracy note (self-reported in repo README):** `ruvnet/RuView` retracted an older single-class "100% presence" figure in favor of **82.3%** held-out temporal-triplet accuracy (66.4% raw) and **82.69%** MM-Fi torso-PCK@20 (ensemble 83.59%, beating MultiFormer 72.25% and CSI2Pose 68.41% on matched `random_split`).

