# Testing

How this project keeps its tests cheap and reliable: fast and slow tests, the layout, how tests are written, the flakiness rules, run times and the log of reviews. The test tiers (commands, moments, budgets) and the "Test rules" live in `CLAUDE.md` "Stack and gate", not here. Read this file before writing or changing tests. `/review-test-strategy` sets it up and reviews it when a tier keeps overrunning its budget; its "Default strategy" is the starting point.

---

## What is tested, and what is not

The checks protect **the engine itself**, not games built on it (`docs/decisions.md` §4, "Tests are for the base code"). Two complementary checks, neither replacing the other:

- `npm run check-imports` (`tools/check-imports.mjs`) proves every relative import under `js/` *resolves* and carries a file extension. It runs first in `npm run lint`.
- The Playwright boot smoke test (`test/smoke.spec.mjs`) proves the modules *execute*: no uncaught or console errors during boot, every module served as JavaScript, the canvas renders, the render loop keeps ticking. What each assertion catches, how to run it and how to remove it downstream: `test/README.md`.

Assertions stay structural; no pixel snapshots (`docs/decisions.md` §4).

## Fast and slow

A test that needs a running server, a browser or a subprocess, or waits on real time beyond a fraction of a second, is **slow**. Here every Playwright `*.spec.mjs` file in `test/` is slow: it starts the dev server and a browser. Every other test is **fast**, well under a second. A slow test fails when its server is down; it never skips.

There are no fast tests yet; the linters (`check-imports`, ESLint) are the fast checks today.

## A layout that makes selection obvious

Fast tests mirror the source tree or sit beside the code, so the tests of a change are found by path. Slow tests sit in one file per feature in `test/`, each naming the source files it checks on a `Covers:` line, so one search finds them.

As found at setup:

- `test/smoke.spec.mjs` has no `Covers:` line. It checks the whole boot path, so it covers every change under `js/`, `index.htm`, `css/` and `nodeServer.js`.
- No fast tests and no runner for them exist. The first fast test settles where they live and what runs them (`node --test` needs no dependency); `CLAUDE.md`'s edit tier is updated then.

## Keeping tests cheap as they are written

- New behavior gets a fast test first; a slow test only for what needs a server, a browser or real time, and a browser test only for what only a browser can show.
- A new feature gets standard tests and adversarial ones: boundary conditions, malformed input, interactions with other features. Fast ones wherever the behavior allows.
- A fast test over 1 s is made fast or marked slow.
- A test does not hard-code data the user edits (content, catalogs, configuration): it reads the expectation from the data or brings its own fixture.

## Flakiness rules

A flaky test makes agents rerun everything, so flakiness is designed out, never rerun away. Each rule with its reason:

1. **A flake is a bug**, in the test or the code: find which side and fix that side. Loosen or drop a check only where it asserted something the product does not promise, and say so in the commit. No retries, no quarantine. *Otherwise the fix hides the bug.*
2. **Wait for the event the next step depends on**, never for time or for a proxy that can hold earlier; where nothing outside shows the state, the product exposes a test hook to wait on. *A proxy turns a sleep into a race.*
3. **Prove absence with a barrier:** wait for a later event that would have come after the forbidden one, then assert it never came. *A fixed wait cannot tell "absent" from "slow".*
4. **Get ready before you trigger:** subscribe from the moment a stream exists, register handlers before announcing. *Events do not wait for the observer.*
5. **Isolate each test:** its own names, ports, folders and settings, torn down after it; randomness seeded and the seed logged. *Leftovers make a result depend on run order; a logged seed makes a failure replayable.*
6. **No network beyond local servers:** no CDN, no real provider; pinned local copies and fakes. *The network is someone else's flake.*
7. **A timeout bounds a failure:** about ten times the usual duration, from a shared constant, its message naming what was awaited. Speed is never a pass/fail check. *A busy machine is slow, not wrong.*

Where the existing smoke test differs, as found at setup (not changed):

- It waits a fixed 1 s after load before checking for early failures, and a fixed 1.5 s between two canvas samples (rules 2 and 3).
- The engine has no test hook yet, so the smoke test observes the canvas from outside. Rule 2's hooks are allowed under the limits in `docs/decisions.md` §4, "Tests are for the base code".
- Its ignored console messages are matched by pattern (`/autoplay/i` and the like), not listed by exact message.
- Rule 5 does not apply as written: the suite reuses a dev server already running on port 8080 outside CI.

## Test hooks

Read-only state the engine exposes for tests to wait on, within the limits in `docs/decisions.md` §4. None yet.

## Run times

No runner and no time log yet: the agent notes how long each tier run takes (`CLAUDE.md`, "Test rules").

## Reviews

One line per `/review-test-strategy` review: date, trigger, what changed, tests pruned.

None yet.
