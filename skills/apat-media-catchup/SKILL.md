---
name: apat-media-catchup
description: Catch a person up on APAT media work after being away - which clips are current, which need rendering or delivering, which factory jobs are unfinished or waiting for an answer, and what changed recently. Reads only, starts nothing. Use for /apat-media-catchup, "สรุปงาน", "ถึงไหนแล้ว", "มีอะไรค้าง", "งานเป็นยังไงบ้าง", "ตามงานให้หน่อย".
---

# apat-media catch-up

Reply in Thai, ordinary digits only, in plain words. Read only: start no job, render nothing and send nothing.

Read `~/.claude/rules/apat-media.md` for the `home` folder. If it is missing, say setup has not been run and stop.

## 1. Gather (from the home folder)
- **Clips and jobs:** run `tools/py tools/status_v3.py` for each clip's render, output, LINE copy and notes, the unfinished factory jobs, and uncommitted changes. Add `--share` only when the office share is reachable.
- **Each unfinished job:** run `tools/py tools/joblog.py show <id>` to get its request, plan, the last 5 decisions, and what it is waiting for.
- **Recent work:** run `git log --since="7 days ago" --format="%ad %s" --date=short` for what changed in the last week. Collapse it to a few lines of what changed, not commit titles.
- **Finished jobs:** run `tools/py tools/joblog.py list --all` for jobs finished since the person's last visit, and use the summary of each.

## 2. Report
Use this order and keep it short:
1. **รอคุณตัดสินใจ:** every job waiting at a hard stop, with its question, and every clip that is ready but not sent. Give each one its own line, and say what to type to answer it, for example `/apat-media-factory ทำต่อ` or `/apat-media-factory ส่ง Smart Leader`. If nothing is waiting, say so.
2. **งานที่ค้างอยู่:** running or interrupted jobs, how far each got, and the next step.
3. **สถานะคลิป:** one line per clip.
   - ok: current and delivered.
   - Sources changed: a new render is needed. Name the change, for example "นนท์กับเมย์ไม่ใส่แว่นแล้ว".
   - New render not yet delivered.
4. **เปลี่ยนอะไรไปบ้าง:** 3 to 5 lines from the last week.
5. **ต่อไปทำอะไรดี:** one suggestion and the exact line to type.

Never claim a clip is delivered or checked without the status output saying so.
