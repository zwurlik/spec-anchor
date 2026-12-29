# Workflow — <Project Name> (Spec-Anchor)

> Lean project-specific guide. For state procedures, audit checklists, and templates, use the `spec-anchor` skill (`/spec-anchor-help` for the quick card).

## Repository Conventions

- **Naming & Tagging:** release folders `docs/releases/vX.Y-<slug>/`, annotated SemVer Git tags `vX.Y.0` for releases and `vX.Y.Z` (`Z > 0`) for patches.
- **Invariants (`INV-xx`):** monotonic IDs, never recycled (derive the next ID from the highest existing `INV-xx` in `docs/spec.md`).
- **Commit / Tag:** `git commit`, `git tag`, and `git push` require explicit user review.
- **Chat sessions (hybrid):** keep `0–3`, `4–6`, and `7⇄8` (per slice) in the same chat; open a new chat before `1` (from `IDLE`), `4`, each `7`, `9`, and `patch` (see `spec-anchor` for audit options).

## Local Commands

- **Test suite:** `<test-command>`
- **Build / Package:** `<build-command>`
