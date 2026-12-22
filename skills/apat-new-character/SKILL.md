---
name: apat-new-character
description: Add a new character to the APAT v3 cast in the approved hand-drawn style - look, all 10 poses with talking mouths and blinks, walk and turn, cap colour by level, and a voice the team picks by listening. The existing characters (Non, Ton, Fa, May, narrator) stay exactly as they are. Use for "ตัวละครใหม่", "เพิ่มตัวละคร", "อยากได้คนใหม่ในคลิป", "/apat-new-character".
---

# New v3 character

## Before you start
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and ask the person to run `/setup-apat-media`. Work from the folder on its `home` line and follow its rules. Commands are bash (Git Bash on Windows); run the project's Python as `tools/py`. When `apat-media-factory` runs this skill in auto mode, replace each GATE with the self-check in the factory's table and keep going; called directly, every GATE waits for the person. The voice GATE always waits for a person, because you cannot hear.

Reply in Thai, ordinary digits only.

## Rules for a new character
- **Add only.** Non, Ton, Fa, May and the narrator are brand-locked: never redraw, rename, re-voice or recolour them. A new character must look clearly different from all four.
- **Same world:** same art style, same company uniform with the real logo (stamped by code, never drawn), cap colour by the character's level (notice 028/2566), or no cap for office staff like May.
- **The team gives the facts:** name, role, level, office or production, and personality. Never invent the person's job or level. Look details (hair, build, glasses) may be your suggestion, agreed at GATE 1.
- **Pictures:** Codex only, through `tools/gen_assets.py` (account quota, no extra cost). Never OpenRouter. A full character is about 25 pictures and 1 to 2 hours.
- **Not a real employee:** never base a face on an employee photo, and never upload one anywhere.

The method is the one that redrew Non and May without glasses:
1. Draw one base picture.
2. Redraw every sheet of an existing character frame by frame with the new person.

This keeps arm timing, walk and turn identical to the cast. `tools/new_character.py` writes the picture orders and does the building.

## 1. Agree who it is
Collect in one message: Thai name, short ASCII id (`kla`), role, level, office or production, glasses or not, a few words on looks and personality, and which existing character moves most like them (`--like non|ton|fa|may`; the sheets are copied from that one).

**GATE 1:** read it back as one line, and the person agrees.

## 2. Base picture
Write the picture orders, draw the base, and pick an option:
1. Run `tools/py tools/new_character.py plan <id> --like <who> --desc "<looks in English>" [--glasses] [--no-cap] [--female]`.
2. Run `tools/py tools/gen_assets.py assets/manifest_v3_char_<id>_base.json`. This draws 2 options.
3. Look at both. Each must be front-facing, in the same style and size as the cast, with blank white labels, and must not look like an existing character.

**GATE 2:** show both options. Then run `tools/py tools/new_character.py pick <id> a|b`.

## 3. All sheets
1. Run `tools/py tools/gen_assets.py assets/manifest_v3_char_<id>_sheets.json --jobs 3`. This draws 10 poses, walk and turn.
2. Look at every sheet:
   - the same person in every frame
   - the same number of frames and the same arm positions as the model character's sheet
   - glasses and cap consistent
   - nothing touching between frames

   To redraw a sheet, delete it and run the manifest again. Existing outputs are skipped.
3. Run `tools/py tools/new_character.py blinkrefs <id>`, then `tools/py tools/gen_assets.py assets/manifest_v3_char_<id>_blink.json`. These are the closed-eye drawings. Look at them: the eyes are simple closed lines, and nothing else changes.

## 4. Build
1. Run `tools/py tools/new_character.py build <id> --level <N>`. It cuts every pose, stamps the logo, recolours the cap for the level, makes talking mouths and blinks, and cuts walk and turn.
2. `status` at the end must say 22 of 22. Fix any `NO BLINK` or missing folder by redrawing that sheet or blink.
3. Look at close-ups of every pose's frames, as in `apat-new-pose`:
   - the head stays still
   - mouths are centred
   - the logo and cap colour are right
   - closed eyes are clean

## 5. Voice
1. Run `tools/py tools/find_voice.py --gender <male|female> --age <young|middle_aged>`. It lists Thai voices with preview links and is free. Offer 3 to 5 that fit the role and are not already used by the cast.

**GATE 3 (always a person):** the person listens and picks one.

2. Register the character: `tools/py tools/new_character.py register <id> --name "<Thai>" --color <lime|mint|sky|orange|#hex> --level <N> --voice-id <id> --voice-name "<name>" --role "<Thai>" [--glasses] [--no-cap]`. This adds them to `characters.json` (screen order: right of the existing cast unless `--order`), `voices.json` and `cast_v3.json`.
3. Add the Thai name to `assets/pronounce.json` only if the voice reads it wrong.

## 6. Prove it
1. Run `tools/py tools/check_v3.py`. It must pass, including the brand lock: the owner's characters must be unchanged.
2. Run `bash tools/preview_bg.sh office <id>,non`. This is a still of the new character beside Non, at the right size.
3. A 2-line test with the voice is optional and costs about 100 ElevenLabs characters. Ask before recording.

**GATE 4:** show the preview and the close-ups.

4. Commit the art in `video/public/assets/char_v3/` (`<id>_*`, `*_<id>`), the manifests, `characters.json`, `voices.json`, `cast_v3.json` and `charV3Blink.json`.

Use the character in a clip like any other: `"who": "<id>"` in the script. Another level for an existing new character is a second build with a tag, as `non-L3` was made.

## Share with other machines
On the main clip machine, offer `bash tools/publish_studio.sh` and the studio push. Ask first, because it goes to GitHub. On other machines, commit and tell the owner.
