# Decisions

Binding rules that govern future work. Read in full at the start of every session. Each entry: a `###` heading that states the rule, the rule and its reason in a few sentences, optional "moves together with it" bullets, and a pointer to `decision-history.md` for the story where there is one. No narrative here: incidents, measurements and alternatives go to the history file. They rule out alternatives: do not re-litigate them without good reason.

**A pointer quotes enough of its target heading in `decision-history.md` to find it.** That file is organized by topic; a pointer reads `*History: "<heading>".*`

---

## 1. Scope and audience

### The repo is a runnable engine base, copied to start a game

It is not a library to install: it runs as it is, and a new game jam entry, prototype or experiment starts from a copy of it. Engine code, demo scenes and boilerplate share the repo for now (separating them is INF-5/INF-6). *Why:* a game jam needs a running start, not a setup step. *History: "Origin".*

### Documentation is written for developers using or maintaining the engine and the coding agents that work on it, and lives in this repo

Everything a session or a reader needs is in the repo, in English, short and complete. Claude's memory holds only personal notes about the user; nothing about this project. *Why:* the next session, the next machine and the next person must be informed by the repo alone.

### The repo is public: no personal details or local paths in any file

The repo is published on GitHub. No file leaks personal details about the author or their machine: no email addresses, no local file-system paths, no private context. Personal notes go to Claude's memory. *Why:* whatever is committed is public and stays in the history.

- Applies to docs, code comments, config and skills alike.
- The repo is not anonymous: the author's name stays where it attributes the work (`LICENSE.md`, `package.json`) and is not used elsewhere.

---

## 2. Working method

### Every session starts with `/onboard` and ends with `/sync-docs`

The five session skills, `update-from-template`, `review-test-strategy` and the `plan-worker` agent come from the project template and are kept in step with it through `/update-from-template`; a skill the repo adds is its own. `onboard` and `sync-docs` never carry `disable-model-invocation`, because the assistant must run them unprompted.

- **Verbatim template files are never edited locally:** `.claude/skills/{create-plan-doc,run-plan,requirements-elicitation,review-test-strategy,update-from-template}/`, `.claude/agents/plan-worker.md`, `.claude/hooks/check-sync.sh`, `AGENTS.md`, `.gitattributes`. `/update-from-template` replaces them whole, so a local edit would be lost silently; a problem with one is fixed in the template.
- `review-test-strategy` and `update-from-template` are git-ignored: they stay local and are never published. Docs may name them; their content is not in the repo.
- `onboard`, `sync-docs`, `CLAUDE.md`, `README.md`, `docs/style.md`, `.claude/settings.json` and `.gitignore` are adapted: they carry this repo's own changes, and an update merges the template's changes in by hand.

### Work spanning more than one session gets a dated plan doc

`docs/plans/plan-YYYY-MM-DD-<topic>.md`, written with `/create-plan-doc` and dated the day it is first written: a **Created** / **Updated** / **Status** header, then the sections Goal, Requirements, Decisions, Things that came up, and Work packages, in that order. Work packages are `WP1`, `WP2`, … local to the plan, each naming the `<TOPIC>-<N>` backlog item it serves; `BACKLOG.md` lists the item and points at the plan, not at the packages. *Why:* plans are worked across many sessions, increasingly by subagents (`/run-plan`) that see only the doc; a dated name and a maintained header tell a fresh session which plan is current and where it stands, and the fixed sections give it one place to look for the requirements, the settled decisions and the questions that came up. *History: "Plan work packages used to carry backlog ids".*

- Every session that changes a plan's content refreshes **Updated** and rewrites **Status**; `/sync-docs` checks this.
- A finished plan is retired into the current-state docs and `decision-history.md`, and only once nothing in it would be lost.

### Commit discipline: Claude commits when asked

Claude commits when the user asks, usually after `/sync-docs` so the commit carries the docs, with a message built from the CHANGELOG entry; never pushes without being asked.

---

## 3. Engine architecture

### No build step

The engine runs as pure ES6 modules served directly by a static file server: no transpilation, bundling or compilation. *Why:* any game jam submission or prototype opens in a browser with minimal friction, with no toolchain to maintain or debug.

- No npm packages that require bundling. No CommonJS (`require`) outside `nodeServer.js`.
- Third-party libraries are pre-bundled into `js/libs/` as browser-compatible globals or ES modules.

### Scenes are plain objects

A scene is a plain JS object (or a module exporting one) with the lifecycle methods `show()`, `hide()`, `update(delta)`, `draw()`, `resize()`. No class-based scene hierarchy, base class or mixin; a scene implements the methods the engine calls. *Why:* keeps scenes lightweight and fast to write, with no inheritance chains to navigate; fits game-jam iteration.

### The canvas context is a global import

The 2D context is exported as `c` from `js/core/canvas.js` and imported directly wherever drawing is needed. *Why:* no passing the context through every function; fits the single-canvas model.

- One canvas context at a time. Offscreen canvases for compositing are created explicitly via `CanvasUtils.createCanvas()`.
- `DrawUtils` functions take the context as their first parameter, so they draw on offscreen canvases too. *History: "`Utils.js` broken up".*

### Delta time is in seconds

`delta` (from `js/core/Clock.js`) is in **seconds**. All time-based calculations use seconds directly; multiply velocity and speed by `delta` for frame-rate-independent movement. *Why:* an early decision that all existing code relies on.

### Assets are registered in `js/Resources.js` before use

All images, fonts and sounds are registered in `js/Resources.js` before being referenced elsewhere; nothing is loaded ad hoc at runtime. *Why:* the `PreloadingManager` reads this registry to know what to load and to track progress.

### Tunable settings live in `js/Settings.js`

All tunable parameters (canvas size, timing caps, debug flags and the like) live in `js/Settings.js`; no hard-coded magic numbers elsewhere. *Why:* reusing the engine for a new project means adjusting one file, not hunting through source.

### Fixed aspect ratio with letterboxing is the default

`FIXED_ASPECT_RATIO: true` letterboxes the canvas (black bars) to keep 16:9. Game logic uses canvas-unit coordinates, not pixel coordinates, when `AUTO_RESIZE` is enabled. *Why:* consistent world coordinates at any window size, for games that rely on precise layout.

### Audio uses Howler.js

Audio goes through [Howler.js](https://howlerjs.com/), loaded as a pre-bundled global from `js/libs/howler.min.js`. Sounds are registered in `js/Resources.js` with a `source` array (several formats for codec fallback) and an `instances` count for the pool size; `Sound.js` handles sound-level control, `SoundInstance.js` per-instance control. *Why:* a clean, maintained wrapper over the Web Audio API with polyphony (`pool`), codec fallbacks and per-instance control via sound ids. *History: "Audio: SoundManager2 replaced by Howler.js".*

### Library globals come from side-effect imports

UMD bundles in `js/libs/` that assign a browser global (`offset.min.js` → `Offset`, `fontfaceobserver.js` → `FontFaceObserver`) are pulled in with a bare side-effect import (`import "../libs/offset.min.js";`), not a namespace import, and are declared in the `globals` block of `eslint.config.mjs`. *Why:* these bundles have no ES exports, so a namespace import binds an empty object that ESLint reports as unused, inviting a "cleanup" that breaks the feature at runtime; a bare import states the intent. *History: "Lint cleanup to zero problems".*

- Libraries loaded via `<script>` in `index.htm` (Howler) are not imported at all; they only need the ESLint global. One mechanism per library.

---

## 4. Code layout and checks

### `js/utils/` is grouped into six topic subfolders

`geometry/`, `data/`, `animation/`, `rendering/`, `gui/`, `gameplay/`, not one flat directory. *Why:* the flat directory had grown to ~29 modules; grouping by topic makes the engine's surface legible and gives a new utility an obvious home. *History: "The `js/utils/` reorganization left the engine unbootable".*

- Import specifiers are relative: moving a module means rewriting every specifier into it and out of it. No bundler or path alias absorbs this, and ESLint does not resolve paths, so a broken specifier would otherwise fail only at runtime in the browser.
- `tools/check-imports.mjs` guards it and runs as the first step of `npm run lint`.

### Tests are for the base code, not for games built on it

The Playwright suite in `test/` verifies that the engine boots and runs. It is development infrastructure for this repo only, deleted when the repo is copied to start a game. *Why:* the engine is edited over years, increasingly by coding agents, and a refactor can silently break it; a boot smoke test closes that gap. A game built on the base code has entirely different things worth testing, so shipping these tests downstream would only be noise to delete. *History: "The `js/utils/` reorganization left the engine unbootable".*

- Everything test-related stays inside `test/`, including the Playwright config (not at the repo root). Playwright is a `devDependency`.
- Removal stays a short checklist in `test/README.md`: delete the folder, uninstall Playwright, and update the docs that refer to the suite.
- Test code is never imported by anything under `js/`.
- Where nothing outside shows the state a test must wait for, the engine may expose a minimal, read-only test hook (for example a frame counter). A hook needs nothing from `test/`, is harmless in a game, and keeps working when `test/` is deleted; each one is listed in `docs/testing.md`. *History: "Test hooks allowed in the engine".*
- No visual or pixel-snapshot tests: particles, `Math.random` and delta-time animation make snapshots flaky, and a flaky suite during a game jam is worse than none. Assertions stay structural.
