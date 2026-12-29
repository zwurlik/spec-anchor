---
name: spec-anchor
description: >-
  Guides multi-release software development using the Spec-Anchor + Vertical
  Slices workflow. Use when bootstrapping Spec-Anchor docs in a repository,
  starting a new release design, writing a release delta and updating
  docs/spec.md, drafting or auditing a vertical-slice roadmap, initializing or
  updating status tracking, implementing or auditing a slice gate, applying a
  Patch/Hotfix fast-track, or closing and tagging a release.
argument-hint: "[next|step|0-9|patch] [args]"
---

# Spec-Anchor Workflow

Multi-release workflow separating the **living system contract** (`docs/spec.md`)
from **immutable per-release packages** (`docs/releases/vX.Y-<slug>/`).

## Invocation & Routing

- **Explicit command:** `/spec-anchor <command|0-9|patch> [args]` (e.g., `/spec-anchor design v1.1-polish`, `/spec-anchor slice 1.1.1`, `/spec-anchor 8`). Numeric shortcuts `0`–`9` map to the states below. Check `docs/status.md` (and relevant active release files) first: if prerequisites / the previous exit gate are met, proceed directly; if invoked out of order or required inputs are missing (e.g., `<vX.Y-slug>` for State 1 or `<bug>` for Patch), warn and ask confirmation before writing.
- **Auto-detect (`next` or no argument):** `/spec-anchor next` or `/spec-anchor` inspects repository state using **Next-Step Inference** below, reports the inferred step and exact command, and **always asks confirmation before modifying files**.
- **Natural language:** plain-language requests without `/` route through the same table.

Read only the reference needed for the current state:

| State | Command | Goal | Reference | Templates | Deliverable | Exit Gate |
| --- | --- | --- | --- | --- | --- | --- |
| **0** | `bootstrap` | Repo bootstrap | [bootstrap-and-design.md](./references/bootstrap-and-design.md) | [spec-anchor-rule.md](./resources/spec-anchor-rule.md), [workflow.md](./resources/workflow.md), [status-global.md](./resources/status-global.md) | `docs/`, `docs/releases/`, `.agents/rules/spec-anchor.md` | Structure and rule in place |
| **1** | `design [vX.Y-<slug>]` | Release design | [bootstrap-and-design.md](./references/bootstrap-and-design.md) | [design.md](./resources/design.md) | `docs/releases/vX.Y-<slug>/design.md` + updated `docs/status.md` | `LOCKED` decisions + `Out of Scope` |
| **2** | `spec` *(or `delta`)* | Spec / delta update | [delta-and-spec.md](./references/delta-and-spec.md) | [delta.md](./resources/delta.md) | `delta.md` (after initial spec) + updated `docs/spec.md` | Complete Impact Map + target spec |
| **3** | `audit-spec` | Delta & spec audit | [delta-and-spec.md](./references/delta-and-spec.md) | — | Audited `docs/spec.md` (& `delta.md` if present) | Consistent spec (and clean `git diff <prev-tag> -- docs/spec.md`) |
| **4** | `roadmap` | Slice roadmap | [roadmap-and-status.md](./references/roadmap-and-status.md) | [roadmap.md](./resources/roadmap.md) | `docs/releases/vX.Y-<slug>/roadmap.md` | Delta sliced in dependency order |
| **5** | `audit-roadmap` | Roadmap audit | [roadmap-and-status.md](./references/roadmap-and-status.md) | — | Audited `roadmap.md` | 100% delta/INV coverage, no cycles |
| **6** | `init-status` | Init release status | [roadmap-and-status.md](./references/roadmap-and-status.md) | [status-release.md](./resources/status-release.md) | Release `status.md` + updated `docs/status.md` | Active release pointer matches repo |
| **7** | `slice [X.Y.N]` | Implement slice | [slice-and-release.md](./references/slice-and-release.md) | — | Code + tests; release `status.md` → `IN_REVIEW` | Only slice scope touched |
| **8** | `gate [X.Y.N]` | Slice verification gate | [slice-and-release.md](./references/slice-and-release.md) | — | Passing suite + audit; `status.md` → `VERIFIED` | Full regression green, anti-drift held |
| **9** | `close` | Release close & tag | [slice-and-release.md](./references/slice-and-release.md) | — | Frozen release folder + updated `docs/status.md` | End-to-end verified; user commits & tags |
| **Patch** | `patch [<bug>]` | Bugfix / Hotfix | [slice-and-release.md](./references/slice-and-release.md) | — | Fix + regression test + row in `docs/status.md` | Full suite green; user tags `vX.Y.Z` |

## Next-Step Inference

- `docs/status.md` missing → State **0** (`bootstrap`).
- `Active Release: None` → State **1** (`design`) — or `patch` for a bugfix once `docs/spec.md` exists.
- `State 1 (Design)` → read active `design.md`: if `Status` is not `LOCKED`, resume State **1** (`design`); if `LOCKED`, State **2** (`spec`).
- `State 2 (Spec/Delta)` → State **3** (`audit-spec`).
- `State 3 (Spec Audited)` → State **4** (`roadmap`).
- `State 4 (Roadmap)` → State **5** (`audit-roadmap`).
- `State 5 (Roadmap Audited)` → State **6** (`init-status`).
- `State 6+` → read active release `status.md`: any slice `IN_REVIEW` → State **8** (`gate <slice>`); else first slice `IN_PROGRESS` or `NOT_STARTED` → State **7** (`slice <slice>`); all slices `VERIFIED` (or `Current slice: None (ready for State 9)`) → State **9** (`close`).
- Missing or inconsistent state → report the mismatch and ask the user which state to run.

## Cross-Cutting Rules

- **Pure semantic filenames (no numeric prefixes):** `docs/workflow.md`, `docs/spec.md`, `docs/status.md`, and `docs/releases/vX.Y-<slug>/{design.md,delta.md,roadmap.md,status.md}`.
- **Versioning & tags:** release folders use `vX.Y-<slug>`; annotated SemVer Git tags use `vX.Y.0` for releases and `vX.Y.Z` (`Z > 0`) for patches.
- **Monotonic invariant IDs:** `INV-xx` IDs are never recycled. Keep the ID when revising (`[rev vX.Y]`); mark removals `DEPRECATED`.
- **Canonical read order:** `docs/status.md` (keep `Active Release` updated across States 1–9) → active `docs/releases/vX.Y-<slug>/` files → `docs/spec.md`.
- **Language matching:** write generated docs in the existing repository's documentation language (default to English for new repos).
- **Tool-agnostic:** never assume external skills or chat tools. Interactive clarification (e.g., `/grill-me`) is optional during audits (States 3 and 5). Fresh-context read-only subagents are also optional for audits (States 3, 5, and 8) when supported by the host; otherwise recommend a dedicated chat for high-risk gates.
- **Hybrid chat sessions:** keep `0 → 1 → 2 → 3`, `4 → 5 → 6`, and `7 ⇄ 8` (within the same slice) in the same chat. Recommend a **new chat** before `1` (`design` when starting a release from `IDLE`), `4` (`roadmap`), each `7` (`slice X.Y.N`), `9` (`close`), and each `patch`. Whenever an exit gate finishes and the next step crosses a chat boundary (after `3`, `6`, `8`, `9`, or `patch`) — or `/spec-anchor next` detects a boundary step in an ongoing chat — append a non-blocking 1-line hint recommending a new chat for the next command.
- **Safe Git policy:** never run `git commit`, `git tag`, or `git push` without explicit user confirmation. Output exact commands for the user to review and execute.
