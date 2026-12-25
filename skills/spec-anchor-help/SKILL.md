---
name: spec-anchor-help
description: >-
  Quick reference for Spec-Anchor states, docs layout, starter prompts, and
  current repo status. One-shot display. Use for /spec-anchor-help,
  "spec-anchor help", "how do I use spec-anchor".
---

# Spec-Anchor Help

Display this reference card as a concise one-shot reply in the user's
conversation language. **Read-only:** do NOT edit files, change workflow state,
or run mutating git commands.

## Contextual Check (Before Replying)

Check whether `docs/status.md` exists in the active workspace:

- **If it exists:** read it (read-only) and append a 2-line **This Repository**
  footer reporting **Active Release** (its `State` during States 1–5 and
  `Current slice` during States 6–8, or **Last Verified Baseline** when
  `None`) and the single next recommended prompt.
- **If it does not exist:** append a 1-line **This Repository** footer noting
  that Spec-Anchor is not bootstrapped yet and suggesting the State 0 prompt.

## `docs/` Layout

- **Living truth:** `docs/spec.md` (binding contract), `docs/status.md`
  (dashboard: active release + history), `docs/workflow.md` (repo-specific
  commands & conventions).
- **Per-release package (frozen at tag `vX.Y.0`):**
  `docs/releases/vX.Y-<slug>/{design.md, delta.md, roadmap.md, status.md}`
  (`delta.md` is used on every release after `docs/spec.md` exists).

## Workflow States & Starter Prompts

| State | Purpose | Example Prompt |
| --- | --- | --- |
| **0** | Repo bootstrap (`docs/` + local rule) | `"Bootstrap Spec-Anchor docs and rule in this repository"` |
| **1** | Release design (`LOCKED` / `Out of Scope`) | `"Start release v1.1-polish design"` |
| **2** | Write `delta.md` + update `docs/spec.md` | `"Compute delta.md for v1.1-polish and update docs/spec.md"` |
| **3** | Audit delta vs. `git diff <prev-tag> -- docs/spec.md` | `"Audit v1.1-polish delta.md and spec diff against v1.0.0"` |
| **4** | Draft vertical-slice `roadmap.md` (delta only) | `"Draft roadmap.md for v1.1-polish"` |
| **5** | Audit roadmap coverage & dependencies | `"Audit v1.1-polish roadmap.md against delta.md"` |
| **6** | Init release `status.md` + update `docs/status.md` | `"Initialize status.md for v1.1-polish"` |
| **7** | Implement slice `X.Y.N` (scope-locked) | `"Implement Slice 1.1.1"` |
| **8** | Slice verification gate + full regression | `"Run the verification gate for Slice 1.1.1"` |
| **9** | Close release, freeze folder, propose tag | `"Close release v1.1-polish and prepare git tag commands"` |
| **Patch** | Bugfix restoring existing spec (no release folder) | `"Apply a Spec-Anchor patch hotfix for <bug>"` |

## Golden Rules

1. **Delta before spec edit (after initial spec):** map impact in `delta.md` first, update `docs/spec.md` in-place, and audit with `git diff <prev-tag> -- docs/spec.md`.
2. **Monotonic `INV-xx` IDs:** never recycle IDs; mark revisions `[rev vX.Y]` and removals `DEPRECATED`.
3. **Anti-drift + full regression:** fix audit deviations in code (update `docs/spec.md` only for real gaps) and run the full test suite on every gate.
4. **Safe Git policy:** `git commit`, `git tag`, and `git push` are always reviewed and executed by the user.
