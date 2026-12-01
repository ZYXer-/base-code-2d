# 2D Game Engine Base Code

A browser-based 2D game engine built in vanilla JavaScript and Canvas, developed over roughly a decade. Used as a starting point for game jams, game prototypes, and technical experiments.

## What This Is

This repo is **not a library you install** — it is a living, runnable template. You clone it, point it at your game idea, and build from there. It comes pre-wired with:

- A **game loop** with delta-time and frame-rate cap
- A **scene system** (show/hide/update/draw/resize lifecycle)
- **Keyboard + mouse + touch** input handling
- A **sound system** (Howler.js) with per-sound instance pooling and per-instance volume/fade control
- **Asset preloading** with a staged loading bar
- **Responsive canvas** with fixed aspect ratio, pixel-ratio support, and optional integer scaling
- **Particle system** (continuous stream or burst)
- **Text rendering** — web fonts and sprite-based pixel fonts
- **Buttons and tooltips**
- **Easing functions** and screen shake
- **2D/3D vector math**, geometry utilities, A* pathfinding
- **Box2D physics** (optional, library included)
- A **demo suite** showcasing most features out of the box
- A tiny **Express dev server**

## Requirements

- Node.js (for the dev server)
- A modern browser (Chrome, Firefox, Edge — no IE)

## Getting Started

```bash
git clone <this repo>
cd <repo>
npm install
npm start
```

Open `http://localhost:8080`. You should see the loading screen followed by the demo menu.

## Project Layout

```
index.htm             # HTML entry point — sets up the canvas
nodeServer.js         # Express dev server (port 8080)
js/
  main.js             # Bootstraps Game.start()
  Settings.js         # All tunable parameters
  Resources.js        # Asset registry (images, fonts, sounds)
  Scenes.js           # Which scene is initial / shown after loading
  CustomPreloading.js # Hook for custom preload logic
  core/               # Engine core (game loop, input, audio, viewport, timer…)
  utils/              # Reusable utilities, grouped by topic
    geometry/         # Vec2, Vec3, collision + math helpers
    data/             # Numbers, arrays/objects, strings, dates
    animation/        # Timer, easing, particles, shake, parallax
    rendering/        # Draw primitives, color, offscreen canvas, scaling
    gui/              # Text, pixel text, buttons
    gameplay/         # Controls, pathfinding, terrain generation
  demos/              # Example scenes demonstrating engine features
  libs/               # Bundled third-party libraries
css/                  # Minimal layout styles + web fonts
img/                  # Image assets
audio/                # Sound assets
tools/                # check-imports.mjs (import-path guard)
test/                 # Engine boot smoke test — delete for a new project
docs/                 # Decisions and their history, terminology, style, testing strategy
  plans/              # Plan docs for work spanning several sessions, plan-YYYY-MM-DD-<topic>.md
.claude/              # Claude Code skills, the plan-worker agent, and an (unwired) Stop-hook script
CLAUDE.md             # Working rules and key paths for AI-assisted sessions (AGENTS.md points here)
BACKLOG.md            # Open work items
CHANGELOG.md          # What changed, newest first
tmp/                  # Git-ignored scratch space
```

## Utilities (`js/utils/`)

Grouped into six topic subfolders. Import paths are relative; `npm run check-imports` verifies they all resolve.

**`geometry/`**
| File | Role |
|---|---|
| `Vec2.js`, `Vec3.js` | 2D/3D vector math |
| `GeometryUtils.js` | Math constants, collision detection |

**`data/`**
| File | Role |
|---|---|
| `NumberUtils.js` | Random, clamp, min/max, scale, number formatting |
| `DataUtils.js` | Arrays, objects, matrix creation, unique IDs, shallow/deep copy |
| `StringUtils.js` | String helpers (`isString`, `isEmptyString`, `isNonemptyString`, `titleCase`, `clip`) |
| `DateUtils.js` | Timestamp, date formatting (`getNiceDateString`, `getShortDateString`), `isOlderThan` |

**`animation/`**
| File | Role |
|---|---|
| `Timer.js` | Time-based value animator; looping, ping-pong, pause/resume, per-frame callbacks |
| `Easing.js` | Sin/quad/cubic easing + `accelerateToPos()` |
| `Acceleratable.js` | Physics-based movement (acceleration, max velocity, 8-way input) |
| `ParticleSystem.js` + `Particle.js` | Continuous/burst particle emitters with callbacks |
| `Shaking.js` | Screen shake with decaying amplitude |
| `ParallaxUtils.js` | Tile layout calculator for parallax scrolling backgrounds |
| `Humanoid.js` | Character animation framework |

**`rendering/`**
| File | Role |
|---|---|
| `DrawUtils.js` | Shape primitives (circles, polygons, stars, rounded rects, Bezier) |
| `CanvasUtils.js` | Offscreen canvas creation and 2D context helper |
| `Color.js` | RGB + HSL color class |
| `DrawQueue.js` | Batched list of drawables with a `needsUpdate` dirty flag |
| `ImageProcessing.js` | Sample pixel data from images into 2D arrays |
| `IntegerScaling.js` | Pixel-perfect integer scaling for pixelated aesthetics |

**`gui/`**
| File | Role |
|---|---|
| `Text.js` | Web font text rendering with border, alignment, animation |
| `PixelText.js` | Sprite-based pixel font rendering |
| `PixelFontManager.js` | Registry of loaded pixel fonts |
| `Button.js` | Interactive buttons with hover/press states and tooltips |

**`gameplay/`**
| File | Role |
|---|---|
| `ControlUtils.js` | Arrow/WASD input → normalized `Vec2` direction |
| `PathFinding.js` | A* pathfinding |
| `PriorityQueue.js` | Priority queue (used by pathfinding) |
| `TerrainGeneration.js` | Perlin noise and terrain heightmap generation |

## Making a Game

1. Register your assets in `js/Resources.js`.
2. Create a scene (copy `js/EmptyScene.js`) and add your `update()`/`draw()` logic.
3. Set your scene as `SCENE_AFTER_LOADING` in `js/Scenes.js`.
4. Tweak canvas size, aspect ratio, and other settings in `js/Settings.js`.

The demo scenes in `js/demos/` show how to use particles, buttons, text, sounds, physics, and more — `js/demos/Demo.js` is the broadest of them.

## Developing the Base Code Itself

*(Skip this section if you are building a game — it is about maintaining the engine.)*

```bash
npm run lint          # verifies every import path resolves, then runs ESLint
npm run lint -- --fix # auto-fix what ESLint can (style warnings only; errors need manual fixing)
npm test              # Playwright smoke test: does the engine still boot and render?
```

The code style is in `docs/style.md`.

The `test/` suite exists to catch refactors that break the engine. It is **not**
useful for a game built on this repo — when you copy the base code for a new
project, delete it:

```bash
rm -rf test/
npm uninstall --save-dev @playwright/test
```

See `test/README.md` for the full removal steps, including the docs to update. Keep `npm run lint` — it has no
dependencies and stays useful in a real project.

### How to work in this repo: use the skills

The base code is worked on with an AI coding assistant (Claude Code) and ships its session skills under `.claude/skills/`. They are not optional: they are how the repo stays consistent across sessions and machines.

| When | Skill | What it does |
|---|---|---|
| Start of every session | `/onboard` | Reads the docs in the right order and reports open work. |
| End of every session | `/sync-docs` | Brings every doc back in line with what actually changed. |
| Before a plan is written | `/requirements-elicitation` | Guided brain dump of a feature until the requirements and gaps are clear. |
| When work spans more than one session | `/create-plan-doc` | Writes a design doc with session-sized work packages. |
| To implement an approved plan without the user in the loop | `/run-plan` | One `plan-worker` subagent per work package; keeps the plan doc current. |
| When a test tier keeps overrunning its time budget | `/review-test-strategy` | Reviews the testing strategy in `CLAUDE.md` and `docs/testing.md`; the assistant suggests it, you start it. Local only, not in the public repo. |
| When the template's skills improved | `/update-from-template` | Brings the template's changes in and merges them; asks for the template's path each run. Local only, not in the public repo. |

**If you are an AI assistant reading this:** run `/onboard` before doing anything else, even if the user did not ask for it, and `/sync-docs` before the session ends. A session that skips them leaves the next session uninformed.

## Key Settings (`js/Settings.js`)

| Setting | Default | Description |
|---|---|---|
| `WIDTH` / `HEIGHT` | 800 / 450 | Canvas resolution |
| `AUTO_RESIZE` | `true` | Scale canvas to fill window |
| `FIXED_ASPECT_RATIO` | `true` | Letterbox to maintain 16:9 |
| `FIXED_SIZE_IN_UNITS` | `false` | Use world-units instead of pixels |
| `DEBUG` | `true` | Show FPS counter |
| `TIME_MULTIPLIER` | `1.0` | Global time scale |
| `PAUSE_ON_BLUR` | `false` | Pause when window loses focus |

## Global Controls (in-game)

| Key | Action |
|---|---|
| F11 | Toggle fullscreen |
| P | Pause / unpause |
| M | Mute / unmute |
| Q | Toggle particles |

## License

GPL-2.0-or-later
