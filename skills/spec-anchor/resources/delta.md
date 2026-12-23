# Release Delta — `vX.Y-<slug>`

> **Baseline Git tag:** `vPrev`
> **Design source:** [`design.org`](./design.org)
> **Target spec:** [`docs/spec.md`](../../spec.md)

## 1. Contractual Delta

- **ADDED:** `<new features, states, contracts, or unlocked Out of Scope items>`
- **MODIFIED:** `<changed rules or contracts vs. vPrev>`
- **REMOVED:** `<deprecated/removed behaviors>`

## 2. Invariants Delta (`INV-xx`)

| ID | Change | Summary |
| --- | --- | --- |
| `INV-XX` | `ADDED` / `MODIFIED [rev vX.Y]` / `DEPRECATED` | `<testable invariant>` |

## 3. Migrations (Data, Config, Assets)

- `<schema version bumps, save-file migrations, config keys, or "None">`

## 4. Code & Test Impact Map

| Path | Action (`NEW` / `MODIFY` / `DELETE` / `UNCHANGED`) | Reason / Regression Risk |
| --- | --- | --- |
| `src/...` | `MODIFY` | `<summary>` |
| `tests/...` | `MODIFY` | `<existing INV-xx at risk or new test>` |
