# States 7–9 and Patch/Hotfix Fast-Track

## State 7 — Implement Slice `X.Y.N`

1. Read `docs/status.md` → active release `status.md` → current slice in `roadmap.md` → relevant sections of `delta.md` (if present) and `docs/spec.md`.
2. Implement **strictly** within the slice scope using minimal changes (YAGNI). Do not touch unrelated modules or future slices.
3. Add or update unit/integration tests for every new, changed, and regression-risk invariant in the slice.
4. Update the slice state in `docs/releases/vX.Y-<slug>/status.md` to `IN_REVIEW` (and `IN_PROGRESS` while mid-flight if needed).

**Exit gate:** slice code and tests are written within scope; status is `IN_REVIEW`.

## State 8 — Slice Verification Gate

1. Run the **full** automated test suite (not just new tests) to catch regressions against prior releases.
2. Audit the diff against `docs/spec.md`, `delta.md` (if present), and the slice scope (if the host supports read-only subagents, delegate the diff audit to a fresh-context subagent; otherwise recommend a dedicated chat for high-risk slices):
   - **Anti-drift rule:** fix deviations in code. Update `docs/spec.md` (and `delta.md`, if present) only for genuine specification gaps approved by the user.
3. Record exact verification output (pass/fail counts, checks, build results) in `docs/releases/vX.Y-<slug>/status.md`.
4. Mark the slice `VERIFIED` and advance the current slice pointer in `docs/releases/vX.Y-<slug>/status.md` (and `docs/status.md`; after the final slice, set `Current slice` to `None (ready for State 9)`).
5. Repeat States 7–8 until every slice in `roadmap.md` is `VERIFIED`.

**Exit gate:** full suite green, zero unapproved drift, slice marked `VERIFIED`. Append a 1-line hint recommending a **new chat** for the next slice (`/spec-anchor slice X.Y.(N+1)`) or State 9 (`/spec-anchor close`).

## State 9 — Release Close & Tagging

1. Run final end-to-end verification (full test suite, release build/package, manual smoke checks on target platforms).
2. Update any project version file (if applicable) to match `vX.Y.0`.
3. Freeze `docs/releases/vX.Y-<slug>/`:
   - Add an archive banner line (`> **Archived release:** vX.Y-<slug> (tag vX.Y.0)`) under the H1 title of `roadmap.md` and `status.md`.
   - Confirm `docs/spec.md` header records the newly implemented baseline version.
4. Update `docs/status.md`:
   - Move `vX.Y-<slug>` into **Release & Patch History** (`Type: release`, `Git Tag: vX.Y.0`, `Status: VERIFIED`).
   - Update **Last Verified Baseline** with exact test/build results.
   - Reset **Active Release** to `None`.
5. **Safe Git policy:** do not run `git commit`, `git tag`, or `git push` automatically. Provide the exact commands for user review:
   ```text
   git status
   git add <release-files>
   git commit -m "release: vX.Y.0 (<slug>)"
   git tag -a vX.Y.0 -m "Release vX.Y.0 (<slug>)"
   ```
   Append a 1-line hint recommending a **new chat** when starting the next release (`/spec-anchor design vX.Y-<slug>`) or a `patch`.

## Patch / Hotfix Fast-Track (`vX.Y.Z`)

Use this lane for small bugfixes that restore behavior already specified in `docs/spec.md` without adding features, states, or new contracts:

1. Do **not** create a folder under `docs/releases/`.
2. Fix the root cause minimally and add a regression test reproducing the bug.
3. Update `docs/spec.md` only if the bug exposed a genuine gap in the spec.
4. Run the full automated test suite (plus build/package check if relevant).
5. Append a row to **Release & Patch History** in `docs/status.md` (`Type: patch`, `Folder: —`, `Git Tag: vX.Y.Z`, `Status: VERIFIED`), note the fix summary, and update **Last Verified Baseline** in `docs/status.md` to `vX.Y.Z` with the latest test/build results.
6. Provide exact `git commit` and `git tag -a vX.Y.Z` commands for user review (do not run them without explicit confirmation). Append a 1-line hint recommending a **new chat** for the next release or `patch`.
