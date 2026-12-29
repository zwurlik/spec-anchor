---
name: spec-anchor-help
description: >-
  Quick reference for Spec-Anchor states, docs layout, `/spec-anchor` commands,
  and current repo status, plus an optional interactive workflow state diagram.
  One-shot display. Use for /spec-anchor-help, "/spec-anchor-help diagram",
  "spec-anchor help", "show spec-anchor diagram", "how do I use spec-anchor".
argument-hint: "[diagram]"
---

# Spec-Anchor Help

One-shot helper in the user's conversation language. **Read-only on the
repository:** never edit repo files, change workflow state, or run mutating git
commands.

## Invocation & Modes

- **Default (`/spec-anchor-help` or no argument):** display the concise
  reference card below (State Flow + `docs/` Layout + Commands table + Golden
  Rules + **This Repository** footer). Do **not** write any files or artifacts.
- **Diagram (`/spec-anchor-help diagram` or natural-language request for a
  workflow diagram/flowchart):** run the **Contextual Check** first, then:
  - **When Generative UI / inline HTML artifacts are available (e.g., Antigravity):**
    1. Read `./resources/state-flow.html` and replace **only** the
       `REPO_CONTEXT` object (`nextState`, `filter`, `summary`, `command`)
       with the detected repository state — leave the fixed English widget UI
       unchanged.
    2. Write the updated HTML to
       `<Artifact Directory>/spec-anchor-state-flow.html` with
       `UserFacing: true` and `RequestFeedback: false`.
    3. Reply concisely in the user's conversation language with
       `<agent-embed src="file:///<artifact-path>/spec-anchor-state-flow.html"></agent-embed>`
       followed **only** by the 1–2 line **This Repository** footer (do not
       repeat the full reference table).
  - **Fallback (when Generative UI / inline HTML artifacts are unavailable):**
    output the **Mermaid Fallback Diagram** below (attaching `class <nodeId> current`
    to the inferred `nextState` node) followed **only** by the 1–2 line
    **This Repository** footer.

## Contextual Check (Before Replying)

Inspect repository files read-only to build both the **This Repository** footer
and (in diagram mode) `REPO_CONTEXT`:

- **`docs/status.md` missing:**
  - Footer (1 line): note that Spec-Anchor is not bootstrapped yet and recommend
    `/spec-anchor bootstrap`.
  - `REPO_CONTEXT`: `nextState: '0'`, `filter: 'initial'`,
    `summary: 'Not bootstrapped'`, `command: '/spec-anchor bootstrap'`.
- **`docs/status.md` exists:** read it (plus `docs/spec.md` header/existence,
  active `design.md` during State 1 for `DRAFT` vs `LOCKED`, active `delta.md`
  existence, and active release `status.md` during States 6–8 for `IN_REVIEW`
  vs `NOT_STARTED`/`IN_PROGRESS`/all `VERIFIED`) and append a 2-line
  **This Repository** footer reporting **Active Release** (its `State` during
  States 1–5 and `Current slice` during States 6–8, or **Last Verified
  Baseline** when `None`) and the single next recommended `/spec-anchor <command>`
  command. Map `REPO_CONTEXT` as follows:
  - `Active Release: None` & `docs/spec.md` missing → `nextState: '1'`,
    `filter: 'initial'`, `summary: 'Bootstrapped · Active: None'`,
    `command: '/spec-anchor design v1.0-<slug>'`.
  - `Active Release: None` & `docs/spec.md` exists → `nextState: 'IDLE'`,
    `filter: 'all'`, `summary: 'Active: None · Baseline: <tag>'`,
    `command: '/spec-anchor design <vX.Y-slug> (or patch)'`.
  - `State 1 (Design)` → `design.md` not `LOCKED`: `nextState: '1'`,
    `command: '/spec-anchor design'`; `LOCKED`: `nextState: '2'`,
    `command: '/spec-anchor spec'`.
  - `State 2 (Spec/Delta)` → `nextState: '3'`,
    `command: '/spec-anchor audit-spec'`.
  - `State 3 (Spec Audited)` → `nextState: '4'`,
    `command: '/spec-anchor roadmap'`.
  - `State 4 (Roadmap)` → `nextState: '5'`,
    `command: '/spec-anchor audit-roadmap'`.
  - `State 5 (Roadmap Audited)` → `nextState: '6'`,
    `command: '/spec-anchor init-status'`.
  - `State 6+` → read release `status.md`: any slice `IN_REVIEW` →
    `nextState: '8'`, `command: '/spec-anchor gate <X.Y.N>'`; else first
    `IN_PROGRESS` or `NOT_STARTED` → `nextState: '7'`,
    `command: '/spec-anchor slice <X.Y.N>'`; all `VERIFIED` (or
    `Current slice: None (ready for State 9)`) → `nextState: '9'`,
    `command: '/spec-anchor close'`.
  - For active releases (States `1–9`), set `filter: 'next'` if `delta.md`
    exists or `docs/spec.md` already has an implemented baseline other than
    `None`; otherwise set `filter: 'initial'`. Set `summary` concisely (e.g.,
    `'v1.1-polish · Slice 1.1.2 IN_REVIEW'`).

## State Flow

```text
0 bootstrap ─► IDLE ──(vX.Y)──► 1 design (DRAFT↻LOCKED) ─► 2 spec/delta ◄─► 3 audit-spec
               ▲  │                                                               │
         (vX.Y.Z) (bug)                                                           ▼
               │  ▼   9 close ◄── [7 slice ◄─► 8 gate] ◄── 6 init ◄── 5 audit ◄─► 4 roadmap
             Patch       │
               └─────────┘ (Active Release: None)
```

Run `/spec-anchor-help diagram` for an interactive state flowchart highlighting this repo's current step.

## `docs/` Layout

- **Living truth:** `docs/spec.md` (binding contract), `docs/status.md`
  (dashboard: active release + history), `docs/workflow.md` (repo-specific
  commands & conventions).
- **Per-release package (frozen at tag `vX.Y.0`):**
  `docs/releases/vX.Y-<slug>/{design.md, delta.md, roadmap.md, status.md}`
  (`delta.md` is used on every release after `docs/spec.md` exists).

## Workflow States & Commands

Run `/spec-anchor next` (or `/spec-anchor`) to auto-detect the next step with confirmation; numeric shortcuts `0–9` and natural-language prompts also work.

| State | Purpose | Command |
| --- | --- | --- |
| **0** | Repo bootstrap (`docs/` + local rule) | `/spec-anchor bootstrap` |
| **1** | Release design (`LOCKED` / `Out of Scope`) | `/spec-anchor design v1.1-polish` |
| **2** | Draft `docs/spec.md` (or `delta.md` + spec update) | `/spec-anchor spec` |
| **3** | Audit delta vs. `git diff <prev-tag> -- docs/spec.md` | `/spec-anchor audit-spec` |
| **4** | Draft vertical-slice `roadmap.md` (delta only) | `/spec-anchor roadmap` |
| **5** | Audit roadmap coverage & dependencies | `/spec-anchor audit-roadmap` |
| **6** | Init release `status.md` + update `docs/status.md` | `/spec-anchor init-status` |
| **7** | Implement slice `X.Y.N` (scope-locked) | `/spec-anchor slice 1.1.1` |
| **8** | Slice verification gate + full regression | `/spec-anchor gate 1.1.1` |
| **9** | Close release, freeze folder, propose tag | `/spec-anchor close` |
| **Patch** | Bugfix restoring existing spec (no release folder) | `/spec-anchor patch <bug>` |

## Golden Rules

1. **Delta before spec edit (after initial spec):** map impact in `delta.md` first, update `docs/spec.md` in-place, and audit with `git diff <prev-tag> -- docs/spec.md`.
2. **Monotonic `INV-xx` IDs:** never recycle IDs; mark revisions `[rev vX.Y]` and removals `DEPRECATED`.
3. **Anti-drift + full regression:** fix audit deviations in code (update `docs/spec.md` only for real gaps) and run the full test suite on every gate.
4. **Safe Git policy:** `git commit`, `git tag`, and `git push` are always reviewed and executed by the user.
5. **Hybrid chat sessions:** keep `0–3`, `4–6`, and `7⇄8` (per slice) in the same chat; open a new chat before `1` (from `IDLE`), `4`, each `7`, `9`, and `patch` (fresh-context audit optional on `3/5/8`).

## Mermaid Fallback Diagram

Use only in `/spec-anchor-help diagram` when Generative UI / inline HTML artifacts
are unavailable. Mark the inferred `nextState` node (`S0`, `IDLE`, `S1`–`S9`, or
`PATCH`) with `class <nodeId> current`:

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
  classDef current stroke-width:3px
```
