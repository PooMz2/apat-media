---
name: apat-new-clip
description: Make a new APAT v3 training clip (vertical 1080x1920 cartoon with Thai voice-over) from a content file, from script to finished, checked video. Use when the team asks for a new clip, e.g. "ทำคลิปใหม่", "ทำคลิป v3 เรื่องใหม่", "/apat-new-clip".
---

# New APAT v3 clip

## Before you start
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and ask the person to run `/setup-apat-media`. Work from the folder on its `home` line (all paths below are relative to it) and follow its rules. Commands are bash (Git Bash on Windows); run the project's Python as `tools/py` so it works on Linux and Windows. When `apat-media-factory` runs this skill in auto mode, replace each GATE with the self-check in the factory's table and keep going; called directly, every GATE waits for the person.

The person typing is a team member, not a programmer. Reply in Thai, use ordinary digits (0-9) only, never Thai numerals. Stop at every **GATE** and wait for their answer; never skip one because the work "looks fine".

Read first: `docs/manual/manual.html` chapters 3, 5 and 8 (what the team was promised), `scripts_v3/BRIEF.md` (script rules), `scripts_v3/STAGE_BRIEF.md` (staging rules).

## Hard rules
- Never use OpenRouter for pictures or video (audio only). Pictures come from Codex (`tools/gen_assets.py`); never run `tools/video_gen.py`.
- Voice says APAT as "เอ พี เอ ที" and Kaizen as "ไคเซ็น": spoken forms in `assets/pronounce.json`. Add every new English name or acronym there before recording.
- Cap colour follows the character's level (L1 yellow, L2 dark blue, L3 green, L4 sky, L5-L6 grey, L7 gold, L8+ white). May wears no cap.
- Style already approved: characters do not bounce, dialogue is lively, music quiet under speech, camera moves. Do not change `StoryV3.tsx` or `Speaker.tsx` for one clip.
- Invent no facts or numbers. A figure that is only an illustration is marked ตัวอย่าง or ข้อมูลสมมติ.

## 1. Collect the brief
Ask for anything missing, in one message: the content file (put it in `inputs/<id>/`), Thai title, audience (level and department), length in minutes, which characters and each one's level. Choose a short ASCII id (`safety`) and a file name (`Smart-Safety`), and tell them.

## 2. Script
Write `scripts_v3/<id>.json` by `scripts_v3/BRIEF.md`, with the lively tone of `scripts_v3/LIVELY_BRIEF.md` and the ear rules of `scripts_v3/EAR_BRIEF.md`. Every line gets a `mood` from `MOODS` in `tools/tts.py`. Add `"action"` (`surprise`, `realize`, `cheer`, `hips`, `wave`) only where the person asks for that pose; other poses are chosen automatically from the mood and words. Budget about 10 Thai characters per second of running time.
Keep it tight and alive (the team rejected a 3:23 clip as "ยืดเยื้อ" and approved the same content at 2:34):
- One idea per line, about one caption line long (40-60 Thai characters). Drop a line that repeats what someone just said; merge two narrator lines into one.
- Keep each character's voice steady through the clip: pick 2-3 neighbouring moods that fit the person and stay there. A calm mood (`thoughtful`, `proud`) on upbeat Non made him sound like a different person; Non stays on `excited`, `curious`, `cheerful`.
- A clip that teaches rules gets 2-3 **example situations** ("ตัวอย่างนะคะ ..."): a short, concrete moment (a party with car keys beside the glasses, 2 a.m. yawning at the wheel, a crash on the roadside) and then the right action. Mark them ตัวอย่าง; they illustrate, they add no new facts. Each gets its own short scene with a big picture (step 3).
- Several characters speaking the same line together: add `"with_prev": true` to the 2nd, 3rd... line; they start with the line before and each voice is mixed at half volume.
- Compare the estimated length from `script_review.py` with the length agreed in step 1 before showing the script, and cut until it fits.

Register the clip: add `"<id>": "<Name>"` to `assets/clips_v3.json`, and the cast levels to `clips` in `assets/cast_v3.json`.
Run `tools/py tools/script_review.py` (writes `scripts_v3/REVIEW.md`, all clips) and fix what it reports. For a second opinion from another AI maker, `bash tools/review_gpt.sh inputs/<id>/<content> <script as plain text>` compares the script with the content (GPT through Codex, read-only).

**GATE 1:** show the script scene by scene in Thai (heading, who says what), the total characters and estimated minutes. Ask them to check every fact, number, step name and safety warning. Apply corrections and show again until they approve.

## 3. Voice and first staging
- Run `tools/py tools/audio_v3.py <id>` (ElevenLabs; about 3,000 characters per 5 minutes; lines are cached, so re-running only records changed lines). It writes `video/src/v3/timeline_<id>.json`.
- Run `tools/py tools/stage_v3.py <id>` for a first `video/src/v3/stage_<id>.json`. Set `skins` for any character not at the default level (`non-L3`, `non-L6`, `ton-L7` exist). A level whose art is not built yet: build it first (`tools/build_action.py <who> <pose> <level>` for all 10 poses, plus walk and turn) and look at it.
- Register in `video/src/Root.tsx`: import `timeline_<id>.json` and `stage_<id>.json` like the others and add the clip to the `V3` array.
- Fill the staging by `scripts_v3/STAGE_BRIEF.md` (backgrounds, props, points).
- **Example situation scenes:** draw the situation as a background-style picture with `tools/gen_assets.py` (2 options, no people, subject in the middle band), crop the middle to a square card with rounded corners and a thin gold frame into `video/public/assets/props/<name>_card.png`, and stage the scene as `{"card": true, "props": [{"src": "props/<name>_card.png", "x": 540, "y": 1110, "w": 840, "at": 0.3}]}`. A scene without characters is always drawn as a card by the locked renderer, so the picture must be a prop; at y 1110 it clears the heading and the captions.
- **A prop in a scene with characters:** the camera goes wide when a prop appears, but cuts back to the speaker at the next line start. To keep the wide shot through a line, set the prop's `at` about 0.4 s after that line starts (seconds from the scene start). Keep it below the heading chips (y about 690, w about 240).
- **Per-clip music and effects (optional, the team's choice):** when the person wants other music for this clip, make 2-3 options with `tools/py tools/music.py <name> "<prompt>"` (instrumental, no vocals, even level, loopable; never a commercial song), copy the picked one to `video/public/audio/v3/music_<name>.mp3` and set `"music": "audio/v3/music_<name>.mp3"` and `"sfx": {"whoosh": "<name>", "pop": "<name>", "tick": "<name>"}` in the stage file replace the theme and effects for this clip only; clips that name neither keep the approved ones. New effects can be made in code with `tools/sfx_synth.py`. A person approves the sound by listening. A prop or background that does not exist yet is drawn with `tools/gen_assets.py` and shown to the person before use. A prop can also be a three.js model (`"model3d": "shield"` in place of `"src"`): see the `apat-3d` skill.

## 4. Sample scene
Render scene 1 only, from `video/`:
`npx remotion render src/index.ts v3-<id> "../output/ตัวอย่าง-<id>-ฉาก1.mp4" --frames=0-<scene 2 start x 60> --codec=h264 --gl=swangle --log=error < /dev/null`
Look at stills of it yourself first (take frames from the file with `npx remotion ffmpeg` run inside `video/`).

**GATE 2:** give the file path and ask them to judge voice, music level, motion and camera. You cannot hear audio, so the voice verdict is theirs.

## 5. Whole clip
- `tools/render_v3.sh <id>` (skips an up-to-date render; an interrupted run can just be started again). About 1 minute of rendering per minute of clip.
- `node tools/stills_v3.cjs <scratch dir> <id>`: look at the contact sheet. Nothing may cover a face, the header or the captions.
- `tools/py tools/check_v3.py --video --speech <id>`; fix every failure. Copy the render to `output/V3/APAT-<Name>-Story-v3.mp4` so the person can watch it.
- Looking at stills, zoom on the talking mouths of every speaker (they are the first thing the team notices). `check_v3.py` also fails on a logo inside a mouth or a mouth off its place.
- Commit (`git add` the script, timeline, stage, Root.tsx, registry, new art; not video).

**GATE 3:** ask them to watch the whole clip and list any fix by minute and second. Fixes go through the `apat-edit-clip` skill. Delivery goes through `apat-deliver` and needs their go.

## Share with other machines
After approval, offer to update the studio kit so every machine gets the new work: `bash tools/publish_studio.sh`, then push `~/Documents/apat-media-studio` (ask first: it goes to GitHub). Only the main clip machine, which holds the original files, does this; on other machines, commit and tell the main machine's owner instead.
