# CLAUDE.md — 2D Game Engine Base Code

This is a browser-based 2D game engine built in vanilla JavaScript and Canvas, developed over ~10 years. It is used as a starting point for game jams, game prototypes, and technical prototypes. There is no build step — it runs directly via a small Express dev server.

## Session entry points

- `/onboard` — start of every session. Reads the docs in the right order and reports open work.
- `/sync-docs` — end of every session, and whenever the docs have fallen behind. Brings every doc back in line with what changed.
- `/requirements-elicitation` — before a plan is written: a guided brain dump until the requirements and gaps are clear.
- `/create-plan-doc` — when a piece of work spans more than one session; usually after `/requirements-elicitation`.
- `/run-plan` — implement an approved plan to the end, one `plan-worker` subagent per work package.
- `/update-from-template` — pull improvements to these skills and base files from the template (see the last section).

If a session starts without `/onboard`, run it before doing anything else. If a session is ending without `/sync-docs`, run it. Do not skip either because the task looks small. The others are started by the user; suggest one when it fits.

## Key paths

- `docs/decisions.md` — binding rules, read in full every session
- `docs/decision-history.md` — why those rules exist; grep on demand
- `docs/terminology.md` — canonical terms
- `docs/style.md` — code style and how ESLint enforces it
- `docs/testing.md` — the testing strategy beyond the tiers; read before writing or changing tests
- `docs/plans/` — plan docs, `plan-YYYY-MM-DD-<topic>.md`; create it when missing (git does not keep an empty folder)
- `js/core/` — engine core; `js/utils/` — utilities by topic; `js/demos/` — demo scenes
- `test/` — engine boot smoke test (base-code only); `tools/` — `check-imports.mjs`
- `BACKLOG.md` — open work; `CHANGELOG.md` — what changed, newest first
- `tmp/` — git-ignored scratch space; create it when missing on a fresh clone

## Working rules

- **Public repo.** This repo is published on GitHub: no personal details about the author or their machine (email addresses, local file-system paths, private context) in any file; the author's name stays only in `LICENSE.md` and `package.json`. Claude's memory holds only personal notes about the user (preferences, personal context, anything that must not be public); nothing about this project, which lives here (`docs/decisions.md` §1, "The repo is public").
- **Ids.** A backlog item is `<TOPIC>-<N>` (uppercase topic word, counted within the topic, never reused), listed in `BACKLOG.md`. A plan is its file, `docs/plans/plan-YYYY-MM-DD-<topic>.md`, with work packages `WP1`, `WP2`, … local to it, each naming the backlog item it serves. Every id in a message to the user carries a few words saying what it is, at least once per message. Never a bare id.
- **Docs are in English**, written for developers using or maintaining the engine and the coding agents that work on it. Short and complete: drop words, never information.
- **Commit discipline:** Claude commits when the user asks, usually after `/sync-docs` so the commit carries the docs, with a message built from the CHANGELOG entry; never pushes without being asked.
- **Language servers:** the `typescript-lsp` plugin, installed at user scope, for this repo's language (JavaScript). If the LSP tool is missing or a go-to-definition fails, tell the user rather than working around it.
- **This file stays under 2,000 words** (`wc -w CLAUDE.md`); `/sync-docs` warns from 1,600 and trims past 2,000, moving detail into `docs/` and leaving a pointer. It orients and points; rules live in `docs/decisions.md`.

## How to Run

```bash
npm install      # only needed once
npm start
```
Then open `http://localhost:8080` in a browser. The entry point is `index.htm`.

## Architecture Overview

### Entry Point
- `index.htm` — Creates the canvas, loads Howler.js and ES6 modules
- `js/main.js` — Calls `Game.start()` on document ready
- `js/Settings.js` — All tunable parameters (canvas size, timing, debug flags, etc.)
- `js/Resources.js` — Centralized registry of all image, font, and sound assets
- `js/Scenes.js` — Defines `INITIAL_SCENE` and `SCENE_AFTER_LOADING`
- `js/CustomPreloading.js` — Hook for game-specific preload logic

### Core Systems (`js/core/`)
| File | Role |
|---|---|
| `Game.js` | Main game loop (`requestAnimationFrame`), orchestrates all subsystems |
| `SceneManager.js` | Scene lifecycle: `show()`, `hide()`, `update()`, `draw()`, `resize()` |
| `Viewport.js` + `canvas.js` | Canvas setup, responsive resizing, pixel ratio, fullscreen |
| `Img.js` | Image drawing: `drawSprite`, `drawSpriteScaled`, transforms |
| `Clock.js` | Delta time, timed callbacks: `countdown`, `doFor`, `repeatEvery` |
| `Sound.js` + `SoundInstance.js` | Audio via Howler.js; per-instance control via sound IDs and `SoundInstance` wrapper |
| `PerformanceMonitor.js` | FPS + per-stage timing display |
| `PageVisibility.js` | Pause on browser blur |
| `Tooltip.js` | Tooltip rendering |
| `GlobalControls.js` | Global keyboard shortcuts (F11=fullscreen, P=pause, M=mute, Q=particles) |

### Input (`js/core/input/`)
- `Keyboard.js` — Key press/release with key constants; `isPressed(keyCode)`, event handlers
- `Mouse.js` — Multi-button, hover areas, scroll, touch, drag-and-drop; `pos` Vec2 export

### Preloading (`js/core/resourcePreloading/`)
Staged loading with weighted percentages: Images (30%) → Pixel fonts (5%) → Web fonts (10%) → Sounds (15%) → Fake delay (40%).

### Utilities (`js/utils/`)
Grouped into six topic subfolders (`geometry/`, `data/`, `animation/`, `rendering/`, `gui/`, `gameplay/`); the module-by-module table is in `README.md`, "Utilities". Import paths are relative; `npm run check-imports` verifies they all resolve.

### Scenes (`js/` and `js/demos/`)
- `js/LoadingScene.js` — Loading bar, transitions to `SCENE_AFTER_LOADING` when done
- `js/IngameScene.js` — Template for main gameplay (replace for actual games)
- `js/EmptyScene.js` — Blank scene template
- `js/PauseScreen.js` — Pause overlay
- `js/demos/DemoMenuScene.js` — Menu for demo scenes (current default after loading)
- `js/demos/Demo.js` — Comprehensive feature showcase
- `js/demos/DemoParticlesScene.js`, `DemoSoundScene.js`, `DemoBox2dScene.js` — Focused feature demos
- `js/demos/OldDemoScene.js` — Legacy demo, slated for removal (DEMO-5)

### Third-Party Libraries (`js/libs/`)
- Howler.js 2.2.4, Box2D, FontFaceObserver, polygon offset

## Conventions

- **No build step.** Pure ES6 modules, `import`/`export` throughout. Do not introduce bundlers or transpilers without discussion.
- **Scenes** are plain objects with lifecycle methods `show()`, `hide()`, `update(delta)`, `draw()`, `resize()`. Create new scenes by following `EmptyScene.js`.
- **Canvas context** is imported as `c` from `js/core/canvas.js`. Draw calls go directly on `c`.
- **Delta time** is imported as `delta` from `js/core/Clock.js` (seconds).
- **Assets** must be registered in `js/Resources.js` before use.
- **Settings** live in `js/Settings.js`. Do not hard-code tunable values elsewhere.
- **Global keyboard shortcuts** go in `js/GlobalControls.js`.

## Stack and gate

Vanilla JavaScript (ES6 modules, no build step) on Canvas; Express dev server; ESLint and a Playwright boot smoke test. Run with `npm install`, `npm start` (details in `README.md`). The gate: a component's work is done when its component tier passes; the full tier runs before a push to GitHub or a copy for a new game, and at the end of a plan.

### Test tiers

| Tier | Moment | Command | Budget |
|---|---|---|---|
| edit | after each change (the edits that belong together) | `npm run check-imports` and `npx eslint <changed files>`; the fast tests of the code changed (none exist yet) | 15 s, never raised |
| component | a component done | `npm run lint`, then `npm test` (the boot smoke test covers every component) | about 90 s |
| full | before a push or a copy for a new game, at the end of a plan, or when asked | `npm run lint && npm test` | not set yet |

### Test rules

- Pick the tests from the change: changed code, its mirrored tests; changed shared code, the tests of its users, found by searching imports and `Covers:` lines; only docs, comments or config the tests do not read, no tests.
- Fast before slow, narrow before wide: one test file, then its folder, then the feature's slow file. Stop widening when the change is covered.
- Stop at the first failure while iterating, and keep output quiet: test output costs context as well as time.
- On a failure: read the output, fix, run the failed test alone, then its file. Never rerun an unchanged failure, and never rerun a passing run unchanged.
- Ask before long runs, giving the estimated time: repeated or exploratory runs, the full tier outside its moments, any other run likely over 3 minutes. With nobody to ask, do not start them; record what would have run. A run over 2 minutes needs a shell timeout above 120 s.
- Note how long each tier run takes; an overrun goes under "Run times" in `docs/testing.md` (date, tier, seconds), so a repeat shows across sessions. One slow run on a busy machine is not an overrun; a tier that keeps overrunning its budget is: suggest `/review-test-strategy` and wait.
- Say which tests ran and why when reporting a change.
- Read `docs/testing.md` before writing or changing tests.

## Known Issues / Status

- The dev server's `app.get("/{*path}")` fallback in `nodeServer.js` returns `index.htm` (`text/html`) for missing files, so a bad module path surfaces as a MIME-type error rather than a 404. `npm run check-imports` catches this class of break at lint time; narrowing the fallback itself is tracked as INF-8.
- `npm run lint` runs clean (0 errors, 0 warnings) as of 2026-09-30; keep it that way. Unused stub arguments are prefixed with `_` (e.g. `Humanoid.draw(_direction, _x, _y)`), which the `no-unused-vars` rule ignores.
- Documentation was essentially nonexistent before June 2026 — docs are being built up incrementally.

## Useful Commands

```bash
npm run lint            # import-path check, then ESLint
npm run check-imports   # import-path check on its own
npm test                # Playwright engine boot smoke test
git log --oneline -10   # recent history
```

`npm run lint` runs `tools/check-imports.mjs` **before** ESLint: there is no build step, so nothing rewrites import paths when a module moves, and ESLint does not resolve specifiers. Any relative import under `js/` that does not resolve — or that omits its file extension — fails the run.

## Traps

Rules that have already caused a real mistake, each with its pointer. `/sync-docs` adds to it.

- **Moving a module** means rewriting the relative imports inside it too, not only those pointing at it; run `npm run lint` after any move (`docs/decisions.md` §4, "`js/utils/` is grouped into six topic subfolders").
- **An "unused" import of a `js/libs/` bundle may be load-bearing**; never delete one to satisfy ESLint (`docs/decisions.md` §3, "Library globals come from side-effect imports").

## Template

Brought up to the Claude Code Project Template at commit `2bad883`, 2026-12-01. `/update-from-template` reads this line and asks for the template's path each time it runs; the path is never written into this repo.
