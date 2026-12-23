---
name: apat-new-pose
description: Draw a new pose (gesture) for the APAT v3 characters non, ton, fa and may as hand-drawn frames, with talking mouths and blinks, or redraw a pose that looks wrong, or dress the cast in a costume or hat for one clip (Santa hat, helmet) as a new skin drawn into every pose. Use when the team wants a gesture that does not exist yet or a costume, e.g. "อยากได้ท่าใหม่", "ท่านี้ไม่เหมือน", "ใส่หมวกซานต้า", "แต่งชุด", "/apat-new-pose".
---

# New pose for the v3 characters

## Before you start
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and ask the person to run `/setup-apat-media`. Work from the folder on its `home` line (all paths below are relative to it) and follow its rules. Commands are bash (Git Bash on Windows); run the project's Python as `tools/py` so it works on Linux and Windows. When `apat-media-factory` runs this skill in auto mode, replace each GATE with the self-check in the factory's table and keep going; called directly, every GATE waits for the person.

Reply in Thai, ordinary digits only. Existing poses: explain, explainL, point, think, thumbs, surprise, realize, cheer, hips, wave (plus walk and turn). Check that the wanted gesture is not one of them first.

Pictures come from Codex image generation through `tools/gen_assets.py` (account quota, no extra cost). Never OpenRouter. Code never paints faces, eyelids or logos: the artist draws them, code only cuts, aligns and copies.

## 1. Agree the pose
Describe 2-3 ways the gesture could look (hands, face, what it must never pass through) and let the person pick (AskUserQuestion). Pick a short English id and a Thai label.

## 2. Draw Non first
Copy the newest manifest pair as a pattern: `assets/manifest_v3_realize_non.json` (sheet) and `assets/manifest_v3_realize_blink.json` (closed-eye drawing). The sheet prompt must say: 5 frames left to right, rest then raise to the pose, head faces the viewer and does not move, blank white logo labels on cap and shirt, which poses it must never pass through, Non has no glasses. References: Non's base picture and an existing finished sheet. Run `tools/py tools/gen_assets.py <manifest>` (existing outputs are skipped: delete a file to redraw it). Look at the sheet. **GATE:** show Non's sheet to the person before drawing the others.

## 3. The other three
Same prompt, references [character base, Non's new sheet] so arm timing matches. Ton and Fa wear glasses, Non and May do not, May has no cap. Draw one closed-eye drawing per character from frame 3 of their sheet: cut the keyed sheet first with `tools/py tools/slice_sheet.py video/public/assets/char_v3/<who>_<p>_sheet.png assets/raw/char_v3/_blinkref/<who>_<p> 900 704` (before logo and cap recolour) and use its `3.png` as the only reference.

## 4. Build
- Add the id to `NEW_POSES` in `tools/build_action.py`; if the face is expressive (open mouth), add it to `MOUTH_SRC` like surprise. Add it to `POSES` in `video/src/poses.ts` (not `Speaker.tsx`, which is brand-locked).
- Build every level: `non <p> '' '' '-L3=3,-L6=6'`, `ton <p> 6 '' '-L7=7'`, `fa <p> 4`, `may <p>` (each as `tools/py tools/build_action.py ...` from the project root).
- Read the output for "NO BLINK". A failed blink match is not proof of a bad drawing: try a per-pose limit in `BLINK_LIMIT` (25), then look at the heads.
- Look at close-ups of every character: talking mouths centred, closed eyes clean, no specks on outlines, cap colour right per level, logo on cap and shirt. Zoom on the mouth of every talking frame at full size: the mouth must open and close in the same face (a pose whose first frames are a different expression, like think, mixes only the mouths of its held frames: set `MOUTH_SRC`), and no logo may land on white teeth. `check_v3.py` fails on both.

## 5. Show and record
- Add the pose to `video/src/PoseTest.tsx` and render `PoseTest` to `output/ตัวอย่างท่าใหม่-<n>ท่า.mp4`; look at frames yourself.
- Add a row to the pose table in `docs/manual/manual.html` (thumbnails `docs/manual/img/q_<who>_<pose>.png`: frame 3 cropped, height 300) and rebuild with `bash tools/build_manual.sh`; keep the page count.
- Run `tools/py tools/check_v3.py`, then commit.

**GATE:** ask the person to approve the pose from the test clip. A new pose appears in a clip only when a script line names it with `"action"`, so approved clips do not change.

## Costume or hat for one clip
A hat or costume is a **new skin** (`nonsanta`, `tonsanta` ...); the approved frames stay as they are. **The artist draws it into every pose.** Do not lay a hat picture over the frames in code: that was tried six times for the Santa hats and always looked pasted on (floating, hair through the hat, cut lines).
1. Hat picture: one clear drawing of the hat alone in `assets/raw/props/`, its tip to the viewer's left.
2. `tools/py tools/hat_redraw.py plan <who> <hat> "<hat in English>" <hat picture>` for each of non, ton, fa, may. It writes a base manifest, a sheets manifest (10 poses, walk, turn) and the looks file.
3. `tools/py tools/gen_assets.py assets/manifest_v3_char_<who><hat>_base.json`, look at the options, `tools/py tools/new_character.py pick <who><hat> a` (or b).
4. `tools/py tools/gen_assets.py assets/manifest_v3_char_<who><hat>_sheets.json`, look at every sheet (tip behind the head in walk and turn), then `tools/py tools/hat_redraw.py fit <who> <hat>`.
5. `tools/py tools/new_character.py blinkrefs <who><hat>`, draw its blink manifest with `gen_assets.py`, then `BLINK_LIMIT=36 tools/py tools/new_character.py build <who><hat>` (the hat raises the head match error, so 36 instead of 25). Hat skins find the mouth from the face, not the outline, automatically.
6. Check that no frame touches the top edge (the hat is cut off). If any does, shrink **every** sheet of that character by the same factor (0.94 worked) and build again, so the size does not jump between poses.
7. Use it in a clip with `"skins": {"non": "nonsanta", ...}` in the stage file. About 86 Codex pictures for 4 characters and 3-4 hours.

## Share with other machines
After approval, offer to update the studio kit so every machine gets the new work: `bash tools/publish_studio.sh`, then push `~/Documents/apat-media-studio` (ask first: it goes to GitHub). Only the main clip machine, which holds the original files, does this; on other machines, commit and tell the main machine's owner instead.
