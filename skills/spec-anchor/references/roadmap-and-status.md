# States 4–6: Slice Roadmap, Audit, and Release Status Initialization

## State 4 — Draft Slice Roadmap

1. Read `docs/releases/vX.Y-<slug>/delta.md` (or `docs/spec.md` directly for the initial baseline release) and `docs/spec.md`.
2. Create `docs/releases/vX.Y-<slug>/roadmap.md` from `../resources/roadmap.md`, slicing **only the release delta** (not already-implemented baseline features) into dependency-ordered vertical slices (`Slice X.Y.1`, `Slice X.Y.2`, ...).
3. For each slice specify:
   - Goal.
   - Scope / files involved (source + tests).
   - Dependencies on prior slices.
   - New or modified invariants (`INV-xx`).
   - **Regression-risk invariants** (existing `INV-xx` that could break).
   - Concrete verification criteria.
4. Update **Active Release** in `docs/status.md` to `State 4 (Roadmap)`.
5. Do not modify `design.md`, `delta.md`, or `docs/spec.md`.

**Exit gate:** complete draft `roadmap.md` strictly scoped to the release.

## State 5 — Roadmap Audit

Verify before moving on (if the host supports read-only subagents, delegate this audit to a fresh-context subagent to avoid author confirmation bias):

1. Every entry in `delta.md`'s Impact Map (or every subsystem/contract in `docs/spec.md` for the initial baseline release) is owned by at least one slice.
2. Every new or revised `INV-xx` is covered by a slice and a test.
3. Every existing `INV-xx` touched by modified files is listed under regression-risk invariants.
4. No circular dependencies and no scope creep beyond `docs/spec.md`.

Resolve gaps with the user if needed (optionally using `/grill-me`). Update **Active Release** in `docs/status.md` to `State 5 (Roadmap Audited)`.

**Exit gate:** 100% delta and invariant coverage with acyclic slice ordering.

## State 6 — Initialize Release Status

1. Inspect the real repository state (`src/`, `tests/`, existing passing suite baseline).
2. Create `docs/releases/vX.Y-<slug>/status.md` from `../resources/status-release.md`:
   - List every slice from `roadmap.md` initialized to `NOT_STARTED` (or its real verified state).
   - Record the current slice, baseline verification result, and open notes/prerequisites.
3. Update `docs/status.md`: set **Active Release** to `vX.Y-<slug>` with `State: State 6 (Ready for Implementation)`, `docs/releases/vX.Y-<slug>/status.md`, and the current slice.
4. Do not modify `design.md`, `delta.md`, `docs/spec.md`, or `roadmap.md`.

**Exit gate:** both `docs/status.md` and release `status.md` reflect objective repo reality. Append a 1-line hint recommending a **new chat** for the current slice (`/spec-anchor slice <X.Y.N>`).
