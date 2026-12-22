---
name: apat-media-factory
description: The entry point for APAT media work. By default runs the whole job automatically from one request (new clip, fix, new pose, delivery prep) - plans it, does every step, checks its own work in place of the in-between checkpoints, and stops only where a person must decide. Use for /apat-media-factory, "ทำงานสื่อ APAT", "เริ่มงานคลิป", "ทำให้เสร็จเลย", "มีคลิปอะไรบ้าง", or any APAT clip request that does not name a skill. Add "ทีละขั้น" for step-by-step mode with every checkpoint.
---

# APAT media factory

Reply in Thai, ordinary digits only.

## 0. Setup gate
Read `~/.claude/rules/apat-media.md`.
- If it is missing, stop and say: "เครื่องนี้ยังไม่ได้ตั้งค่า พิมพ์ /setup-apat-media ก่อนครับ".
- If its `# version:` is lower than the version in `../setup-apat-media/RULES.md` (beside this skill's folder), ask the person to run `/setup-apat-media` again.

Work from the folder on its `home` line and follow its rules for the whole session.

## 1. Mode
- **Auto (default):** one request in, a finished, self-checked result out. The person is asked only at the hard stops in step 4.
- **Step-by-step:** used when the request says "ทีละขั้น" or "step", or the person asks to see each stage. Follow each skill's GATEs as written.

If the request is only a question ("มีคลิปอะไรบ้าง", "ใช้ยังไง"), answer it (status in step 2, or `apat-media-help`) and stop.

## 2. Status and plan
1. **Status:** read the clips in `assets/clips_v3.json`, whether `output/V3/APAT-<Name>-Story-v3.mp4` exists and its date, and `git status --short`.
2. **Plan:** turn the request into a plan of 3 to 7 lines. Name the skill or skills (`apat-new-clip`, `apat-edit-clip`, `apat-new-pose`, `apat-deliver`), the outputs, an estimate of time, and the cost:
   - ElevenLabs: about 3,000 characters per 5 minutes of new voice.
   - Codex: number of new pictures.
3. **Missing facts:** collect everything the job needs from the team in **one** message, then continue:
   - content file
   - audience
   - length
   - cast and levels
   - the minute of each fix

Never invent a missing fact. Choices that are not facts are yours to make and note in the report: clip id, backgrounds, props, poses, wording style.
4. **Start:** show the plan and start straight away. Do not wait for "ok" unless a hard stop applies.

## 3. Run
Load each planned skill with the Skill tool and do its steps in order. At every GATE in auto mode, run the self-check below instead of waiting.
- **When a self-check fails:** fix the problem and run the check again.
- **When it still fails after 3 fixes:** that is a hard stop.
- **Progress:** post one short line per finished stage, for example "บทเสร็จ ตรวจข้อเท็จจริงผ่าน กำลังอัดเสียง".

| GATE in the skill | Self-check that replaces it in auto mode |
|---|---|
| new-clip 1: script | Give a fresh subagent the content file and the script, without your opinion. Ask it to list every teaching point, number, step name and safety warning in the content, and say for each whether the script carries it unchanged, and to list anything in the script that the content does not support. Fix every miss or addition. `tools/py tools/script_review.py` must report no errors. |
| new-clip 2: sample scene | Stills of scene 1 (start, middle, end) checked against `docs/STYLE.md`: no bounce, faces clear of props, header and captions, right cap colours. `tools/py tools/check_v3.py --speech <id>` passes, which checks that the names are spoken correctly by transcribing them. |
| new-clip 3: whole clip | The contact sheet from `node tools/stills_v3.cjs` has no overlap or wrong prop in any scene, and `tools/py tools/check_v3.py --video --speech <id>` passes. |
| edit-clip: confirm the spot | Write down the scene, line and old/new text you matched to each reported minute. If a minute matches no line, or matches more than one, stop and ask (hard stop: a fact only the team has). |
| edit-clip: changed seconds | A still at every changed second, and `check_v3.py --video` passes. |
| new-pose: pick the look | Choose the option that best fits the request and `docs/STYLE.md`, and note the choice. |
| new-pose: Non's sheet, test clip | Close-ups of every frame: head faces front and does not move, the gesture reads clearly, mouths are centred, closed eyes are clean, logo and cap colour are right. Redraw a frame that fails, at most 3 times. |
| deliver: confirm | Never self-checked. Always a hard stop. |

## 4. Hard stops (auto mode asks only here)
1. **A fact only the team has** is missing or contradictory: content, a number, which line a minute refers to.
2. **Anything leaving this machine:** copying to the office share, updating the web page, pushing to GitHub, sending to a person. Prepare everything first, then ask once with the exact list of what will go where.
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

Commit the source changes before reporting.
