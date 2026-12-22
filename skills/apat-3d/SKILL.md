---
name: apat-3d
description: Make or use 3D objects in APAT clips with three.js - put an existing 3D model into a v3 scene as a prop, or build a new procedural model (no model files) and check it before use. Use when the team asks for 3D, e.g. "อยากได้ของ 3 มิติ", "ทำไอคอน 3D", "ใส่โมเดล 3D ในฉาก", "three.js", "/apat-3d".
---

# 3D props with three.js

## Before you start
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and ask the person to run `/setup-apat-media`. Work from the folder on its `home` line and follow its rules. Commands are bash (Git Bash on Windows); run the project's Python as `tools/py`. When `apat-media-factory` runs this skill in auto mode, replace each GATE with the self-check in the factory's table and keep going; called directly, every GATE waits for the person.

Reply in Thai, ordinary digits only.

## What 3D means here
- **The objects are 3D; the characters stay 2D.** The characters are the approved hand-drawn ones and are never replaced by 3D figures. That would change the brand, so send it to the owner as a proposal.
- **Models are built in code from simple shapes** (boxes, cylinders, spheres, tori) with three.js, inside the clip engine through `@remotion/three`. There are no model files, no Blender and no downloads. Motion depends only on the frame time: never use `Math.random`, `Date` or a clock.
- **Where models live:**
  - Models: `video/src/hero3d/models.tsx`. The registry is `MODELS` at the bottom of the file.
  - Shared materials and helpers: `parts.tsx`.
  - Lights, camera and framing: `Hero3D.tsx`.
  - `parts.tsx` and `Hero3D.tsx` set the approved 3D look and are brand-locked.
- **In a v3 scene,** a prop in `video/src/v3/stage_<id>.json` takes `"model3d": "<name>"` instead of `"src": "<picture>"`: `{"model3d": "shield", "x": 820, "y": 560, "w": 300, "at": 2.0, "label": "ความปลอดภัย"}`. `check_v3.py` fails on an unknown name. The model fills about half its square, so use `w` about 1.5 times what a picture prop would get.

Models that exist: run `grep -o "^  [a-zA-Z]*: {C" video/src/hero3d/models.tsx`. Examples: bolt, trophy, gear, bulb, leaf, sprout, robot, chip, cap (a graduation cap, not a safety helmet), book, target, shield, medal, magnifier, question, chartUp, chartDown, rocket, hourglass, globe, stairs, team, mentor, tiles, star, clock, coins, clipboard, heart.

## 1. Use an existing model
Pick the model that reads at a glance for the idea and add it as a prop, following `scripts_v3/STAGE_BRIEF.md` for placement:
- keep it clear of faces, the header and captions
- set `at` so it appears when the line mentions it

Look at a still of that moment: from `video/`, run `npx remotion still src/index.ts v3-<id> <scratch>/s.png --frame=<frame> --gl=swangle --log=error < /dev/null`. A prop above y 780 hides during close shots, so pick a frame in a wide shot just after it appears.

## 2. Build a new model
1. **Agree the object:** say in one line what it will look like, using 2 to 5 simple shapes. Prefer a simple object that reads at a glance over a complicated one: a handshake or an open book built from primitives looks wrong. **GATE:** the person agrees the description.
2. **Write it** in `models.tsx` as a new component like the others (`const Helmet: React.FC<ModelProps> = ({t}) => ...`), using the materials and helpers in `parts.tsx`. Then register it in `MODELS` with a short camelCase name, plus `tilt` if it reads better tipped toward the camera.
   - **Add only.** Never change an existing model: the approved V2 clips use them.
3. **Look at it:** run `bash tools/preview3d.sh <name> [background.jpg]`. It renders 3 moments at 2 prop sizes over a v3 background into `output/preview3d/<name>.png`. Check it yourself against the lessons below, and fix and preview again, at most 3 times.
4. **GATE:** show the preview picture.
5. **Commit** `models.tsx`, and `tools/py tools/check_v3.py` must pass.

## Lessons already paid for
- **Colour:** plastic comes out pastel when the key light is too strong. The fix is `PLASTIC_ALBEDO` in `parts.tsx`, which is locked, so ask the owner. Choose saturated base colours instead.
- **Contrast:** white marks vanish on mint or lime. Use navy for marks.
- **Motion:** wide flat models drift off centre when they turn. Use a gentle sway only, never a full spin.
- **Size:** keep the model inside the square, or it runs into nearby text.
- **Render speed:** on a machine without a GPU, each 3D prop adds about 8 to 11 seconds per 2 seconds of clip (software GL, `--gl=swangle`). Put a few in a clip, not one in every scene.
- **Build location:** build inside `video/`. A separate project cannot find Chrome.

## Share with other machines
A new model is a source change in the project. On the main clip machine, offer `bash tools/publish_studio.sh` and the studio push, and ask first. On other machines, commit and tell the owner.
