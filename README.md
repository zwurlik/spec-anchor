# Spec-Anchor

An Antigravity plugin for iterative, multi-release software development using the **Spec-Anchor + Vertical Slices** workflow.

It separates **living system truth** (`docs/spec.md`, `docs/status.md`) from **immutable per-release packages** (`docs/releases/vX.Y-<slug>/`), so every new release computes an explicit change delta and impact map before updating the specification and slicing implementation.

## What's Included

**Skills only** — no global `always_on` rules are injected into repositories that do not use Spec-Anchor.

- **`spec-anchor`** — On-demand workflow runner with phase references and templates for States `0–9` plus a `Patch/Hotfix` fast-track lane.
- **`spec-anchor-help`** — One-shot reference card (`/spec-anchor-help`) with a compact ASCII flow and contextual read-only summary of `docs/status.md`, plus `/spec-anchor-help diagram` for an interactive state flowchart highlighting the repo's current step (with Mermaid fallback).

## Installation

Copy or clone this directory into your global Antigravity plugins folder:

- **macOS / Linux:** `~/.gemini/config/plugins/spec-anchor/`
- **Windows:** `%USERPROFILE%\.gemini\config\plugins\spec-anchor\`

Antigravity discovers the plugin automatically on the next turn. You can toggle it anytime from **Customizations → Plugins**.

## Repository `docs/` Layout

```text
docs/
├── workflow.md                  # Lean project-specific guide
├── spec.md                      # Living Spec: single source of truth
├── status.md                    # Global dashboard (active release + history)
└── releases/
    └── vX.Y-<slug>/             # Frozen at Git tag vX.Y.0
        ├── design.md            # Release concept, LOCKED decisions, Out of Scope
        ├── delta.md             # Change spec & Impact Map (after initial spec)
        ├── roadmap.md           # Vertical slices covering only the delta
        └── status.md            # Release progress & verification log
```

Small bugfixes that restore already-specified behavior use the **Patch/Hotfix** lane: no folder under `docs/releases/`, just fix + regression test + history row in `docs/status.md` + tag `vX.Y.Z`.

## Workflow State Flow

```mermaid
flowchart LR
  S0["0 · Bootstrap"] -->|ready| IDLE(["IDLE (Active: None)"])
  IDLE -->|vX.Y| S1["1 · Design"]
  S1 -.->|DRAFT| S1
  S1 -->|LOCKED| S2["2 · Spec / Delta"]
  S2 --> S3["3 · Audit Spec"]
  S3 -.->|"Gap / diff"| S2
  S3 -->|OK| S4["4 · Roadmap"]
  S4 --> S5["5 · Audit Roadmap"]
  S5 -.->|"Gap / cycles"| S4
  S5 --> S6["6 · Init Status"]
  subgraph LOOP["Vertical Slices Loop (X.Y.N)"]
    S7["7 · Slice (IN_REVIEW)"] --> S8["8 · Gate (VERIFIED)"]
    S8 -.->|"Fail / next slice"| S7
  end
  S6 --> S7
  S8 -->|All VERIFIED| S9["9 · Close (tag vX.Y.0)"]
  S9 -->|"Active: None"| IDLE
  IDLE -.->|Bugfix| PATCH["Patch / Hotfix"]
  PATCH -.->|vX.Y.Z| IDLE
```

## Quickstart

- **Show cheat-sheet & current repo state:** `/spec-anchor-help`
- **Show interactive state flowchart:** `/spec-anchor-help diagram`
- **Auto-detect next step (with confirmation):** `/spec-anchor next` (or `/spec-anchor`)
- **Bootstrap a new repository:** `/spec-anchor bootstrap`
- **Plan the next release:** `/spec-anchor design v1.1-polish` → `/spec-anchor spec` → `/spec-anchor audit-spec` → `/spec-anchor roadmap` → `/spec-anchor audit-roadmap` → `/spec-anchor init-status`
- **Run a slice:** `/spec-anchor slice 1.1.1` → `/spec-anchor gate 1.1.1`
- **Close a release:** `/spec-anchor close`
- **Patch / hotfix:** `/spec-anchor patch <bug>`

Numeric shortcuts (`0–9`) and natural-language prompts also work.

## Recommended Chat Sessions (Hybrid)

Keep related turns together while resetting context at major phase boundaries (the skill prints a 1-line hint when crossing one):

- **Same chat:** `0 → 1 → 2 → 3` (bootstrap/design/spec/audit), `4 → 5 → 6` (roadmap/audit/init), and `7 ⇄ 8` within the same slice.
- **New chat:** before `1 design` (from `IDLE`), `4 roadmap`, each `7 slice X.Y.N`, `9 close`, and every `patch`.
- **Fresh audits (optional):** on States `3`, `5`, and `8`, delegate verification to a fresh-context read-only subagent if your host supports it (otherwise use a dedicated chat for high-risk gates).

## Design Principles

- Pure semantic filenames (no numeric prefixes)
- Monotonic invariant IDs (`INV-xx`, never recycled)
- Tool-agnostic and language-matching (adapts generated docs to the repository's existing language)
- Safe Git policy (never runs `git commit`, `git tag`, or `git push` without explicit confirmation)
