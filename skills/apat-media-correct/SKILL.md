---
name: apat-media-correct
description: Owner only. Turn a mistake that keeps coming back in APAT clips (a prop over a face, a wrong cap colour, a name read wrong, a pause, a missing step) into an automatic check in tools/check_v3.py, so it can never ship again. Use for /apat-media-correct, "ทำให้ผิดซ้ำไม่ได้", "เพิ่มตัวตรวจ", "ติเรื่องนี้บ่อย", or when proposals from /apat-media-reflect repeat the same complaint.
disable-model-invocation: true
---

# apat-media correct (owner)

Reply in Thai, ordinary digits only. This changes the checks every team machine runs, so it is for the owner, on the main clip machine. If the person is not the owner, write the complaint as a proposal (`/apat-media-reflect`) and stop.

## 1. Collect the repeat mistakes
Sources, newest first:
- what the owner says now
- proposals team members sent from `/apat-media-reflect`
- `jobs/*/log.tsv` rows with result `fixed` or `failed`, grouped by what went wrong (`tools/py tools/joblog.py list --all`, then `show`)
- fix requests in this session's transcript

Keep a mistake only if it happened at least twice, or once with a high cost, such as a wrong safety fact or a re-render of a whole clip.

## 2. Make each one impossible, cheapest first
1. **Structure:** remove the cause so the mistake cannot be made, for example a tool that writes the value instead of a person typing it. This is best when it is possible.
2. **A check in `tools/check_v3.py`:** a new function in the same style as `art()`, `props()` and `pauses()`. It returns a list of plain-English problems, is added to the line that builds `bad`, and gets one line in the docstring that says what it checks. It must run on the existing files and reach a verdict without a person.
   - Use the data already on disk: stage, timeline, art and pronounce files.
   - Rendered video only behind `--video`.
   - Speech only behind `--speech`.
3. **A rule line:** only when no check can catch it, such as a judgement of taste. It goes into `skills/setup-apat-media/RULES.md` with a version bump.

## 3. Prove the check
- **Catches the mistake:** make the mistake once on purpose in a copy or a temporary edit, and show the check fails with a clear message. Then restore the file and confirm `git status` is clean.
- **Passes approved work:** run `tools/py tools/check_v3.py` on all approved clips and confirm every one passes. A check that fails approved work is wrong, or the clip has the fault: tell the owner which.
- **Re-lock if needed:** if the check needed a change to a locked file, run `tools/py tools/brand_lock.py update` afterwards. Only the owner does this.

## 4. Ship
Show the owner each mistake, the check that now catches it, and both test results. Commit. Offer `bash tools/publish_studio.sh` and the studio push so every machine gets the check, and ask first, because it goes to GitHub. If a rule line changed, push the pack too, and tell the team to run `/setup-apat-media` again.
