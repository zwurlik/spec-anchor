# Workflow — <Project Name> (Spec-Anchor Multi-Release)

> Lean project-specific guide. For detailed procedures, audit checklists, and templates, use the `spec-anchor` skill.

## `docs/` Layout

```text
docs/
├── workflow.md                  # This guide (project-specific)
├── spec.md                      # Living Spec: single source of truth
├── status.md                    # Global dashboard (active release + history)
└── releases/
    └── vX.Y-<slug>/             # Release package (frozen at tag vX.Y.Z)
        ├── design.org           # Concept, LOCKED decisions, and Out of Scope
        ├── delta.md             # Change spec & Impact Map (v1.1+)
        ├── roadmap.md           # Vertical slices covering only the delta
        └── status.md            # Release progress and verification log
```

## Development Cycle

1. **New release (`1 → 9`):** `design.org` (State 1) → `delta.md` + in-place `docs/spec.md` update (State 2) → audit via `git diff <prev-tag> -- docs/spec.md` (State 3) → `roadmap.md` for delta only (States 4–5) → init release `status.md` + update `docs/status.md` (State 6) → slice implementation & verification gates (States 7–8) → close, freeze folder, and tag `vX.Y.Z` (State 9).
2. **Patch / Hotfix fast-track (`vX.Y.Z`):** for bugfixes restoring behavior already specified in `docs/spec.md`, create no folder under `docs/releases/`; apply fix + regression test, update `docs/spec.md` only for genuine gaps, log a row in `docs/status.md`, and tag `vX.Y.Z`.

## Repository Conventions

- **Naming & Tagging:** release folders `docs/releases/vX.Y-<slug>/`, annotated SemVer Git tags `vX.Y.Z`.
- **Invariants (`INV-xx`):** monotonic IDs, never recycled. Next available ID: **`INV-01`**.
- **Commit / Tag:** `git commit`, `git tag`, and `git push` require explicit user review.

## Local Commands

- **Test suite:** `<test-command>`
- **Build / Export:** `<build-command>`
