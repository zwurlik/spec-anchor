---
name: spec-anchor
description: >-
  Guides multi-release software development using the Spec-Anchor + Vertical
  Slices workflow. Use when bootstrapping Spec-Anchor docs in a repository,
  starting a new release design, writing a release delta and updating
  docs/spec.md, drafting or auditing a vertical-slice roadmap, initializing or
  updating status tracking, implementing or auditing a slice gate, applying a
  Patch/Hotfix fast-track, or closing and tagging a release.
---

# Spec-Anchor Workflow

Multi-release workflow separating the **living system contract** (`docs/spec.md`)
from **immutable per-release packages** (`docs/releases/vX.Y-<slug>/`).

## State Routing

Read only the reference needed for the current state (if invoked without a specific state, read `docs/status.md` if present to infer the current state and confirm before acting):

| State | Goal | Reference | Templates | Deliverable | Exit Gate |
| --- | --- | --- | --- | --- | --- |
| **0** | Repo bootstrap | [bootstrap-and-design.md](./references/bootstrap-and-design.md) | [spec-anchor-rule.md](./resources/spec-anchor-rule.md), [workflow.md](./resources/workflow.md), [status-global.md](./resources/status-global.md) | `docs/`, `docs/releases/`, `.agents/rules/spec-anchor.md` | Structure and rule in place |
| **1** | Release design | [bootstrap-and-design.md](./references/bootstrap-and-design.md) | [design.md](./resources/design.md) | `docs/releases/vX.Y-<slug>/design.md` + updated `docs/status.md` | `LOCKED` decisions + `Out of Scope` |
| **2** | Delta & spec update | [delta-and-spec.md](./references/delta-and-spec.md) | [delta.md](./resources/delta.md) | `delta.md` (after initial spec) + updated `docs/spec.md` | Complete Impact Map + target spec |
| **3** | Delta & spec audit | [delta-and-spec.md](./references/delta-and-spec.md) | — | Audited `docs/spec.md` (& `delta.md` if present) | Consistent spec (and clean `git diff <prev-tag> -- docs/spec.md`) |
| **4** | Slice roadmap | [roadmap-and-status.md](./references/roadmap-and-status.md) | [roadmap.md](./resources/roadmap.md) | `docs/releases/vX.Y-<slug>/roadmap.md` | Delta sliced in dependency order |
| **5** | Roadmap audit | [roadmap-and-status.md](./references/roadmap-and-status.md) | — | Audited `roadmap.md` | 100% delta/INV coverage, no cycles |
| **6** | Init release status | [roadmap-and-status.md](./references/roadmap-and-status.md) | [status-release.md](./resources/status-release.md) | Release `status.md` + updated `docs/status.md` | Active release pointer matches repo |
| **7** | Implement slice | [slice-and-release.md](./references/slice-and-release.md) | — | Code + tests; release `status.md` → `IN_REVIEW` | Only slice scope touched |
| **8** | Slice verification gate | [slice-and-release.md](./references/slice-and-release.md) | — | Passing suite + audit; `status.md` → `VERIFIED` | Full regression green, anti-drift held |
| **9** | Release close & tag | [slice-and-release.md](./references/slice-and-release.md) | — | Frozen release folder + updated `docs/status.md` | End-to-end verified; user commits & tags |
| **Patch** | Bugfix / Hotfix | [slice-and-release.md](./references/slice-and-release.md) | — | Fix + regression test + row in `docs/status.md` | Full suite green; user tags `vX.Y.Z` |

## Cross-Cutting Rules

- **Pure semantic filenames (no numeric prefixes):** `docs/workflow.md`, `docs/spec.md`, `docs/status.md`, and `docs/releases/vX.Y-<slug>/{design.md,delta.md,roadmap.md,status.md}`.
- **Versioning & tags:** release folders use `vX.Y-<slug>`; annotated SemVer Git tags use `vX.Y.0` for releases and `vX.Y.Z` (`Z > 0`) for patches.
- **Monotonic invariant IDs:** `INV-xx` IDs are never recycled. Keep the ID when revising (`[rev vX.Y]`); mark removals `DEPRECATED`.
- **Canonical read order:** `docs/status.md` (keep `Active Release` updated across States 1–9) → active `docs/releases/vX.Y-<slug>/` files → `docs/spec.md`.
- **Language matching:** write generated docs in the existing repository's documentation language (default to English for new repos).
- **Tool-agnostic:** never assume external skills or chat tools. Interactive clarification (e.g., `/grill-me`) is optional during audits (States 3 and 5).
- **Safe Git policy:** never run `git commit`, `git tag`, or `git push` without explicit user confirmation. Output exact commands for the user to review and execute.
