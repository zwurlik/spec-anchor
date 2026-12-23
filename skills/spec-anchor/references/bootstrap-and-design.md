# States 0–1: Bootstrap and Release Design

## State 0 — Repository Bootstrap (once per repo)

Create the baseline layout from `../resources/`:

1. Create directories `docs/` and `docs/releases/`.
2. Copy and adapt templates (matching the repository's documentation language; default English):
   - `../resources/workflow.md` → `docs/workflow.md` (fill in local test/build commands and next `INV-xx` ID).
   - `../resources/status-global.md` → `docs/status.md`.
   - `../resources/spec-anchor-rule.md` → `.agents/rules/spec-anchor.md` (keep it version-agnostic; never hardcode release-specific scope or limits).
3. Do not create `docs/spec.md` yet; wait for State 2 of the first release.

**Exit gate:** `docs/workflow.md`, `docs/status.md`, `docs/releases/`, and `.agents/rules/spec-anchor.md` exist and reference real local commands.

## State 1 — Release Design (`vX.Y-<slug>`)

1. Choose the release folder name using short SemVer + slug (e.g., `v1.0-mvp`, `v1.1-polish`, `v2.0-multiplayer`).
2. Create `docs/releases/vX.Y-<slug>/design.org` from `../resources/design.org`.
3. Capture iteratively with the user:
   - Goal and problem statement for this release only.
   - `LOCKED` decisions (for `v1.1+`, explicitly list any overrides to prior `LOCKED` decisions or previously `Out of Scope` items).
   - Explicit `Out of Scope` (YAGNI) boundaries.
   - Conceptual architecture / UX notes needed to write the delta.
4. Do not touch `docs/spec.md`, code, or tests in this state.

**Exit gate:** all release decisions are `LOCKED`, overrides are explicit, and `Out of Scope` is defined.
