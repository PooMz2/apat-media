# Changelog

Newest first. `/setup-apat-media` shows the entries newer than the version a machine last set up with.

## 1.2.0 (2026-12-22)
- **New characters:** `/apat-new-character` adds a person to the cast in the approved style: all 10 poses, walk and turn, cap colour by level, blinks, and a voice the team picks by listening (`tools/find_voice.py`). Non, Ton, Fa, May and the narrator stay locked.
- **New backgrounds:** `/apat-new-background` paints a new location and previews it with the cast standing in it (`tools/preview_bg.sh`).
- The cast now lives in `video/src/v3/characters.json`; the brand lock protects each existing character's entry, so new ones can be added.

## 1.1.0 (2026-12-22)
- **3D objects:** `/apat-3d` puts three.js models into v3 scenes as props, or builds a new one and previews it with `tools/preview3d.sh`. The characters stay 2D.
- **Job log and "ทำต่อ":** the factory writes its plan and every decision to `jobs/`, and `/apat-media-factory ทำต่อ` continues a job that stopped halfway.
- **Catch-up:** `/apat-media-catchup` shows what is done, what waits for you, and which clips need rendering or sending.
- **Second opinion:** GPT (through Codex) checks a new script against its content alongside the Claude reviewer.
- **Brand lock:** voices, cap colours, characters, backgrounds, logo, fonts, music and style are checked before every delivery. `/apat-media-reflect` keeps each person's own workflow, and `/apat-media-correct` (owner) turns repeat mistakes into checks.
- **Codex and Cursor:** `./install.sh --codex` or `--cursor`; setup writes the rules to the project's `AGENTS.md`.
- Rules version 5: run `/setup-apat-media` again.

## 1.0.0 (2026-12-21)
- First release: `/setup-apat-media`, `/apat-media-factory` (auto mode), `/apat-new-clip`, `/apat-edit-clip`, `/apat-new-pose`, `/apat-deliver` and `/apat-media-help`, with the studio kit (characters, backgrounds, music, clip engine, style) for Windows and Linux.
