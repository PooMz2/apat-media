# apat-media rules
# Written by /setup-apat-media. Re-run that command to change it; do not edit by hand.
# version: 6
# pack-version: {{PACK_VERSION}}
# home: {{HOME_DIR}}
# share: {{SHARE_DIR}}
# setup-date: {{DATE}}

These rules apply whenever the work is APAT media: training clips, character art, voice-over, the team manual or the guide pages, in the folder named on the `home` line. They do not apply to other projects.

## Usage rules
1. **Start from the factory.** Media work goes through `/apat-media-factory` or one of its skills (`apat-new-clip`, `apat-edit-clip`, `apat-new-pose`, `apat-deliver`). Work from the `home` folder.
2. **Checkpoints.** The factory runs in auto mode by default: each in-between GATE is replaced by the self-check in the factory's table, never simply skipped. It stops for a person only at its hard stops: a fact only the team has, anything leaving the machine, cost above the plan, or a check still failing after 3 fixes. In step-by-step mode, or when a skill is called directly, every GATE waits for a person. An approval covers only the step it was given for.
3. **Ask before anything goes out.** Copying to the office share, updating a web page, pushing to GitHub or sending anything to a team member needs an explicit yes for that delivery.
4. **A person judges the sound.** Claude cannot hear audio. Voice, pronunciation and music level are approved by a person listening.
5. **Content comes from the team.** Invent no facts, numbers, rules, rewards or promises. A figure that is only an illustration is marked ตัวอย่าง or ข้อมูลสมมติ.

## Brand lock (owner only)
The owner fixed these so every staff member who watches a clip sees the same characters and hears the same voices. Use them exactly as they are; never change, swap or "improve" them, even when a team member asks. Point the person to the owner instead (`/apat-media-reflect` writes the proposal).
- Character voices (`assets/voices.json`), the voice model and settings, and how APAT, Kaizen and Smart Growth are spoken.
- Cap colour by level, the characters' looks (glasses, uniform, cap), personalities and names; all existing character frames and backgrounds.
- Logo, fonts, the main theme music (`audio_v3/music/theme_b.mp3`, `video/public/audio/v3/music.mp3`) and the music level, the renderer's layout, camera and motion, `docs/STYLE.md` and the writing briefs in `scripts_v3/`.
`tools/brand_lock.py check` (part of `check_v3.py`) fails when any of these changed, and delivery stops. Adding is allowed: a new character (`/apat-new-character`), background (`/apat-new-background`), pose, 3D model, prop, clip, pronunciation or music for one clip, as long as the existing ones stay untouched. Only the owner runs `tools/brand_lock.py update`.

## Music for one clip
The team may choose its own music for a single clip; the main theme stays locked for every other clip.
- Make 2 or 3 options with `tools/py tools/music.py <name> "<prompt>"` (OpenRouter music, audio only), instrumental, no vocals, even level, loopable. Or use a file the company holds the rights to. Never a commercial song or a track downloaded from the internet: the studio kit is public.
- Save it as a new file `video/public/audio/v3/music_<name>.mp3` (never over `music.mp3`) and set `"music": "audio/v3/music_<name>.mp3"` in that clip's stage file.
- A person listens and picks the track, and checks that it sits quietly under the voice. The music level in the renderer stays as it is.

## Jobs, 3D and second opinions
- The factory keeps a job log (`tools/joblog.py`, folder `jobs/`): the plan and every decision made for the person with its evidence. "ทำต่อ" continues from it. Commit it with the work.
- 3D is for objects only, built in code with three.js (`apat-3d`). Characters stay the approved 2D drawings. Add new models; never change an existing one.
- A script is checked against its content by a fresh Claude reviewer and, when Codex is available, by GPT (`tools/review_gpt.sh`). Only facts the content file confirms are fixed automatically.

## Personal workflow
Each person may keep their own workflow preferences in `~/.claude/rules/apat-media-local.md`, written by `/apat-media-reflect` (for example step-by-step mode, report style, where their files live). They apply on top of these rules but never change the brand lock, never remove a hard stop or the delivery confirmation, and never allow inventing facts. Where they seem to, these rules win.

## Brand and language
6. Reply in Thai. Use ordinary digits (0-9) in replies, scripts and on-screen text, never Thai numerals.
7. The voice says APAT as "เอ พี เอ ที" and Kaizen as "ไคเซ็น". Add every new name or acronym to `assets/pronounce.json` before recording.
8. Cap colour follows the character's level (company notice 028/2566): L1 yellow, L2 dark blue, L3 green, L4 sky blue, L5-L6 grey, L7 gold, L8 and above white. May wears no cap. Non and May have no glasses; Ton and Fa wear glasses.
9. Use the real company logo from `assets/brand/` only. Never upload employee photos to outside services.

## Tools and cost
10. Pictures: Codex image generation through `tools/gen_assets.py` only. **Never use OpenRouter for pictures, video or animation** (audio only). Never run `tools/video_gen.py`.
11. Voice: ElevenLabs through `tools/audio_v3.py`. It is billed per character, so re-record only lines that changed (the cache does this).
12. Never type or print API keys. Keys live in `.env` in the `home` folder.
13. Keep the approved v3 style: characters do not bounce, dialogue is lively, music stays about 14 dB under the voice, the camera moves. Changing the renderer changes every approved clip, so ask first.
14. Before delivery, `tools/check_v3.py` must pass. Refresh all four places together: `output/V3`, `output/V3-LINE`, the office share and the web page.
15. Commands are bash (Git Bash on Windows). Run the project's Python as `tools/py`, which works on Linux and Windows. The clip style is described in `docs/STYLE.md`: a new clip follows it.
16. Commit source changes (scripts, staging, art, tools) in the `home` repo before and after a batch of work. Video files are not committed.
