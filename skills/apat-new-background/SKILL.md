---
name: apat-new-background
description: Add a new background (location) for APAT v3 clips in the approved painted style - a warehouse, canteen, parking lot, inspection room - and check it with the cast standing in it before use. Existing backgrounds stay as they are. Use for "ฉากใหม่", "ฉากหลังใหม่", "อยากได้สถานที่ใหม่", "/apat-new-background".
---

# New v3 background

## Before you start
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and ask the person to run `/setup-apat-media`. Work from the folder on its `home` line and follow its rules. Commands are bash (Git Bash on Windows); run the project's Python as `tools/py`. When `apat-media-factory` runs this skill in auto mode, replace each GATE with the self-check in the factory's table and keep going; called directly, every GATE waits for the person.

Reply in Thai, ordinary digits only.

## Rules
- **Add only.** The existing backgrounds in `video/public/assets/bg/` are brand-locked. A new one gets a new name.
- **Style:** the same painted anime look, golden-hour light, warm orange, purple and teal, an empty room with no people and no text. The top quarter and the bottom third stay calm for the header and captions, and the floor sits about three quarters down so the characters stand in it.
- **Look first:** check whether an existing background already fits (`ls video/public/assets/bg/`). The clean rooms are cnc_line, workbench, training_room, office, meeting_room, qc_room and exterior_logo.
- **Pictures:** Codex only, through `tools/gen_assets.py`. Never OpenRouter. 2 pictures per background.
- **Real places:** a photo of the real place may be used as an extra reference only if it shows no people. Never upload employee photos.

## 1. Agree the place
Ask what the place is and what must be visible in it, for example racks with blue bins and a forklift lane. Write it as one English location line and choose a short name (`warehouse`).

**GATE 1:** the person agrees the description.

## 2. Draw
1. Run `tools/py tools/new_background.py plan <name> "<location in English>"`, then `tools/py tools/gen_assets.py assets/manifest_v3_bg_<name>.json`. This draws 2 options.
2. Look at both options with the cast in them:
   - Run `tools/py tools/new_background.py pick <name> a`.
   - Run `bash tools/preview_bg.sh <name> non,ton`.
   - Repeat both steps with `b`.

   The dashed boxes mark the header and caption areas, which must stay calm. The characters' feet must sit on the floor, not float over a wall. Light and colours must match the other backgrounds, and there must be no people or text in the picture.

**GATE 2:** show both previews, then pick the chosen option.

## 3. Use and commit
Use it in a stage file as `"bg": "<name>"`. `tools/py tools/check_v3.py` fails if a stage names a background that does not exist. Commit `video/public/assets/bg/<name>.jpg` and the manifest; the `_a` and `_b` options are not needed.

## Share with other machines
On the main clip machine, offer `bash tools/publish_studio.sh` and the studio push. Ask first. On other machines, commit and tell the owner.
