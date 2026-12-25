---
name: apat-media-factory
description: The entry point for APAT media work. By default runs the whole job automatically from one request (new clip, fix, new pose, new character, new background, 3D prop, delivery prep) - plans it, does every step, checks its own work in place of the in-between checkpoints, and stops only where a person must decide. Use for /apat-media-factory, "ทำงานสื่อ APAT", "เริ่มงานคลิป", "ทำให้เสร็จเลย", "มีคลิปอะไรบ้าง", or any APAT clip request that does not name a skill. Add "ทีละขั้น" for step-by-step mode with every checkpoint; "ทำต่อ" continues an interrupted or waiting job.
---

# APAT media factory

Reply in Thai, ordinary digits only.

## 0. Setup gate
Read `~/.claude/rules/apat-media.md`.
- If it is missing, stop and say: "เครื่องนี้ยังไม่ได้ตั้งค่า พิมพ์ /setup-apat-media ก่อนครับ".
- If its `# version:` is lower than the version in `../setup-apat-media/RULES.md` (beside this skill's folder), ask the person to run `/setup-apat-media` again.

Work from the folder on its `home` line and follow its rules for the whole session. Also follow `~/.claude/rules/apat-media-local.md` if it exists (the person's own workflow from `/apat-media-reflect`); where it conflicts with the team rules or the brand lock, the team rules win.

## 1. Mode
- **Auto (default):** one request in, a finished, self-checked result out. The person is asked only at the hard stops in step 4.
- **Step-by-step:** used when the request says "ทีละขั้น" or "step", or the person asks to see each stage. Follow each skill's GATEs as written.

If the request is only a question ("มีคลิปอะไรบ้าง", "ใช้ยังไง", "ถึงไหนแล้ว"), answer it (`apat-media-catchup` for status, `apat-media-help` for how-to) and stop.

**Continue ("ทำต่อ", "ต่อจากเมื่อกี้", or an unfinished job exists):** run `tools/py tools/joblog.py show`. If a job is unfinished:
- **Waiting at a hard stop:** show its question and take the person's answer, then run `joblog.py resume <id>`.
- **Interrupted:** check the files its last rows name, then continue from the first step not logged `ok`. Every tool skips finished work, so a repeated step costs nothing: voice is cached and renders are stamped.

A new request while a job is unfinished: ask once whether to continue the old job or close it (`joblog.py done <id> "ยกเลิก: ..."`).

## 2. Status and plan
1. **Status:** `tools/py tools/status_v3.py`: every clip's render and delivery state, unfinished jobs, uncommitted changes.
2. **Plan:** turn the request into a plan of 3 to 7 lines. Name the skill or skills (`apat-new-clip`, `apat-edit-clip`, `apat-new-pose`, `apat-new-character`, `apat-new-background`, `apat-3d`, `apat-deliver`), the outputs, an estimate of time, and the cost:
   - ElevenLabs: about 3,000 characters per 5 minutes of new voice.
   - Codex: number of new pictures.
   - Music for one clip: 2-3 options from `tools/music.py`, about 0.1 USD each.
   - New character: about 25 Codex pictures and 1 to 2 hours. New background: 2 pictures.
3. **Missing facts:** collect everything the job needs from the team in **one** message, then continue:
   - content file
   - audience
   - length
   - cast and levels
   - the minute of each fix

Never invent a missing fact. Choices that are not facts are yours to make and note in the report: clip id, backgrounds, props, poses, wording style.
4. **Log:** `J=$(tools/py tools/joblog.py start "<request>" --mode auto|step)`, then `tools/py tools/joblog.py plan $J "<plan>"`. Keep the id for the whole job.
5. **Start:** show the plan and start straight away. Do not wait for "ok" unless a hard stop applies.

## 3. Run
Load each planned skill with the Skill tool and do its steps in order. At every GATE in auto mode, run the self-check below instead of waiting.
- **When a self-check fails:** fix the problem and run the check again.
- **When it still fails after 3 fixes:** that is a hard stop.
- **Progress:** post one short line per finished stage, for example "บทเสร็จ ตรวจข้อเท็จจริงผ่าน กำลังอัดเสียง".
- **Log every decision** you make for the person and every self-check:
  - Run `tools/py tools/joblog.py log $J <step> "<what>" "<why>" "<evidence>" <ok|fixed|failed|skipped>`.
  - Evidence is something a person can open: a file, a still, or a check's output line.
  - Log a choice from step 2 (background, prop, pose, wording) too, with the reason.

| GATE in the skill | Self-check that replaces it in auto mode |
|---|---|
| new-clip 1: script | Give a fresh subagent the content file and the script, without your opinion. Ask it to list every teaching point, number, step name and safety warning in the content, and say for each whether the script carries it unchanged, and to list anything in the script that the content does not support. Fix every miss or addition. Then a second opinion from another AI maker: `bash tools/review_gpt.sh <content file> <script as text>` (GPT through Codex, read-only, about 3 minutes; skip with a log row if Codex is missing).
- **CHANGED, MISSING or ADDED that the content file confirms:** fix it.
- **Wording suggestions:** your call; log what you decided.

`tools/py tools/script_review.py` must report no errors. |
| new-clip 2: sample scene | Stills of scene 1 (start, middle, end) checked against `docs/STYLE.md`: no bounce, faces clear of props, header and captions, right cap colours. `tools/py tools/check_v3.py --speech <id>` passes, which checks that the names are spoken correctly by transcribing them. |
| new-clip 3: whole clip | The contact sheet from `node tools/stills_v3.cjs` has no overlap or wrong prop in any scene, the clip is within the agreed length, every example picture is visible for its whole line, talking mouths look right in a full-size zoom, and `tools/py tools/check_v3.py --video --speech <id>` passes (it includes the mouth check). |
| edit-clip: confirm the spot | Write down the scene, line and old/new text you matched to each reported minute. If a minute matches no line, or matches more than one, stop and ask (hard stop: a fact only the team has). |
| edit-clip: changed seconds | A still at every changed second, and `check_v3.py --video` passes. |
| new-pose: pick the look | Choose the option that best fits the request and `docs/STYLE.md`, and note the choice. |
| new-pose: Non's sheet, test clip | Close-ups of every frame: head faces front and does not move, the gesture reads clearly, mouths are centred, closed eyes are clean, logo and cap colour are right. Redraw a frame that fails, at most 3 times. |
| new-character 1: who | Name, role, level and office or production come from the team (hard stop if missing). The look is your proposal; log it. |
| new-character 2 and 4: base, close-ups | The option most unlike the existing four, front-facing, in cast style. Close-ups pass the same frame checks as new-pose. Redraw, at most 3 times. |
| new-character 3: voice | Never self-checked: a person listens and picks (hard stop). |
| new-background 1 and 2 | Choose the option whose `preview_bg.sh` still has calm text areas, feet on the floor and matching light, and log why. |
| 3d: agree the object | Choose 2 to 5 simple shapes that read at a glance, and log the choice. |
| 3d: preview | Check `tools/preview3d.sh` against the skill's lessons: saturated colour, navy marks, sway only, inside the square. Fix it, at most 3 times. |
| deliver: confirm | Never self-checked. Always a hard stop. |

## 4. Hard stops (auto mode asks only here)
1. **A fact only the team has** is missing or contradictory: content, a number, which line a minute refers to.
2. **Anything leaving this machine:** copying to the office share, updating the web page, pushing to GitHub, sending to a person. Prepare everything first, then ask once with the exact list of what will go where.

At every hard stop, run `tools/py tools/joblog.py wait $J "<the question>"` before asking, so the question survives a closed window.
3. **Cost above the plan:** voice characters or new pictures more than 1.5 times the estimate in step 2.
4. **A check still failing after 3 fixes,** or a change that would alter every approved clip (renderer, music level, motion style).

## 5. Finish
Report in Thai:
1. **What was made:** file paths, length, scenes.
2. **What you checked and how,** each with its result.
3. **The choices you made** for them.
4. **What only a person can do:**
   - Listen to the voice and music, because you cannot hear.
   - Approve the final clip.
5. **One question:** whether to send it to all 4 places now (hard stop 2).

Then run `tools/py tools/joblog.py done $J "<one-line summary>"`. If the person still has to send the clip, the delivery question stays open in the report. Commit the source changes and `jobs/$J` before reporting.
