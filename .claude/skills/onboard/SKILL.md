---
name: onboard
description: Session onboarding - reads the repo's binding docs and open work, summarizes the latest change and the backlog, and proposes the next work package. Run at the start of every session. Read-only.
---

# /onboard — Session onboarding

`CLAUDE.md` is already loaded into your context (and `MEMORY.md`, where one exists); do **not** re-read them. This skill reads and reports; it changes nothing.

Read only these files:

1. `CHANGELOG.md` — **top entry only**: what changed most recently.
2. `docs/decisions.md` — **all of it**: the binding rules that govern future work. (Do *not* read `docs/decision-history.md`; it is grep-on-demand reference material.)
3. `docs/terminology.md` — **all of it** (short): canonical terms to use consistently.
4. `docs/style.md` — **all of it** (short): rules for code, docs and file structure, and how ESLint enforces them.
5. `BACKLOG.md` — **all of it**: open work items.
6. `git status --porcelain` — compare the changed files with `CHANGELOG.md`'s top entry; if `CHANGELOG.md` itself is not among them, nothing is synced. Changes it accounts for are synced and waiting for a commit, a normal state where commits are made on request. Changes it does not account for mean the previous session ended without `/sync-docs`.

After reading, respond with:

- One sentence on the most recent change.
- Open work from `BACKLOG.md`: the items with their ids, grouped by topic, each id followed by a few words saying what it is.
- If the tree was dirty, one line: ready to commit, or which changes need `/sync-docs` first.
- End with exactly this line, and only when there is open work: `Next up: <ID> (<what it is>) — <one clause on the next step>. Should I start on it?` Name one item: the one a careful colleague would pick next (an explicit "next" in a plan doc, then the backlog's order, then the last changelog entry's unfinished thread). A short affirmative from the user means start on it, with no further confirmation.

Keep the response to 16–20 lines total.
