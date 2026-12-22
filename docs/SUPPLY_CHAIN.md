# SUPPLY_CHAIN.md — SLSA, in-toto, Sigstore & Human Intent Binding

## Complementary Three-Layer Stack
| Framework | Layer | Exact Function in Repo |
| :--- | :--- | :--- |
| **in-toto** (Python 3.1.0, May 2026; CNCF graduated, Apache-2.0) | Pipeline layout | Signed layout defines required steps (`REA-RE -> build -> formal/test -> redblue -> eval -> sign`), authorized functionary public keys, hash-linked artifacts, and layout expiry. |
| **SLSA** (v1.0–1.2, L1–L3; OpenSSF) | Build provenance | L1 scripted provenance -> L2 hosted signed builds -> L3 isolated ephemeral builders protecting signing keys from user/agent-defined build steps. |
| **Sigstore** (`Cosign`, `Fulcio`, `Rekor`) | Signing & transparency | Keyless OIDC short-lived certs (`Fulcio`), artifact/container signing (`Cosign`), immutable append-only transparency log (`Rekor`). |

## Package-Level Release Artifacts
Every promoted harness or Ring 0 `.so` module ships:
- **Ed25519 witness signature** (ADR-011 / `@metaharness/flywheel` replayable promotion lineage).
- **SPDX-2.3 SBOM** (required before `harness score` clears Grade B).
- **AGNTCY W3C DID badge** identifying the builder/agent principal.
- **Explicit provenance record** confirming zero `SYNTHETIC`-as-`LIVE` promotion.

## Closing the "Provenance Without Intent" Gap
SLSA, in-toto, and Sigstore prove *how* an artifact was built and *who/what* signed it — **never whether a human intended that outcome** if an indirect prompt injection hijacks a compliant pipeline (Tamarapalli, Mar 2026). For any `Ask First` action (Ring 0 invariants, `trust.json`, live flashing, epoch promotion):
1. Render a concise, deterministic human-readable **intent diff card** (affected rings, capability deltas, blast radius) on an isolated terminal / Galaxy S24 / AG-UI screen.
2. Require explicit confirmation (tap / voice passphrase / hardware key) that signs the **artifact digest + diff hash** before Sigstore/Cosign admits it to production.

