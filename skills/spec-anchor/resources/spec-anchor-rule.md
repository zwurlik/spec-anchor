---
trigger: always_on
---

# <Project Name> — Spec-Anchor Rule

- **Sources of truth:** Treat `docs/spec.md` as the binding technical contract and `docs/status.md` as the dashboard pointing to the active release under `docs/releases/<ver>/` (`design.md`, `delta.md`, `roadmap.md`, `status.md`). Whenever a change alters behavior, states, or contracts, align `docs/spec.md` (and active `delta.md`) together with tests first.
- **YAGNI & Anti-Drift:** Implement strictly within `docs/spec.md` and the active slice scope—no speculative or out-of-scope features. Fix audit deviations in code; update `docs/spec.md` only for genuine specification gaps.
- **Stable invariants:** Invariant IDs (`INV-xx`) in `docs/spec.md` are monotonic and never recycled (revise in-place with `[rev vX.Y]`, mark removals `DEPRECATED`).
- **Mandatory verification:** Run the full automated test suite (`<test-command>`) and keep it green before closing any slice or patch.
- **Safe Git policy:** Never run `git commit`, `git tag`, or `git push` without explicit user confirmation; output exact commands for the user to review instead.
