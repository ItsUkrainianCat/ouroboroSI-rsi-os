# INFERENCE_OS.md — Inference-Native OS (`leanvllm` & SGLang)

## Core Metaphor vs Engineering Reality
In an inference-native OS, GPU KV-cache pages serve as **virtual cognitive RAM**, attention heads correspond conceptually to **working registers**, continuous batching acts as the **process scheduler**, prefix/radix trees act as **shared read-only code segments**, and token generation steps act as **scheduler ticks**. Do **not** execute arbitrary OS commands synchronously *inside* a PyTorch forward pass or mutate live GPU KV blocks directly from Python; instead, use structured delimiters (`<SYS_CALL>`) to trigger **out-of-band** sandboxed execution and re-prefill results through shared prefix caching.

## Track A — `leanvllm` (vLLM V1 / Model Runner V2 Reality)
Evolution targets from notebook `REA-Evo` analysis:
1. **De-GIL Hot Path:** Migrate request routing, block-table bookkeeping, and priority scheduling from Python into compiled Rust/C++.
2. **Lock-Free `lean-PagedAttention`:** Cache-line-aligned, dynamic block sizes across tensor-parallel workers; exploit automatic prefix caching, chunked prefill, request prioritization, and structured decoding.
3. **Kernel Fusion & Emerging V2 Features:** Track vLLM `v0.35.0` features including **Octave KV** (3-bit KV cache for ROCm), **HiSparse** local KV offload, **Zero-Copy Shared-Memory Tensor Arena** for MessageQueue, **MoNE** expert substitution, and **Engram** conditional n-gram memory.

### Real vLLM `LogitsProcessor` API Compatibility (API Still Evolving!)
| Generation | Module / Methods | Key Contract |
| :--- | :--- | :--- |
| **vLLM V1** (`v0.26.0`–`v0.32.0`) | `vllm.v1.sample.logits_processor.interface.LogitsProcessor` | `__init__(vllm_config, device, is_pin_memory)`, `apply(logits) -> logits`, `is_argmax_invariant() -> bool`, `update_state(batch_update: BatchUpdate \| None)`, `validate_params(cls, sampling_params)`; wrap per-request via `AdapterLogitsProcessor` |
| **Model Runner V2** (`v0.35.0`) | `vllm.v1.worker.gpu.sample.logits_processor.LogitsProcessor` | Import-light frontend validation; `__init__(vllm_config, req_states)`, `add_request` (recycle free-list slots), `apply(logits, ctx)` (filter via `ctx.expanded_idx_mapping`), `apply_staged_writes()`, `validate_params` |

## Track B — SGLang `v0.5.22` + Hierarchical KV Ecosystem
For multi-agent swarms with heavy shared system prompts, vault contexts, and JSON/regex schemas, **SGLang** (`v0.5.22`, tagged Oct 13, 2026; CUDA/ROCm/HIP; DigitalOcean article notes a RadixArk AMD deployment clearing >3.5K tokens/s/GPU on the June 2026 InferenceX leaderboard) offers native primitives:
- **RadixAttention:** Automatic radix-tree KV-cache reuse across shared prefixes with LRU eviction.
- **Compressed FSM Structured Decoding:** Engine-level JSON/regex enforcement jumping deterministically across multi-token grammar runs in one forward pass.
- **SGLang HiCache (L1 GPU -> L2 CPU -> L3 Storage):** LMSYS blog (Sep 10, 2025, project-reported measurements) cites page-first host layout (up to 2× I/O throughput), GPU-assisted I/O kernels (up to 3× CPU–GPU), layer-wise prefetch overlap, policies (`write-through`, `write-through-selective`, `write-back`), up to 6× throughput, and up to 80% TTFT drop.
- **L3 Backends:** **Mooncake Store** (PD disaggregation + DRAM/SSD KVCache store), **3FS**, **NIXL**, local file.
- **LMCache (MP Coordinator, issue #4025):** Native C++/Rust coordinator mode, P2P KV cache sharing, manual Pin/Unpin/Delete token APIs, `CacheBlend`, `io_uring`, and GDS (non-MP mode deprecation planned since Q3).

## Speculative Decoding & Ultra-Low-Bit Lean Models
- **EAGLE-3 + SpecForge:** Multi-layer feature fusion draft heads trained/packaged for SGLang/vLLM verify multiple drafted tokens in a single target forward pass.
- **BitNet b1.58 / `bitnet.cpp`:** Ternary weights `{-1, 0, 1}` with absmean scaling for extreme CPU/edge memory efficiency.
- **NVFP4 / FP8 / INT4–INT8:** Shrink weight VRAM footprint to expand KV-cache capacity for massive concurrent agent context windows.

