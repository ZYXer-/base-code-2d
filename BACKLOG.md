# Backlog

Open work only. Format: `- [ ] **<TOPIC>-<N>** description`, grouped by topic. A finished item is **deleted**, not checked off, once its rule is in `docs/decisions.md`, its story in `docs/decision-history.md`, its session in `CHANGELOG.md`, and its result in the repo. An item that spans more than one session points at its plan doc (`docs/plans/plan-YYYY-MM-DD-<topic>.md`), whose work packages `WP1`, `WP2`, … implement it.

## Topics
- **CLN** — Cleanup / refactoring
- **DEMO** — Demo scenes
- **DOC** — Documentation
- **ENG** — Engine core
- **INF** — Infrastructure / tooling
- **UI** — UI components

---

## CLN — Cleanup / Refactoring

- [ ] **CLN-14** Make `ParticleSystem`'s constructor delegate to its setters (`setEmitter`, `setV`, `setA`, `setFriction`, `setLife`, …) and move the setters to the spread-over-defaults copy the constructor now uses (`docs/decision-history.md`, "Lint cleanup to zero problems"), so the structure copying exists once and partial objects behave the same on both paths

---

## DEMO — Demo Scenes

- [ ] **DEMO-1** Create an Img demo scene showcasing image drawing: images at arbitrary positions, transforms (scale, translate), and rotation around a pivot point; listed in `DemoMenuScene.js` as a live reference for the image APIs
- [ ] **DEMO-2** Create a DrawUtils demo scene showing all drawing primitives (circles, polygons, stars, rounded rects, Bezier, etc.)
- [ ] **DEMO-3** Create a Tooltip demo scene showing tooltip attachment, hover behavior, and configuration options
- [ ] **DEMO-4** Audit and remove unused demo assets (`test.png`, `test2.png`, `demo_data.png`, cannon sounds)
- [ ] **DEMO-5** Remove or consolidate `OldDemoScene.js` (legacy)

---

## DOC — Documentation

- [ ] **DOC-1** Add JSDoc comments to all `js/core/` modules
- [ ] **DOC-2** Add JSDoc comments to all `js/utils/` modules
- [ ] **DOC-3** Document the scene lifecycle (show/hide/update/draw/resize) with an example
- [ ] **DOC-4** Document the asset preloading stages and how to add new asset types

---

## ENG — Engine Core

- [ ] **ENG-2** Verify `FIXED_SIZE_IN_UNITS` works correctly when constraining only one dimension (fixed in LD50 update — add a regression test or demo)
- [ ] **ENG-5** Add TypeScript type definitions or JSDoc types for the public API surface
- [ ] **ENG-8** Fix `Text.js` — `drawPosIn`, `drawTextIn`, `drawPosTextIn` call `this.draw(c)` instead of `this.drawIn(c)` (lines 320, 326, 333), so the passed canvas context (e.g. an offscreen canvas) is silently ignored and drawing always goes to the global canvas
- [ ] **ENG-9** Fix `Text.js` — coerce `text` argument to string in `setText()` (`String(text)`); a non-string value (e.g. a number) causes `applyMultiline()` to crash or loop when it calls `.split()` on the value
- [ ] **ENG-10** Fix `Mouse.js` `getPositionFromTouchEvent` — use `.changedTouches` instead of `.touches`; on `touchend` events `.touches` is empty (finger already lifted), so position is lost
- [ ] **ENG-11** Add `lighten()` function to `ImageProcessing.js` (from GTC Game Jam 2023) — brightens sampled pixel data by scaling RGB channels toward white by a given factor
- [ ] **ENG-13** Add a download-file utility function (a new `FileUtils.js` or similar) that triggers a browser file download from JS with no server round-trip: build a data URI from the content (e.g. `data:text/csv;charset=utf-8,` with rows joined by `%0A`), create an `<a>` with a `download` filename, append it to `document.body` (needed for Firefox), set its `href` and call `.click()`. For exporting game data, level saves or debug stats as CSV or JSON
- [ ] **ENG-14** Add `Color.darken(amount)`, `Color.lighten(amount)`, `Color.setSaturation(value)` to `Color.js`; operate in HSL space, which `Color` already tracks alongside RGB; reference implementations from LD42
- [ ] **ENG-15** Port voxel graphics renderer from LD42 into the engine — 2D renderer that draws voxel-style stacked graphics onto the canvas
- [ ] **ENG-16** Port `Camera` / projection object from LD42 (a local copy sits in the git-ignored `tmp/camera.js`) — oblique/isometric projection with a configurable angle, `worldToScreen`, `screenToWorld`, `worldToScreen3D`, and `apply`/`restore` canvas helpers; pans smoothly via `Acceleratable`; pairs with ENG-15
- [ ] **ENG-18** Check whether tooltips show in `Demo.js`: it calls `Tooltip.set()` (line 279), but only `EmptyScene`, `IngameScene` and `OldDemoScene` call `Tooltip.setPainter()`, and `Tooltip.set()` does nothing without a painter. If confirmed, set the painter on the demo path (or give `Tooltip` a default painter)

---

## INF — Infrastructure

- [ ] **INF-3** Add a `.editorconfig` for consistent indentation across editors
- [ ] **INF-5** Restructure repo — move current root content (demos, assets, entry point) into an `example/` subfolder so the engine and the example game are clearly separated
- [ ] **INF-6** Clearly separate engine/library code from game boilerplate so the engine can be copied into a new project without carrying demo scaffolding (related to INF-5)
- [ ] **INF-8** Narrow the `app.get("/{*path}")` fallback in `nodeServer.js` — it currently serves `index.htm` as `text/html` for any missing file, so a broken `.js` module path returns 200 with HTML instead of a 404, turning a clear "file not found" into an opaque MIME-type error
- [ ] **INF-9** Expand the `test/` suite beyond the boot smoke test — candidates: each demo scene reachable from `DemoMenuScene` boots without error, `Viewport` resize does not throw, `SceneManager.changeScene` runs `hide`/`show` in order
- [ ] **INF-10** Consider a CI workflow running `npm run lint` and `npm test` on push, so agent-authored changes are checked without relying on anyone running them locally
- [ ] **INF-11** Add a frame-counter test hook to the engine (read-only, within the limits in `docs/decisions.md` §4) and switch `test/smoke.spec.mjs` from its fixed waits (1 s after load, 1.5 s between canvas samples) to waiting on it; list the hook in `docs/testing.md`, "Test hooks"

---

## UI — UI Components

- [ ] **UI-1** Add keyboard navigation support to `Button.js`
