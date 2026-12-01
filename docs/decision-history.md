# Decision History

The long-form record of **why** this project is the way it is: rationale, alternatives considered and rejected, superseded designs, postmortems, and work-package writeups. Organized by topic, not by date (`CHANGELOG.md` is the chronological log).

**This is reference material, not a rulebook.** The binding rules live in `docs/decisions.md`, which is short and read in full every session. This file is grep-on-demand: come here to learn why a decision was made, what was tried first, or what broke. An entry that records a superseded decision says so; the current rule is always the one in `decisions.md`.

---

## Origin

The engine grew over about ten years as the starting point for game jam entries (Ludum Dare, Global Game Jam) and prototypes. A 2020 update moved every file to ES6 modules, removed all globals, added the small Express dev server with its `npm start` script and split the viewport out of the game loop. Until June 2026 it had essentially no documentation; its knowledge lived with its author.

Open work was long kept as TODO notes written after each jam. They were collected into `todos.md`, which became `BACKLOG.md`; on 2026-11-28 the last of `todos.md` was merged into the backlog and the file deleted. Its entries for work already done (Howler.js, the `Vec3` import, the `Utils.js` split) and a stale reminder to commit were dropped.

On 2026-06-09 the docs were bootstrapped (`CLAUDE.md`, `README.md`, `BACKLOG.md`, `CHANGELOG.md`, `docs/decisions.md`, `docs/terminology.md`) together with ESLint (INF-4), to make the engine workable with coding agents. INF-1 (an `npm start` script) was filed then but was already done: the script had come with the dev server in 2020. On 2026-11-28 the repo adopted a Claude Code project template: its session skills, the split of `decisions.md` into rules and this history file, backlog items deleted when finished instead of checked off, and plan work packages numbered `WP1`, `WP2`, … per plan.

## Audio: SoundManager2 replaced by Howler.js

SoundManager2 relied on a Flash fallback, long dead in browsers. In June 2026 `Sound.js` and `SoundInstance.js` were rewritten around Howler.js; `SoundPreloader.js` now creates `Howl` objects with `pool` for polyphony, and the separate SoundManager2 init stage of the preloader was dropped (its 5% of the loading bar went to sounds). Fades are delegated to `Howler.fade()` instead of a manual loop, and `DEFAULT_SOUND_VOLUME` moved from a 0–100 scale to Howler's 0–1.

## jQuery and screenfull.js removed

By 2026 jQuery was used mostly for simple DOM operations, and `screenfull.js` only papered over vendor-prefixed fullscreen APIs; both had broadly supported native replacements. CLN-5 replaced every jQuery use with vanilla JS (`jQuery.extend(true, …)` became `structuredClone` in `DataUtils.deepCopy`) and modernized `Mouse.js` on the way (`event.button`, the `wheel` event, `{ passive: false }` where `preventDefault()` is called). ENG-3 rewrote the fullscreen functions in `Viewport.js` on `requestFullscreen()` / `exitFullscreen()`. ENG-4 did the same for `PageVisibility.js`: vendor-prefix detection and the IE 9 fallback were removed in favor of `document.hidden` and `addEventListener`. The item had also named a possible edge case, a resize event on focus regain; no record says whether it was checked.

## Tooltip and pause-screen fixes of 2020, filed again in 2026

Commit `035c6c0` (2020-04-18, before Ludum Dare 46) made `PauseScreen.js` import the `Text` it calls, and made `Tooltip.js` read the painter's dimensions as `dimensions.x`/`.y` (the `Vec2` that `insertNewContent()` returns) instead of `.width`/`.height`. When the backlog was bootstrapped in 2026 both were filed again from the git history, as ENG-1 (Tooltip dimension reading) and UI-2 (`PauseScreen` imports). A code check on 2026-11-28 found both fixes intact, and the items were deleted. It also found that `Demo.js` may call `Tooltip.set()` without a painter ever being set (ENG-18).

## `Utils.js` broken up

`Utils.js` was a grab bag of unrelated helpers. Splitting it started around 2020 (`DrawUtils.js`, `GeometryUtils.js`) and was finished in June 2026 (CLN-1, CLN-2, CLN-11): `NumberUtils`, `DataUtils`, `StringUtils`, `CanvasUtils`, `DateUtils`, `ControlUtils` and `ParallaxUtils`, after which `Utils.js` was deleted. `Utils.stopwatch()` was dropped rather than moved, superseded by the new `Timer` class. CLN-10 added string and number helpers on the way. CLN-9 made every `DrawUtils` function take the canvas context as its first parameter, as half of them already did, so they work on offscreen canvases.

## The `js/utils/` reorganization left the engine unbootable

On 2026-06-12 the flat `js/utils/` (~29 modules) was split into six topic subfolders. The import paths of the files that *use* utilities were updated, but the 42 specifiers *inside* 15 of the moved modules (siblings imported as `./Foo.js`, core reached as `../core/Foo.js` from the old depth) were not. Because the dev server's catch-all route answers a missing file with `index.htm`, the browser reported MIME-type errors rather than 404s, and nothing noticed: the engine could not boot for two months.

ENG-17 repaired the specifiers on 2026-08-21. INF-7 added `tools/check-imports.mjs` as the first step of `npm run lint`, so an unresolved or extensionless relative import now fails at lint time; the fix was verified by walking the import graph from `js/main.js` (59 modules, 0 unresolved). The same session added the Playwright boot smoke test, which reports a reintroduced regression in about a second. Narrowing the server's catch-all route is INF-8.

## Lint cleanup to zero problems

ESLint arrived on 2026-06-09 (INF-4) with a config close to AirBnB. Reaching zero problems took several passes:

- **Keyword and key spacing.** CLN-8 applied `if (` spacing across 28 files with `--fix`. The old `{ key : value }` colon style was dropped for AirBnB's `{ key: value }` at the same time.
- **`var`.** CLN-7 replaced the last `var` declarations in `Text.js`.
- **`hasOwnProperty` → `Object.hasOwn` → `??`.** CLN-6 replaced `options.hasOwnProperty(x)` with `Object.hasOwn` to satisfy `no-prototype-builtins`, temporarily downgrading the rule. CLN-12 then found that most of those checks were written before `?.` and `??` existed and only stood in for "was this option given": they became `options.x ?? default`, which keeps `0`, `false` and `""` as real values (now in `docs/style.md`). Structured `ParticleSystem` options are filled in with a spread over their defaults, so partial objects no longer leave `undefined` fields; the rule went back to `error`.
- **Undefined globals.** ENG-6 added the missing `Vec3` import to `Vec2.js`; ENG-7 removed `Vec3.toThree()`, which called Three.js, never a dependency; ENG-12 turned out to be fixed already. CLN-13 fixed `PixelText.setFont()` calling an undefined `PixelFont.get()`, a dormant `ReferenceError`.
- **Load-bearing imports.** `fontfaceobserver.js` and `offset.min.js` were imported as namespaces. ESLint flagged the bindings as unused, but deleting the imports would have broken web fonts and polygon offsetting at runtime. They became bare side-effect imports, now a rule in `decisions.md`.
- **The rest of CLN-13:** unused imports removed, unused stub arguments prefixed with `_`. `npm run lint` has reported 0 problems since 2026-09-30.

## Test hooks allowed in the engine

**Changed on 2026-11-28.** The rule had been that no engine code is added purely to make tests observable, so that deleting `test/` leaves nothing in `js/` that cared about it. Adopting the template's testing strategy brought its flakiness rule 2: wait for the event the next step depends on, and where nothing outside shows the state, the product exposes a test hook. The boot smoke test was the case in point: it waits a fixed 1 s and 1.5 s and compares canvas pixels, which is where flakiness on a busy machine would come from.

The alternative was to keep the old rule and accept fixed waits for one small test. It was rejected in favor of a narrow allowance: a minimal, read-only hook such as a frame counter. Such a hook is general engine state, harmless in a game and independent of `test/`, so removing `test/` stays a short checklist; since 2026-11-28 that checklist also updates the docs that refer to the suite.

## Plan work packages used to carry backlog ids

**Superseded on 2026-11-28.** Plans were saved as `docs/plan-<YYYY-MM-DD>-<topic>.md`, and each work package took a `<TOPIC>-<NUMBER>` id continuing the numbering in `BACKLOG.md`, so plan and backlog ids could not collide. Adopting the project template replaced this: packages are `WP1`, `WP2`, … local to their plan, each names the backlog item it serves, and plans live in `docs/plans/`. Keeping the old scheme would have meant editing the template's verbatim skills, which every template update overwrites. No plan doc existed at the switch, so nothing was converted.
