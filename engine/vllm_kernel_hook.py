"""
engine/vllm_kernel_hook.py — vLLM V1 LogitsProcessor Interrupt Shim.

IMPORTANT:
- Targets vLLM V1 interface (v0.26.0–v0.32.0):
  vllm.v1.sample.logits_processor.interface.LogitsProcessor
- vLLM V1 docs mark logits processor APIs as evolving; confirm exact
  BatchUpdate / AddedRequest / RemovedRequest / MovedRequest fields against
  your pinned vLLM release before production deployment.
- For vLLM Model Runner V2 (v0.35.0+), adapt to add_request /
  apply_staged_writes / LogitsContext.expanded_idx_mapping /
  LogitsProcRequestState (read-only).
- Does NOT run subprocesses or mutate KV cache inside apply()!
  Emits an out-of-band event so the external capability-scoped scheduler runs
  tools in Firecracker/gVisor and re-prefills results via prefix/radix cache.
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Any, Callable, Optional
import torch

try:
    from vllm.v1.sample.logits_processor.interface import (
        BatchUpdate,
        LogitsProcessor,
    )
except ImportError:
    BatchUpdate = Any  # type: ignore[assignment,misc]

    class LogitsProcessor:  # type: ignore[no-redef]
        pass


@dataclass
class SyscallTriggerEvent:
    request_idx: int
    token_id: int
    reason: str = "OUT_OF_BAND_SYSCALL_BOUNDARY"


def _unpack_added(entry: Any) -> tuple[int, Optional[list[int]]]:
    if isinstance(entry, tuple) and len(entry) >= 4:
        return int(entry[0]), entry[3]
    req_idx = getattr(entry, "index", None)
    out_ids = getattr(entry, "output_token_ids", None)
    if req_idx is None:
        raise TypeError(f"Unsupported AddedRequest shape: {type(entry)!r}")
    return int(req_idx), out_ids


def _unpack_removed(entry: Any) -> int:
    return int(entry) if isinstance(entry, int) else int(getattr(entry, "index"))


def _unpack_moved(entry: Any) -> tuple[int, int]:
    if isinstance(entry, tuple) and len(entry) >= 2:
        return int(entry[0]), int(entry[1])
    return int(getattr(entry, "src")), int(getattr(entry, "dst"))


class OuroborosV1SyscallHook(LogitsProcessor):
    """Non-blocking Ring 0 logits observer for out-of-band syscall handoff."""

    def __init__(
        self,
        vllm_config: Any,
        device: torch.device,
        is_pin_memory: bool,
        syscall_end_token_id: Optional[int] = None,
        on_trigger: Optional[Callable[[SyscallTriggerEvent], None]] = None,
    ) -> None:
        self.vllm_config = vllm_config
        self.device = device
        self.is_pin_memory = is_pin_memory
        self.syscall_end_token_id = syscall_end_token_id
        self.on_trigger = on_trigger
        self._output_token_refs: dict[int, list[int]] = {}

    @classmethod
    def validate_params(cls, sampling_params: Any) -> None:
        extra = getattr(sampling_params, "extra_args", None) or {}
        if "ouroboros_syscall_mode" in extra and extra["ouroboros_syscall_mode"] not in (
            "off",
            "observe",
        ):
            raise ValueError("ouroboros_syscall_mode must be 'off' or 'observe'")

    def is_argmax_invariant(self) -> bool:
        return True

    def update_state(self, batch_update: Optional[BatchUpdate]) -> None:
        if batch_update is not None:
            for removed in getattr(batch_update, "removed", ()):
                self._output_token_refs.pop(_unpack_removed(removed), None)
            for added in getattr(batch_update, "added", ()):
                req_idx, output_ids = _unpack_added(added)
                if output_ids is not None:
                    self._output_token_refs[req_idx] = output_ids
            for moved in getattr(batch_update, "moved", ()):
                src, dst = _unpack_moved(moved)
                if src in self._output_token_refs:
                    self._output_token_refs[dst] = self._output_token_refs.pop(src)

        if self.syscall_end_token_id is None or self.on_trigger is None:
            return

        for req_idx, token_ids in self._output_token_refs.items():
            if token_ids and token_ids[-1] == self.syscall_end_token_id:
                self.on_trigger(
                    SyscallTriggerEvent(request_idx=req_idx, token_id=token_ids[-1])
                )

    def apply(self, logits: torch.Tensor) -> torch.Tensor:
        return logits

