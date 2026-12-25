---
name: apat-media-help
description: Answer questions about the apat-media pack and APAT clip work - which command to use, what each one does, the team rules, how to install or update, what to type, and what to do when something goes wrong. Use for /apat-media-help, "ช่วยด้วย", "ใช้ยังไง", "มีคำสั่งอะไรบ้าง", "ควรใช้คำสั่งไหน", "ติดปัญหา", or any question about how to work with these skills.
---

# apat-media help

Reply in Thai, ordinary digits only, in plain words for a team member who is not a programmer. Answer the question asked; do not start a job. If the answer is "use command X", show the exact line to type and offer to start it.

This file is a map. The files it points to own the details: read the one you route to before quoting it, and trust it when it disagrees with this map. Paths starting with `skills/` or `README.md` are in the pack: find its root with `readlink -f` on this skill's folder and go one level up from `skills/` (the installed skill folders are links into the pack, default `~/Documents/apat-media`); other paths are in the project folder on the `home` line of `~/.claude/rules/apat-media.md` (default `~/Documents/KAIZEN`).

## With no question
Show this menu, then ask what they want to do:

| Type | When |
|---|---|
| `/setup-apat-media` | first time on a machine, after an update, or when told the rules are out of date |
| `/apat-media-factory` | start of every work session. One request and it runs the whole job automatically, asking only for missing facts, extra cost, and before anything is sent out. Add "ทีละขั้น" to approve each stage |
| `/apat-new-clip` | new content, new clip |
| `/apat-edit-clip` | something wrong in a clip, by minute and second |
| `/apat-new-pose` | a gesture the characters do not have, one that looks wrong, or a costume or hat for a clip (e.g. Santa hats), drawn into every pose |
| `/apat-new-character` | a new person in the cast (all poses, walk, voice); the existing four stay as they are |
| `/apat-new-background` | a new location, checked with the cast standing in it |
| `/apat-3d` | 3D objects (three.js) in a scene, or a new 3D model; characters stay 2D |
| `/apat-deliver` | approved clips out to V3, V3-LINE, the office share and the web page |
| `/apat-media-catchup` | back after a break: what is done, what waits for you, which clips need rendering or sending |
| `/apat-media-reflect` | adapt the workflow to how you work (personal rules); cannot change voices, cap colours, characters or other locked brand choices |
| `/apat-media-correct` | owner only: turn a mistake that keeps coming back into an automatic check |
| `/apat-media-help` | this help |

Also say whether setup has been run on this machine: the rule file exists or not, and its `# version:` against `skills/setup-apat-media/RULES.md`.

## Where answers live
| Question about | Read |
|---|---|
| What a command does, its steps and checkpoints | that command's `skills/<name>/SKILL.md` |
| The team rules and why | `skills/setup-apat-media/RULES.md` |
| Install, update, uninstall, plugin install | `README.md` of the pack |
| The whole clip process for people, time per step | `docs/manual/manual.html` chapters 2, 5, 6 (PDF: `docs/manual/คู่มือทำคลิปอบรม-APAT-v3.pdf`) |
| Characters, voices, cap colours by level | manual chapter 3, `assets/cast_v3.json` |
| The 11 poses and when to use each | manual chapter 3 pose table |
| Checking and delivery | manual chapter 7, `skills/apat-deliver/SKILL.md` |
| Fixing an existing clip | manual chapter 8, `skills/apat-edit-clip/SKILL.md` |
| Something went wrong | manual chapter 10 "ปัญหาที่พบบ่อย", then the table below |
| Which clips exist, what is waiting | `tools/py tools/status_v3.py`, or `/apat-media-catchup` |
| 3D objects, which models exist | `skills/apat-3d/SKILL.md` |
| Which characters and backgrounds exist | `video/src/v3/characters.json`, `ls video/public/assets/bg/` |
| What changed in a new version | `CHANGELOG.md` of the pack |
| Using the pack in Codex or Cursor | `README.md` of the pack, section on other AI tools |

## Common problems
| Symptom | Answer |
|---|---|
| A command is not found | the pack is not installed on this machine: in the pack folder run `./install.sh` (Linux) or `powershell -ExecutionPolicy Bypass -File install.ps1` (Windows), then open a new session |
| "ยังไม่ได้ตั้งค่า" from a command | run `/setup-apat-media`, then open a new session |
| Office share missing | Linux: setup and deliver try `gio mount smb://192.168.0.6/activity` once. Windows: open `\\192.168.0.6\activity` in Explorer once and sign in. Otherwise be on the office network; delivery then keeps local copies only |
| No project folder, or a new machine | `/setup-apat-media` downloads the studio kit (PooMz2/apat-media-studio, public: no invitation needed) and installs Python and the clip engine |
| What the clip style is | `docs/STYLE.md` in the project folder |
| No new pictures | Codex quota used up for now (about 150 pictures) or not signed in: `! codex login`; wait and say "ทำต่อ" |
| Voice fails | ElevenLabs key missing in `.env` or credit used up; the person adds the key themselves, never in chat |
| Work stopped halfway (power, closed window) | open a new session in the project folder and type "ทำต่อ": renders and recordings skip finished parts |
| Still sees the old clip | some destination was not refreshed: `/apat-deliver` refreshes all four |
| A factory job stopped halfway (window closed, machine off) | `/apat-media-factory ทำต่อ`: the job log in `jobs/` says where it was, and finished steps are skipped |
| GPT review skipped | Codex is not installed or not signed in: `! codex login`. The Claude review still runs |
| 3D model looks pale, drifts or spins | see the lessons in `skills/apat-3d/SKILL.md`; preview with `bash tools/preview3d.sh <name>` |
| Wants other music for one clip | allowed: `/apat-media-factory เปลี่ยนเพลงคลิป <ชื่อ> เป็นแนว <...>` makes 2-3 options as new files; a person listens and picks. The main theme stays |
| `locked file missing` or `changed` for `theme_b.mp3` / `music.mp3` | the main theme was removed or replaced on this machine: in the project folder run `git pull` and `git checkout -- audio_v3/music/theme_b.mp3 video/public/audio/v3/music.mp3` to get the original back. Never put another song in its place |
| Wants to change a voice, cap colour, character or the style | locked by the owner so every clip looks and sounds the same; `/apat-media-reflect` writes a proposal to send to the owner |
| Wants to change a rule | edit `skills/setup-apat-media/RULES.md` in the pack, raise its `# version:`, commit and push; every machine then reruns `/setup-apat-media` |

If the question is not covered, say so plainly, answer from the files you read, and suggest adding it to this help.
