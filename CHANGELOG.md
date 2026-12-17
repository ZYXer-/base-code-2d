# Changelog

One entry per session, newest first. One bullet per change, saying what and why; no prose paragraphs. A session that continues the previous entry's theme appends to it and updates its date rather than opening a new entry.

---

## 2026-12-17 — Cleared seven npm audit advisories

- Ran `npm audit fix` (no `--force`; lockfile only, `package.json` unchanged) after a Dependabot alert for `cross-spawn` (GHSA-w3gc-668g-rf8f); `npm audit` had listed 7 vulnerabilities in dev-only dependencies and now reports 0
- Via ESLint: `cross-spawn` 7.0.6 → 7.1.2 (three Windows command/argument injection advisories), `minimatch` 10.2.5 → 11.0.13, `@eslint/config-array` 0.23.5 → 0.23.7, `eslint` itself 10.4.1 → 10.17.0
- Via Express (dev server): `proxy-addr` 2.0.7 → 2.0.8 (IP spoofing), `body-parser` 2.3.0 → 2.4.0 (DoS), `qs` 6.16.0 → 6.17.2 (DoS)
- Component tier passed afterwards: `npm run lint` clean (0 problems under the newer ESLint), `npm test` 5/5, 13 s

---

## 2026-12-01 — Brought up to the project template

- Adopted the Claude Code project template at commit `2b80f91` (`/update-from-template`, first run; the repo had no template line before); `CLAUDE.md` now ends with the template line
- Copied the template's verbatim files: `create-plan-doc`, `run-plan`, `requirements-elicitation` (now model-invocable), and the new `update-from-template` and `review-test-strategy` skills; `.claude/hooks/check-sync.sh` (Stop-hook reminder, left unwired); `AGENTS.md`; `.gitattributes`
- Merged the adapted files: `onboard` (reads `git status` too, no longer user-invoked only), `sync-docs` (template file list plus `test/README.md`, a public-repo check, and the commit-on-request step), `CLAUDE.md` (session entry points, key paths, working rules, Traps), `README.md` (skills table, layout), `docs/style.md` (header, Docs section), `.claude/settings.json` (new, empty allow list), `.gitignore` (template entries)
- `.gitignore` had ignored itself, so it was never in git and a clone got no ignore rules; it is now tracked
- Plan work packages are now `WP1`, `WP2`, … local to their plan, each naming its backlog item, and plans live in `docs/plans/`; the old backlog-id scheme is recorded as superseded in `docs/decision-history.md`
- `BACKLOG.md` now deletes finished items instead of checking them off; removed the 20 checked-off items once each had its story in `docs/decision-history.md` and its session here, and repointed the references to them in CLN-14, `test/README.md`, `test/smoke.spec.mjs` and `tools/check-imports.mjs`
- Rewrote `docs/decisions.md` in the template format (numbered sections, `###` rule headings, history pointers) and created `docs/decision-history.md` with the stories behind the rules and the finished items
- Added the decision that the repo is public: no personal details or local paths in any file; removed the author's name from `CLAUDE.md` and `README.md` (it stays in `LICENSE.md` and `package.json`); Claude's memory for this repo now holds only personal notes, and the three old project memories were deleted
- Recorded the commit discipline: Claude commits when asked, usually after `/sync-docs`, and never pushes unasked
- Moved the `js/utils/` module tables from `CLAUDE.md` to `README.md`, "Utilities", leaving a pointer, to keep `CLAUDE.md` under its 2,000-word limit (1,981 → 1,682)
- Deleted ENG-1 (Tooltip dimension reading) and UI-2 (`PauseScreen` imports): both were fixed in 2020 (commit `035c6c0`) and the code still holds the fixes; story in `docs/decision-history.md`
- Filed ENG-18: `Demo.js` calls `Tooltip.set()` but no scene on the demo path appears to set a tooltip painter
- Merged `todos.md`, the older collection of jam TODO notes that `BACKLOG.md` grew out of, into the backlog and deleted it: every open entry already had a backlog item; DEMO-1, ENG-8, ENG-13, ENG-14 and ENG-16 gained its extra detail (ENG-13 now describes the download technique itself instead of naming a file outside the repo); entries for finished work were dropped
- Renamed the git-ignored scratch folder `temp/` to `tmp/`, the template's name, so there is one scratch folder; ENG-16 now points to `tmp/camera.js`
- Allowed minimal, read-only test hooks in the engine (e.g. a frame counter), replacing the rule that no engine code is added for tests, so tests can wait on events instead of fixed times (template flakiness rule 2); `docs/testing.md` lists hooks, none yet; filed INF-11 to add a frame counter and move the smoke test onto it
- Fixed two comment typos found by the American English check: "heigth" in `js/Settings.js`, "birst" in `js/demos/Demo.js`
- Edited two older entries: backfilled the missing INF-4 (ESLint setup) bullet into 2026-06-09, and reworded "numbered on from" in a 2026-09-30 bullet as part of the American English migration
- `test/README.md`'s removal steps for a new game now also update `CLAUDE.md`'s test tiers, `docs/testing.md` and `docs/decisions.md` §4, so the game's copy does not tell Claude to run a suite that is gone; the removal rule in `decisions.md` §4 says "short checklist" instead of "two-command operation"
- `BACKLOG.md`'s header now gives the item format the backlog actually uses (`- [ ] **<TOPIC>-<N>** description`) instead of the template's dash form
- Recorded in `docs/decisions.md` §2 which template files are verbatim (never edited locally, since an update replaces them) and which are adapted
- Dropped the template's "HP Sure Click" `~BROMIUM/` rule from `.gitignore`: it named security software on the author's machine, and `.gitignore` is adapted, so the removal survives updates
- Kept the `review-test-strategy` and `update-from-template` skills private: git-ignored, recorded in `docs/decisions.md` §2 and marked "local only" in `README.md`'s skills table; the older skills were already pushed and stay public
- Second `/update-from-template` run, `2b80f91` → `a0950c4` (two template commits): copied `review-test-strategy` (its rule list is now called "Test rules"); merged into `sync-docs` the fuller `decisions.md` entry format and the commit subject without the date; merged into `CLAUDE.md` the plain "Session entry points" heading, with a line that the skills other than `/onboard` and `/sync-docs` are started by the user and suggested when they fit; merged the `docs/terminology.md` ("not called" only where a rival name exists) and `docs/testing.md` ("Test rules") headers
- Ran migration `2026-12-01 — "Test rules", not "agent rules"`: already satisfied here; its check passed
- Named a `<TOPIC>-<N>` entry a "backlog item" throughout this repo's own docs (`CLAUDE.md` said "feature", though most items are bugs or cleanups) and added the term to `docs/terminology.md`, noting that the template's verbatim skills say "feature" for the same thing
- Added two Traps to `CLAUDE.md` from real incidents in `docs/decision-history.md`: moving a module without rewriting its own imports, and deleting library imports that only look unused
- Third `/update-from-template` run, `a0950c4` → `2bad883` (one template commit): copied the new `update-from-template`, whose only change is that a project writes its registry row and nothing else in the template, and never commits there; `init-project` changed too but is never copied; no migrations pending
- Merged the template's header paragraphs into `CHANGELOG.md`, `BACKLOG.md`, `docs/decisions.md` and `docs/terminology.md`
- Ran all five template migrations: "American English" (British spellings such as behaviour, colour, reorganisation and normalised fixed in 11 files; full read-through of every in-scope file found none left), "Plans in `docs/plans/`", "Commit after `/sync-docs`", "`style.md` holds style only" ("Running the linter" moved to `README.md`), and "Testing strategy in `docs/testing.md`" (test tiers and rules in `CLAUDE.md` "Stack and gate", the rest in the new `docs/testing.md`, test-tier entry in `docs/terminology.md`; the smoke test's differences from the default flakiness rules are recorded there, not changed)

---

## 2026-09-30

- Moved the project skills from `.claude/commands/*.md` to `.claude/skills/<name>/SKILL.md`, Claude Code's documented layout; each now carries `name` and `description` frontmatter, and `onboard` and `create-plan-doc` are marked user-invoked only
- `/onboard` now ends by proposing the next work package (`Next up: <ID> — …`) instead of asking what to work on
- Rewrote `/create-plan-doc`: plans are saved as `docs/plan-<YYYY-MM-DD>-<topic>.md` with a Created/Updated/Status header and fixed Goal, Requirements, Decisions, Things that came up, and Work packages sections; packages use `<TOPIC>-<NUMBER>` ids continuing the numbering in `BACKLOG.md`
- `/sync-docs` now also covers `docs/plan-*.md`, `docs/style.md`, and `test/README.md`, which were missing from its file list
- Added `/requirements-elicitation` (guided brain dump before planning) and `/run-plan` (one subagent per work package, plan doc kept current), plus the `plan-worker` agent definition in `.claude/agents/`
- Documented in `CLAUDE.md` that the `typescript-lsp` plugin is expected at user scope; `typescript-language-server`, `typescript@5.9.3`, and the plugin were already installed
- Recorded the plan-doc convention in `docs/decisions.md` and added "Plan Doc" and "Work Package" to `docs/terminology.md`
- Bumped transitive `qs` (6.15.2 → 6.16.0, via Express) and `brace-expansion` (5.0.9 → 5.0.12, via ESLint) to clear two Dependabot advisories; `npm audit` reports 0 vulnerabilities
- Fixed the last 14 ESLint errors (CLN-13): removed unused `Mouse` imports from `EmptyScene`, `IngameScene`, `DemoMenuScene`, and `OldDemoScene`, the unused `IngameScene` import from `Scenes.js` (now a comment showing how to swap it in), the unused `c`/`canvas` import from `Game.js`, and unused `canvas`, `HALF_PI`, `PI`, `TWO_PI` imports from `Demo.js`; prefixed the unused arguments of the `Humanoid.draw()` stub with `_`; `npm run lint` now reports 0 problems
- Dropped the stale CLN-8 note from `docs/style.md` and fixed its two remaining `if(condition)` examples; the no-space keyword style is gone from `js/`
- Replaced the `Object.hasOwn(options, …)` default-value checks in `Text`, `Button`, `ParticleSystem`, and `PixelFontManager` with `options.x ?? default` (CLN-12); structured `ParticleSystem` options (`emitter`, `emitterSize`, `friction`, `life`, `v`, `a`) are now filled in with a spread over their defaults, so partial objects get defaults instead of `undefined` fields
- Removed the redundant `Object.hasOwn` guards around `delete` in `PageVisibility.js`; the two remaining `Object.hasOwn` calls (`ImageProcessing.js` color-map lookups) are genuine existence checks and stay
- Restored `no-prototype-builtins` to its recommended `error` severity in `eslint.config.mjs`; the CLN-6 downgrade had no remaining occurrences to cover
- Documented the `options.x ?? default` convention in `docs/style.md`

---

## 2026-08-21

- Bumped `brace-expansion` 5.0.6 → 5.0.9 (dev-only, via `eslint` → `minimatch`) to clear GHSA-3jxr-9vmj-r5cp and two related DoS advisories
- Bumped `body-parser` 2.2.2 → 2.3.0 (via `express`) to clear GHSA-v422-hmwv-36x6; pulled in `content-type` 2.1.0 as a new transitive dependency
- `npm audit` now reports 0 vulnerabilities
- Backfilled the missing 2026-06-12 changelog entry for the `js/utils/` reorganization
- Corrected `docs/decisions.md` heading "Delta Time in Milliseconds" to "Seconds" — the body, `CLAUDE.md`, and `Clock.js` (`/1000`) all already said seconds
- Corrected `update(delta)` units in `docs/terminology.md` from milliseconds to seconds
- Updated the `Utils.createCanvas()` reference in `docs/decisions.md` to `CanvasUtils.createCanvas()` (`Utils.js` was deleted in CLN-11)
- Rewrote the `js/utils/` table in `CLAUDE.md` around the six subfolders; added the previously undocumented `Img.js`, `DrawQueue.js`, `TerrainGeneration.js`, and `PixelFontManager.js`
- Moved the demo scenes in `CLAUDE.md` from `js/` to `js/demos/` and listed all six
- Added a `js/utils/` subfolder decision to `docs/decisions.md` and a `DrawQueue` entry to `docs/terminology.md`
- Filed ENG-17 (broken import paths), CLN-13 (18 ESLint errors), and INF-7/INF-8 (import-path linting, dev-server 404 masking)
- Repaired 42 stale relative import specifiers across 15 modules under `js/utils/`, left behind by the 2026-06-12 reorganization (ENG-17) — the engine could not boot until now
- Added `tools/check-imports.mjs`, which asserts every relative import under `js/` resolves and carries a file extension (INF-7)
- Wired the import check into `npm run lint` ahead of ESLint, and exposed it standalone as `npm run check-imports`
- Verified the fix by walking the import graph from `js/main.js` (59 modules, 0 unresolved) and serving each over the dev server (59/59 returned `application/javascript`)
- Added a Playwright boot smoke test in `test/` — asserts no uncaught/console errors, every module served as JavaScript, canvas renders, and the render loop keeps ticking
- Scoped the suite as base-code-only infrastructure: config lives in `test/`, not the repo root, and `test/README.md` documents a two-command removal for downstream projects
- Added `npm test` and `npm run test:headed`; installed `@playwright/test` as a devDependency and gitignored Playwright artifacts
- Verified the suite fails on a reintroduced ENG-17 regression, reporting the offending URL in ~1s rather than a 25s blank-canvas timeout
- Fixed `PixelText.setFont()` calling undefined `PixelFont.get()` instead of the imported `PixelFontManager.get()` — a dormant ReferenceError (part of CLN-13)
- Converted the load-bearing namespace imports of `fontfaceobserver.js` and `offset.min.js` to bare side-effect imports with explanatory comments — ESLint reported the bindings as unused, inviting a "cleanup" that would have broken web fonts and polygon offsetting at runtime
- Added `FontFaceObserver` to the ESLint globals and clarified which library globals come from `<script>` tags versus side-effect imports
- ESLint errors down from 18 to 14; the remainder are unused imports and args with no runtime risk

---

## 2026-06-12

- Reorganized `js/utils/` into six subfolders: `geometry/`, `data/`, `animation/`, `rendering/`, `gui/`, `gameplay/`
- Updated import paths in all consuming files under `js/`, `js/core/`, and `js/demos/`
- Left intra-`js/utils/` import paths unrewritten in the 14 moved modules that import siblings or reach up into `js/core/` — 42 specifiers still point at pre-move locations (tracked as ENG-17)

---

## 2026-06-11

- Standardized `c` parameter in `DrawUtils.js` (CLN-9): added `c` as first parameter to `drawPolygon`, `drawRoundedCornerRect`, `drawStar`, and `drawHeart` to match the existing convention in `drawCircle`, `drawEllipse`, `drawRing`, `drawCircleSegment`, and `drawRingSegment`; removed the now-unused `import { c }` from `canvas.js`
- Renamed `js/core/Timer.js` → `Clock.js`; updated all 11 importing files to use the `Clock` namespace
- Replaced `js/utils/TimerCallback.js` with a new `Timer` class (`js/utils/Timer.js`): options-object constructor, fluent setters, `pause`/`unpause`/`togglePause`, `finish`/`kill`, `restart`, ping-pong oscillation, configurable loop count, and per-frame callbacks (`onStart`, `onUpdate`, `onProgress`, `onLoop`, `onBounce`, `onEnd`); updated `Clock.js` factory functions to use the new API
- Expanded `StringUtils.js` with `isString`, `isEmptyString`, `isNonemptyString`, and `clip` (CLN-10)
- Added `isNumber` and `toPercentage` to `NumberUtils.js` (CLN-10)
- Removed `Utils.stopwatch()` — superseded by `Timer`; was unused in the codebase; removed now-dead `Clock` and `NumberUtils` imports from `Utils.js`
- Moved `createCanvas` and `getContext` from `Utils.js` into new `js/utils/CanvasUtils.js`; updated `CustomPreloading.js` and `ImageProcessing.js` to import from the new module
- Created `js/utils/DateUtils.js` with `getTimestamp`, `isOlderThan`, `getNiceDateString`, and `getShortDateString`
- Created `js/utils/ControlUtils.js`; moved `getArrowControls` from `Utils.js`; updated `Demo.js` call site
- Created `js/utils/ParallaxUtils.js`; rewrote `parallaxCalculator` as `calculateParallaxLayer` with clearer parameter and variable names; deleted `Utils.js` (CLN-11)

---

## 2026-06-10

- Added `import Vec3` to `Vec2.js` to fix `toVec3()` referencing an undefined global (ENG-6)
- Removed `Vec3.toThree()` — Three.js is not a dependency and the method was dead code (ENG-7)
- Marked ENG-12 closed — `Vec3.js` already had `import Vec2` from a prior change
- Replaced `var` with `let` in `Text.js` (CLN-7): two loop variables in `drawLines()`
- Removed jQuery (CLN-5): replaced all source-file usages with vanilla JS equivalents across `PerformanceMonitor.js`, `Viewport.js`, `Keyboard.js`, `Mouse.js`, `WebFontPreloader.js`, `main.js`, `DataUtils.js`, and `ImageProcessing.js`; deleted `js/libs/jquery-3.4.1.min.js`
- Modernized `Mouse.js` as part of CLN-5: switched `event.which` → `event.button`, `mousewheel`/`DOMMouseScroll` → `wheel`, unwrapped `event.originalEvent` touch/scroll references, added `{ passive: false }` where `preventDefault()` is called
- Replaced `jQuery.extend(true, ...)` with `structuredClone` in `DataUtils.deepCopy`
- Updated `CLAUDE.md` to remove jQuery from entry-point description and third-party libs list
- Replaced `screenfull.js` with the native Fullscreen API (ENG-3): rewrote `isFullScreen`, `makeFullScreen`, `exitFullScreen`, and `toggleFullScreen` in `Viewport.js` using `document.fullscreenElement`, `requestFullscreen()`, and `exitFullscreen()`; deleted `js/libs/screenfull.min.js`
- Removed stale `screenfull`, `jQuery`, and `$` ESLint globals from `eslint.config.mjs`
- Applied keyword-spacing fix (CLN-8) across 28 files via `npm run lint -- --fix`: `if(` → `if (`, `for(` → `for (`, `while(` → `while (`, etc.; also removed two stray leading blank lines in `canvas.js`
- Modernized `PageVisibility.js` (ENG-4): removed vendor-prefix detection (`mozHidden`, `webkitHidden`, `msHidden`), removed IE 9 fallback, switched from property assignment to `addEventListener` for `focus`/`blur`/`pageshow`/`pagehide`, replaced `document[hiddenAttr]` with `document.hidden`, replaced `hasOwnProperty` with `Object.hasOwn`
- Changed object literal colon spacing style from `{ key : value }` to `{ key: value }` (AirBnB default); updated `eslint.config.mjs` (`key-spacing` simplified to `"warn"`), removed the now-standard section from `docs/style.md`, and updated the deviation count from four to three
- Applied key-spacing fix across 43 files via `npm run lint -- --fix`
- Fixed unhandled Promise rejections in `Viewport.makeFullScreen` / `exitFullScreen` — added `.catch(() => {})` to `requestFullscreen()` and `exitFullscreen()` calls
- Fixed `isOver` TDZ variable shadow in `Mouse.updateHoverAreas` — `const isOver = isOver(...)` caused a ReferenceError; renamed local to `hovering` and unused destructured `name` to `_`
- Fixed missing trailing newlines in `js/main.js`, `js/utils/ImageProcessing.js`, `js/BasicTooltipPainter.js`
- Replaced `hasOwnProperty` with `Object.hasOwn` (CLN-6) across `Button.js`, `ParticleSystem.js`, `Text.js`, `Utils.js`, `ImageProcessing.js`, and `PixelFontManager.js`
- Deleted orphaned `js/libs/soundmanager2.js` — not referenced anywhere after the Howler migration
- Renamed backlog topic abbreviation `DEM` → `DEMO`; moved CLN-3 and CLN-4 (demo assets and `OldDemoScene.js`) into the DEMO section as DEMO-4 and DEMO-5

---

## 2026-06-09

- Replaced SoundManager2 with Howler.js: rewrote `Sound.js` and `SoundInstance.js` around the Howler API; replaced `SoundPreloader.js` to create `Howl` objects (with `pool` for polyphony); deleted `SoundManagerPreloader.js` and removed its init stage from `PreloadingManager.js`
- Removed manual fade loop from `Sound.js` — fades now delegated to `Howler.fade()`
- Changed `DEFAULT_SOUND_VOLUME` from 0–100 scale to 0–1 to match Howler; updated `SOUND_PERCENTAGE` from 10 to 15 (absorbed the removed SM2 init stage's 5%)
- Added `howler.min.js` to `js/libs/` and wired it as a script tag in `index.htm`
- Added `curly` ESLint rule (error) to enforce braces on all control-flow bodies; documented in `docs/style.md`
- Updated `docs/decisions.md` to document Howler.js as the audio library (superseding SoundManager2 entry); removed completed AUD items from `BACKLOG.md`
- Initialized project documentation: `CLAUDE.md`, `README.md`, `BACKLOG.md`, `CHANGELOG.md`, `docs/decisions.md`, `docs/terminology.md`
- Added ESLint with `eslint.config.mjs` and the `npm run lint` script (INF-4) *(backfilled 2026-11-28 from the bootstrap commit)*
- Added `.claude/commands/onboard.md` and `.claude/commands/sync-docs.md` skills for AI-assisted development
- Split `Utils.js` into `NumberUtils.js` (numeric/random helpers), `DataUtils.js` (arrays, objects, matrix, IDs), and `StringUtils.js` (string helpers); `Utils.js` retains canvas creation, parallax, stopwatch, and arrow-key controls
- Updated all callers across `js/core/` and `js/utils/` to import from the new modules using namespace imports (`* as NumberUtils`, `* as DataUtils`)
- Auto-fixed keyword-spacing, prefer-const, and trailing-space warnings across all `js/utils/` files via ESLint `--fix`
- Fixed `!=` → `!==` in `Particle.js`, removed unused GeometryUtils imports in `Easing.js` and `TerrainGeneration.js`, added missing `Timer` import to `Utils.js` `stopwatch`
- Added backlog items CLN-9 (DrawUtils `c` param inconsistency), CLN-10 (expand StringUtils), CLN-11 (rehome remaining Utils.js functions)

---

## 2022 (approximate) — Post-LD50 Update

- `FIXED_SIZE_IN_UNITS` can now be used to constrain only one viewport dimension (previously required both)

---

## ~2020 — Pre-Ludum-Dare / GGJ Fixes

- Fixed `PauseScreen` missing `Text` import
- Fixed Tooltip dimension reading
- Fixed Tooltip deep compare for object content
- Started splitting `Utils.js` into `DrawUtils.js` and `GeometryUtils.js` (WIP)
- Various minor bugfixes discovered during GGJ 2020
- Updated Express dependency
