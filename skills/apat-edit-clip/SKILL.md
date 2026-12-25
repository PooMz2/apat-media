---
name: apat-edit-clip
description: Fix something in an existing APAT v3 clip, located by minute and second - wording, pronunciation, a pose, a prop, a background, cap colour, music. Use when the team says what is wrong in a clip, e.g. "แก้คลิป", "นาที 1:20 พูดผิด", "เปลี่ยนท่าตอน...", "/apat-edit-clip".
---

# Fix an existing APAT v3 clip

## Before you start
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and ask the person to run `/setup-apat-media`. Work from the folder on its `home` line (all paths below are relative to it) and follow its rules. Commands are bash (Git Bash on Windows); run the project's Python as `tools/py` so it works on Linux and Windows. When `apat-media-factory` runs this skill in auto mode, replace each GATE with the self-check in the factory's table and keep going; called directly, every GATE waits for the person.

Reply in Thai, ordinary digits only. Clip ids and file names are in `assets/clips_v3.json`. Hard rules of `apat-new-clip` apply (no OpenRouter pictures, pronunciation file, cap by level, invent no facts).

## 1. Find the spot
For each reported time, read `video/src/v3/timeline_<id>.json` and find the scene and line playing then. Look at a frame of `output/V3/APAT-<Name>-Story-v3.mp4` at that second. Repeat back in Thai what you found ("นาที 1:20 คือฉาก 4 ประโยคของพี่ต้นที่ว่า ...") and what you will change. If the report is unclear, ask before editing.

## 2. Make the change in the right file
| Problem | Change | Then |
|---|---|---|
| Wrong words, facts, a line to add or drop | the line in `scripts_v3/<id>.json` (keep 90 characters max) | `tools/audio_v3.py <id>` re-records only changed lines |
| A word said wrongly | `assets/pronounce.json` (spoken form; screen text stays) | `tools/audio_v3.py <id>`; ask the person to listen, you cannot hear |
| Voice tone of one line, or a character who sounds like someone else mid-clip | that line's `mood`; keep each character on 2-3 neighbouring moods (Non: excited, curious, cheerful) | `tools/audio_v3.py <id>` |
| "Too long", "ยืดเยื้อ" | shorten every line to one idea, drop repeated lines, merge narrator lines; keep every fact | `tools/audio_v3.py <id>`, then re-time props |
| Mouth looks wrong | zoom on the talking frames of that pose; see `apat-new-pose` step 4 (`MOUTH_SRC`, hat skins) | rebuild the skin, `check_v3.py` |
| Pose of one line | add `"action"` to the line (any of the 10 poses) | `tools/audio_v3.py <id>` (no new recording) |
| Prop, points, background, who stands in a scene | `video/src/v3/stage_<id>.json` by `scripts_v3/STAGE_BRIEF.md` | look at a still of the scene |
| Cap colour / level | `assets/cast_v3.json` and `skins` in the stage file | build the level's art if missing |
| Music of this clip only | 2-3 options from `tools/py tools/music.py <name> "<prompt>"` (instrumental, never a commercial song), the picked one as `video/public/audio/v3/music_<name>.mp3`, and `"music"` in `stage_<id>.json`; never overwrite `music.mp3` | the person listens and picks; render the clip |
| Music level, main theme, motion style for all clips | ask first: it changes every approved clip (owner) | |

After re-recording, later lines move in time. Check that prop `at` times in later scenes of the same clip still match their lines (they count from the scene start, so usually only the edited scene needs a look).

## 3. Rebuild and check
- `tools/render_v3.sh <id>`, then copy `video/out/v3-<id>.mp4` to `output/V3/APAT-<Name>-Story-v3.mp4`.
- Look at a still at every changed spot. Run `tools/py tools/check_v3.py --video <id>` (add `--speech` after a pronunciation change).
- Commit the changed source files.

**GATE:** tell the person exactly which seconds changed and ask them to watch those parts. Send out only through `apat-deliver`, with their go.
