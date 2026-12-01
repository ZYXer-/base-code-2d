---
name: sync-docs
description: Bring CHANGELOG.md, README.md, CLAUDE.md, BACKLOG.md, the docs/ references and every plan doc touched this session in line with what actually changed. Run at the end of every session, and during one when the docs have fallen behind.
---

# /sync-docs — Sync documentation

First, orient yourself to what has changed since the last sync:

1. Run `git status` and `git diff HEAD` to see modified files.
2. Read the most recent entry in `CHANGELOG.md`; its date tells you roughly when the docs were last in sync.
3. Run `git log --oneline --since="<that date>"` to catch commits not yet reflected in the docs.

Then review each file below against what actually changed, not just what happened in this session. For each file, either make the changes or explicitly confirm no changes are needed.

- `CHANGELOG.md` — the session log. If the most recent entry covers the same theme as this session, append to it and update its date rather than creating a new entry. A new entry only for a clearly separate piece of work. One bullet per change, saying what and why; no prose paragraphs.
- `README.md` — the overview for the repo's readers, and the file layout. Update if the layout, the stack, how to run it, or the status changed. No changelog content here.
- `CLAUDE.md` — working rules and key paths for Claude. Update if any rule, path, gate, test tier or status changed. A rule that caused a real mistake this session goes under **Traps**, one line with its pointer. Keep it short: reading order lives in `/onboard`, rules in `docs/decisions.md`. **Then count it**: `wc -w CLAUDE.md`. Above 1,600 words, say so in the report. Above 2,000 words, trim it now: move detail into the doc it belongs to (`docs/decisions.md`, `docs/style.md`, a current-state doc) and leave a one-line pointer; what every session needs, such as the test tiers and rules, stays. Ask the user only when it is not clear what can go.
- `BACKLOG.md` — open items only, ids `<TOPIC>-<N>`. Propose newly discovered items and add, under their topic, only those the user accepts; never add one unasked. When an item is finished, **delete it** rather than checking it off, once its rule is in `docs/decisions.md`, its story in `docs/decision-history.md`, its session in `CHANGELOG.md`, and its result in the repo. Check each claim has a home before deleting, and repoint anything that referenced it.
- `docs/decisions.md` — **binding rules only**, read in full every session. Each entry in the format its header states: a heading that states the rule, the rule and its reason in a few sentences, a pointer to the history. Add rules established this session; correct superseded ones. No narrative.
- `docs/decision-history.md` — rationale, rejected alternatives, postmortems, retired plan writeups. By topic, not by date. Anything trimmed from `decisions.md` or `CLAUDE.md` lands here if it is history.
- `docs/terminology.md` — canonical terms. Add new ones; update or remove stale ones.
- `docs/style.md` — style only, meaning how code and docs are written and how files are arranged, and how ESLint enforces it. Update if a style decision, a rule's severity or the lint setup changed. Anything else found there moves to its home: a rule to `docs/decisions.md`, setup to `README.md`, testing to `docs/testing.md`, how a part works to a current-state doc. Ask the user only when the home is unclear.
- `docs/testing.md` — the testing strategy beyond the tiers in `CLAUDE.md`. Update if the testing strategy changed or a review ran; describe what is true now.
- `test/README.md` — what the engine test suite covers and how to remove it downstream. Update if the suite's scope, commands, or removal steps changed; describe what is true now, not what happened.
- `docs/plans/plan-*.md` — every plan touched this session: **Updated** refreshed if its content changed, **Status** saying where the plan stands now, finished packages marked, anything that came up recorded in its "Things that came up" section. A finished plan is retired: its resolution folded into the current-state docs and `decision-history.md`, then the file removed once nothing in it would be lost.
- `.claude/skills/*/SKILL.md`, `.claude/agents/*.md` — update if a file was added, renamed or removed that a skill or agent reads, or if the session established a new step a skill should perform. `onboard`'s reading list and this file's list above are the usual places.

A session that produces a decision usually feeds both decision files: the *rule* goes in `decisions.md`, the *story* in `decision-history.md`, cross-linked. The test: "needed to avoid doing the wrong thing" goes to `decisions.md`; "needed to understand why things are this way" goes to `decision-history.md`.

The repo is public (`docs/decisions.md` §1): before finishing, check the changed files for email addresses, local file-system paths and private context.

List, in one line each, which files changed and which were confirmed unchanged, and the `CLAUDE.md` word count.

Do not commit here unless the user asked for a commit this session; if they did, commit with the CHANGELOG entry's heading (without the date) as subject and its bullets as body, and push only if asked.
