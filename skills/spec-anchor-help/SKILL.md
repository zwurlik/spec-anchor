---
name: spec-anchor-help
description: >-
  Quick reference for Spec-Anchor states, docs layout, `/spec-anchor` commands,
  and current repo status. One-shot display. Use for /spec-anchor-help,
  "spec-anchor help", "how do I use spec-anchor".
---

# Spec-Anchor Help

Display this reference card as a concise one-shot reply in the user's
conversation language. **Read-only:** do NOT edit files, change workflow state,
or run mutating git commands.

## Contextual Check (Before Replying)

Check whether `docs/status.md` exists in the active workspace:

- **If it exists:** read it (plus active `design.md` during State 1 to check
  `DRAFT` vs `LOCKED`, or active release `status.md` during States 6–8 to
  check `IN_REVIEW` vs `NOT_STARTED`/`IN_PROGRESS`/all `VERIFIED` — all
  read-only) and append a 2-line **This Repository** footer reporting
  **Active Release** (its `State` during States 1–5 and `Current slice` during
  States 6–8, or **Last Verified Baseline** when `None`) and the single next
  recommended `/spec-anchor <command>` command (matching `spec-anchor`'s
  next-step inference rules).
- **If it does not exist:** append a 1-line **This Repository** footer noting
  that Spec-Anchor is not bootstrapped yet and recommending
  `/spec-anchor bootstrap`.

## `docs/` Layout

- **Living truth:** `docs/spec.md` (binding contract), `docs/status.md`
  (dashboard: active release + history), `docs/workflow.md` (repo-specific
  commands & conventions).
- **Per-release package (frozen at tag `vX.Y.0`):**
  `docs/releases/vX.Y-<slug>/{design.md, delta.md, roadmap.md, status.md}`
  (`delta.md` is used on every release after `docs/spec.md` exists).

## Workflow States & Commands

Run `/spec-anchor next` (or `/spec-anchor`) to auto-detect the next step with confirmation; numeric shortcuts `0–9` and natural-language prompts also work.

| State | Purpose | Command |
| --- | --- | --- |
| **0** | Repo bootstrap (`docs/` + local rule) | `/spec-anchor bootstrap` |
| **1** | Release design (`LOCKED` / `Out of Scope`) | `/spec-anchor design v1.1-polish` |
| **2** | Draft `docs/spec.md` (or `delta.md` + spec update) | `/spec-anchor spec` |
| **3** | Audit delta vs. `git diff <prev-tag> -- docs/spec.md` | `/spec-anchor audit-spec` |
| **4** | Draft vertical-slice `roadmap.md` (delta only) | `/spec-anchor roadmap` |
| **5** | Audit roadmap coverage & dependencies | `/spec-anchor audit-roadmap` |
| **6** | Init release `status.md` + update `docs/status.md` | `/spec-anchor init-status` |
| **7** | Implement slice `X.Y.N` (scope-locked) | `/spec-anchor slice 1.1.1` |
| **8** | Slice verification gate + full regression | `/spec-anchor gate 1.1.1` |
| **9** | Close release, freeze folder, propose tag | `/spec-anchor close` |
| **Patch** | Bugfix restoring existing spec (no release folder) | `/spec-anchor patch <bug>` |

## Golden Rules

1. **Delta before spec edit (after initial spec):** map impact in `delta.md` first, update `docs/spec.md` in-place, and audit with `git diff <prev-tag> -- docs/spec.md`.
2. **Monotonic `INV-xx` IDs:** never recycle IDs; mark revisions `[rev vX.Y]` and removals `DEPRECATED`.
3. **Anti-drift + full regression:** fix audit deviations in code (update `docs/spec.md` only for real gaps) and run the full test suite on every gate.
4. **Safe Git policy:** `git commit`, `git tag`, and `git push` are always reviewed and executed by the user.
