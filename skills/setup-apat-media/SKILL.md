---
name: setup-apat-media
description: First-run setup for the apat-media skills on Windows or Linux. Checks the machine, downloads the APAT studio kit (characters, backgrounds, props, music, clip engine, style) if the machine has none, installs what it needs, and installs the team's usage rules as an always-loaded rule file. Run once per machine before /apat-media-factory, and again after an update. Use for /setup-apat-media, "ติดตั้ง apat media", "ตั้งค่าเครื่องทำคลิป".
---

# Setup apat-media

Reply in Thai, ordinary digits only. Re-running is safe: every step skips what is already done, and the rule file is overwritten with fresh values. Ask before installing any program or downloading the kit.

- Rule file: `~/.claude/rules/apat-media.md` (on Windows `~` is `%USERPROFILE%`). Claude Code loads every file in `~/.claude/rules/` into each new session.
- Template: `RULES.md` next to this file.
- Studio kit: private repo https://github.com/PooMz2/apat-media-studio with the characters, backgrounds, props, music, clip engine, tools, example scripts and `docs/STYLE.md`, so clips come out in the approved v3 style.

## 0. Which system
Run `uname -s`: `Linux` is Linux; `MINGW64_NT-...` or `MSYS_NT-...` is Windows (Claude Code on Windows runs commands in Git Bash, so the same bash commands work). Note it; the table below says where the two differ.

## 1. Find or get the project folder
The `home` line of an existing rule file, else `~/Documents/KAIZEN`. It must contain `video/src/v3/StoryV3.tsx`, `tools/check_v3.py` and `assets/clips_v3.json`. If not there, ask where it is.
No project folder on this machine: offer to download the studio kit (about 600 MB) with `git clone https://github.com/PooMz2/apat-media-studio.git ~/Documents/KAIZEN`. If it is refused, the person's GitHub account has not been invited to the private repo yet: ask them to get an invitation from the repo owner, then run setup again.
Already a studio clone (its `origin` is apat-media-studio): offer `git pull` so art and engine are current.

## 2. Check and install
Run from the project folder; record pass or fail. Never print a key's value.

| Check | How | Fix (ask first) |
|---|---|---|
| git | `git --version` | Windows: install Git for Windows (Claude Code needs it anyway) |
| Python 3.11+ | `python3 --version` (Linux), `py -3 --version` or `python --version` (Windows) | install Python from python.org; on Windows tick "Add to PATH" |
| Project Python | `tools/py -c "import PIL, numpy, scipy"` | Linux: `python3 -m venv .venv && .venv/bin/pip install -r requirements.txt`. Windows: `py -3 -m venv .venv && .venv/Scripts/pip install -r requirements.txt` |
| Node.js 20+ | `node --version` | install Node.js LTS from nodejs.org |
| Clip engine | `test -x video/node_modules/.bin/remotion` (Windows also accepts `remotion.cmd`) | `cd video && npm ci` |
| ffmpeg | `cd video && npx remotion ffmpeg -version` | comes with the clip engine |
| Chrome (manual PDF, guide pages) | `bash tools/build_manual.sh` finds it | install Google Chrome |
| ElevenLabs key | `grep -c '^ELEVENLABS' .env` is at least 1 | the person adds `ELEVENLABS_API_KEY=...` to `.env` themselves, never in chat |
| Codex images | `codex login status < /dev/null` | install the Codex CLI (`npm i -g @openai/codex`), then the person runs `! codex login` |
| Office share | Linux: `ls "/run/user/$(id -u)/gvfs/smb-share:server=192.168.0.6,share=activity/APAT_สื่อ"`, if missing try `gio mount smb://192.168.0.6/activity < /dev/null` once. Windows: `ls "//192.168.0.6/activity/APAT_สื่อ"` | be on the office network; on Windows open `\\192.168.0.6\activity` in Explorer once and sign in |
| Character voices | `tools/py tools/voices_check.py` (free, reads only) | a cloned voice lives in one account: use the company ElevenLabs key, or ask the owner to share the voice |
| Brand lock | `tools/py tools/brand_lock.py check` | a locked file changed on this machine: `git checkout` it, or ask the owner |
| Art and rules | `tools/py tools/check_v3.py` | read its failures |

No share, no Codex or no ElevenLabs key does not block setup: say which skills are limited (no share: delivery is local only; no Codex: no new art; no key: no new voice, though the 5 approved clips can still be re-rendered from the voice tracks in the kit).

## 3. Write the rule file
Fill the template: `{{HOME_DIR}}` the project folder as an absolute path in the form bash uses (for example `/c/Users/<name>/Documents/KAIZEN` on Windows), `{{SHARE_DIR}}` the `APAT_สื่อ` path that worked (or `not connected`), `{{DATE}}` today's local date, `{{PACK_VERSION}}` the `version` in the pack's `.claude-plugin/plugin.json` (the pack root is one level above this skill's real folder: `readlink -f` it). Overwrite `~/.claude/rules/apat-media.md`. Never touch `~/.claude/rules/apat-media-local.md` (the person's own workflow from `/apat-media-reflect`).

**Codex or Cursor on this machine** (`~/.codex` or `~/.cursor` exists, or the person says they use one): also write the filled rules to `AGENTS.md` in the project folder, followed by the line `Also follow ~/.claude/rules/apat-media-local.md if it exists.` Both tools read a project's `AGENTS.md`; it is in `.gitignore`, so it stays on this machine. Offer `./install.sh --codex` or `--cursor` from the pack so the skills appear there too (`$apat-media-factory` in Codex).

## 4. Report
**What's new:** if the old rule file had a `# pack-version:` lower than the new one, or had none, show the `CHANGELOG.md` entries (pack root) newer than it, as 3 to 6 plain Thai lines, before the check table.

A short table of the checks (ผ่าน / ไม่ผ่าน and the fix) and which system this is, then: "ตั้งค่าเสร็จแล้ว เปิด session ใหม่ในโฟลเดอร์โปรเจกต์ แล้วพิมพ์ /apat-media-factory เพื่อเริ่มงาน ถ้าสงสัยอะไร พิมพ์ /apat-media-help". Summarise the usage rules in 5 lines (start from the factory, stop at checkpoints, ask before sending out, a person judges sound, invent no facts) and point to `docs/STYLE.md` for the clip style.
