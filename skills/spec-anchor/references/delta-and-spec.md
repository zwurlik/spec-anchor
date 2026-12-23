# States 2–3: Delta, Living Spec Update, and Audit

## State 2 — Draft Spec (MVP) or Delta + Spec Update (`v1.1+`)

### Case A: First release (MVP, no `docs/spec.md` yet)

1. Read `docs/releases/v1.0-<slug>/design.org` and inspect the repository rules, layout, and assets.
2. Draft `docs/spec.md` as the binding technical contract covering platform parameters, subsystem boundaries, state machines, data contracts, monotonic invariants (`INV-01..INV-NN`), and `src/` / `tests/` structure.
3. No `delta.md` is needed for the initial baseline.
4. Do not modify `design.org`.

### Case B: Subsequent release (`vX.Y-<slug>`)

1. Read `docs/releases/vX.Y-<slug>/design.org`, the current `docs/spec.md` (still pinned to the previous baseline), `docs/status.md` (baseline tag), and inspect the real code and tests.
2. Create `docs/releases/vX.Y-<slug>/delta.md` from `../resources/delta.md` **before** editing `docs/spec.md`:
   - **Baseline Git tag** (e.g., `v1.0.0`).
   - **Contractual delta:** `ADDED`, `MODIFIED`, `REMOVED` sections, unlocked `Out of Scope` items.
   - **Invariants delta:** keep IDs monotonic (new IDs start after the highest existing `INV-xx`; revised invariants keep their ID tagged `[rev vX.Y]`; removed invariants are marked `DEPRECATED`, never recycled).
   - **Migrations:** data schema, config, save-file, or asset changes.
   - **Impact Map:** exact files to create, modify, or leave untouched, plus regression tests to update and new tests to add.
3. Update `docs/spec.md` in-place to the target `vX.Y` state (update its implemented-baseline / target header line).
4. Do not modify `design.org` or code.

**Exit gate:** `delta.md` (for `v1.1+`) has a complete Impact Map and `docs/spec.md` reflects the target release cleanly.

## State 3 — Delta & Spec Audit

1. Cross-check:
   - Every `LOCKED` decision and override in `design.org` is reflected in `docs/spec.md` (and `delta.md`).
   - Every `Out of Scope` item is respected (zero speculative features).
   - For `v1.1+`, run `git diff <prev-tag> -- docs/spec.md` and confirm every hunk is accounted for in `delta.md` (no silent contract changes).
   - Every invariant ID is monotonic and testable; no contradictory rules remain in `docs/spec.md`.
2. If ambiguities or design trade-offs surface, resolve them with the user (optionally using `/grill-me`).
3. Update `design.org` only if a genuinely new conceptual decision is agreed upon.

**Exit gate:** `design.org`, `delta.md`, and `git diff <prev-tag> -- docs/spec.md` are mutually consistent.
