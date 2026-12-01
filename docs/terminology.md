# Terminology

Canonical terms, used consistently in code, docs and conversation. Each entry: the term, what it means in this project, and, where another name is in use or tempting, what it is **not called**, so one thing has one name. When in doubt, use the term as defined here.

---

## Scene

An object with lifecycle methods (`show`, `hide`, `update`, `draw`, `resize`) that represents a distinct game state — e.g. loading screen, main menu, gameplay, pause screen. Managed by `SceneManager`.

**Not:** "screen", "state", "view", "level" (unless the scene literally is a level).

---

## Scene Lifecycle

The five methods the engine calls on the active scene:
- `show()` — called when the scene becomes active
- `hide()` — called just before the scene is replaced
- `update(delta)` — called every frame before drawing; `delta` is time since last frame in seconds
- `draw()` — called every frame after update; draw to canvas here
- `resize()` — called when the viewport dimensions change

---

## Delta

The time elapsed since the last frame, in **seconds**. Imported as `delta` from `js/core/Clock.js`. Always multiply movement/velocity by `delta` to achieve frame-rate-independent behavior.

---

## Viewport

The canvas element and its scaling context. Managed by `js/core/Viewport.js`. The viewport handles responsive resizing, device pixel ratio compensation, aspect ratio letterboxing, and fullscreen toggling.

---

## Unit

When `FIXED_SIZE_IN_UNITS` is enabled, the game world is described in abstract units rather than pixels. One unit equals `WIDTH / FIXED_SIZE_IN_UNITS` pixels (or the analogous height value). Used to keep world coordinates consistent across display sizes.

---

## Sprite

A sub-region of a sprite sheet image, referenced by position and size within the sheet. Drawn via `Img.drawSprite()`.

---

## Particle / Particle System

A `Particle` is a single short-lived visual element (dot, shape, etc.) with position, velocity, acceleration, and lifetime. A `ParticleSystem` manages a collection of particles in either continuous (stream) or burst mode.

---

## Button

An interactive UI element (`js/utils/Button.js`) with a custom draw callback and hover/press/active states. Can have an associated Tooltip and supports drag-and-drop areas.

---

## Tooltip

A small text label that appears near a UI element on hover. Managed globally by `js/core/Tooltip.js`.

---

## Preloading Stage

One phase of the asset loading pipeline managed by `PreloadingManager`. Stages run sequentially; each has a weighted percentage contribution to the total loading bar.

---

## Resources

The centralized asset registry in `js/Resources.js`. Defines all images, fonts, and sounds that will be preloaded before the game begins.

---

## Timer

A `Timer` (`js/utils/Timer.js`) counts a `value` from `start` to `end` at a configurable `speed` (units/sec). Supports looping, ping-pong oscillation, pause/resume, and per-frame callbacks (`onUpdate`, `onProgress`, `onLoop`, `onBounce`, `onStart`, `onEnd`). Created directly via `new Timer(options)` or via the convenience factories on `Clock`: `countdown()`, `doFor()`, `doForCountdown()`, and `repeatEvery()`. All timers are updated each frame by the game loop via `Clock.updateCallbacks()`.

---

## Acceleratable

A physics-style movement controller (`js/utils/Acceleratable.js`) that applies acceleration up to a maximum velocity, with optional 8-directional keyboard input mapping.

---

## Easing

A function that maps a linear `t ∈ [0, 1]` to a non-linear output, used for smooth transitions and animations. Available variants: `sin`, `quad`, `cube` — each with `in`, `out`, and `inOut` forms.

---

## Shaking

A screen-space offset effect that simulates camera shake. Triggered by `Shaking.shake(intensity, duration, frequency)` and applied automatically during draw.

---

## Integer Scaling

A rendering mode (`js/utils/IntegerScaling.js`) that scales the canvas by an integer factor, preserving pixel-perfect appearance for pixelated/retro aesthetics.

---

## Draw Queue

A `DrawQueue` (`js/utils/rendering/DrawQueue.js`) holds a list of drawable elements and tracks whether that list has changed since the last frame via a `needsUpdate` flag. Used to batch and re-sort draw calls only when the contents actually change.

---

## Test Tier, Budget, Fast and Slow Test

A **test tier** is one of three sets of checks, each run at its moment: **edit** (after each change), **component** (a component done) and **full** (before a push or a copy for a new game, at the end of a plan, or when asked). The gate is the component tier for a component's work, the full tier before a push, the end-of-plan tests (by default the full tier) at the end of a plan. A tier's **budget** is the run time it must stay under; a tier that keeps overrunning it is the trigger for `/review-test-strategy`. A **slow test** needs a running server, a browser or a subprocess, or waits on real time; every other test is **fast**. The tiers are in `CLAUDE.md`, the rest of the strategy in `docs/testing.md`.

**Not:** "levels", "stages", "suites" (for a tier).

---

## Backlog Item

An entry in `BACKLOG.md` with a `<TOPIC>-<N>` id (uppercase topic word, counted within the topic, never reused): a bug, a cleanup, a feature or any other piece of open work. Work spanning several sessions points at its plan doc.

**Not:** "ticket", "task". The template's verbatim skills (`create-plan-doc`, `run-plan`) call it a "feature"; that is the same thing.

---

## Plan Doc

A design document for a piece of work that spans several sessions, written by `/create-plan-doc` to `docs/plans/plan-<YYYY-MM-DD>-<topic>.md`. Opens with a Created/Updated/Status header and the fixed sections Goal, Requirements, Decisions, Things that came up, and Work packages. Worked to the end by `/run-plan`.

**Not:** "spec", "roadmap", "TODO list".

---

## Work Package

A session-sized unit of work: one heading `WP1`, `WP2`, … in a plan doc's "Work packages" section, numbered locally to that plan. Each names the backlog item (`<TOPIC>-<NUMBER>`) it implements part of. Specified so that a fresh session can implement it from the plan alone, and marked done only once verified.

**Not:** "task", "ticket", "step".
