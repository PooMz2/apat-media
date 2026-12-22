---
name: setup-apat-media
description: First-run setup for the apat-media skills. Checks that this machine can make APAT clips (project folder, Python, Remotion, ffmpeg, Codex, ElevenLabs key, office share) and installs the team's usage rules as an always-loaded rule file. Run once per machine before /apat-media-factory, and again after an update. Use for /setup-apat-media, "ติดตั้ง apat media", "ตั้งค่าเครื่องทำคลิป".
---

# Setup apat-media

Reply in Thai, ordinary digits only. This writes one file, the rule file below, and changes nothing else. Re-running it is safe: it overwrites the rule file with fresh values.

- Rule file: `~/.claude/rules/apat-media.md`. Claude Code loads every file in `~/.claude/rules/` into each new session, so the rules apply from the next session on.
- Template: `RULES.md` next to this file.

## 1. Find the project folder
Default `~/Documents/KAIZEN`. If the rule file exists, start from its `home` line. Confirm it is right: it must contain `video/src/v3/StoryV3.tsx`, `tools/check_v3.py` and `assets/clips_v3.json`. If not, ask the person where the folder is (AskUserQuestion). If it is not on this machine at all, stop: this pack only works on a machine that has it.

## 2. Check the machine
Run each check from the project folder and record pass or fail. Never print a key's value.

| Check | How | Fix to suggest |
|---|---|---|
| git repo | `git -C <home> rev-parse --is-inside-work-tree` | `git init` and a first commit |
| Python tools | `<home>/.venv/bin/python -c "import PIL, numpy, scipy"` | `python3 -m venv .venv` then install `requirements` the project lists |
| Remotion | `test -x <home>/video/node_modules/.bin/remotion` | `cd video && npm install` |
| ffmpeg | `<home>/video/node_modules/@remotion/compositor-linux-x64-gnu/ffmpeg -version` | comes with Remotion |
| Chrome (manual PDF) | `command -v google-chrome` | install Google Chrome |
| ElevenLabs key | `grep -c '^ELEVENLABS' <home>/.env` is at least 1 | person adds the key to `.env` themselves |
| Codex images | `codex login status < /dev/null` | person runs `! codex login` |
| Office share | `ls "/run/user/$(id -u)/gvfs/smb-share:server=192.168.0.6,share=activity/APAT_สื่อ"`; if missing try `gio mount smb://192.168.0.6/activity < /dev/null` once | connect to the office network; delivery then keeps local copies only |
| Art and rules | `<home>/.venv/bin/python <home>/tools/check_v3.py` | read its failures |

A failed share or Codex check does not block setup: say which skills are limited (no share: delivery is local only; no Codex: no new art).

## 3. Write the rule file
Fill the template: `{{HOME_DIR}}` the project folder, `{{SHARE_DIR}}` the share's `APAT_สื่อ` path (or `not connected`), `{{DATE}}` today's local date. Overwrite `~/.claude/rules/apat-media.md` with the result.

## 4. Report
A short table of the checks (ผ่าน / ไม่ผ่าน and the fix), then: "ตั้งค่าเสร็จแล้ว เปิด session ใหม่ แล้วพิมพ์ /apat-media-factory เพื่อเริ่มงาน ถ้าสงสัยอะไร พิมพ์ /apat-media-help". Summarise the usage rules in 5 lines (start from the factory, stop at checkpoints, ask before sending out, a person judges sound, invent no facts).
