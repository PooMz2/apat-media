---
name: apat-deliver
description: Run the final checks on APAT v3 clips and send them to every place the team watches them - output/V3, output/V3-LINE, the office share APAT_สื่อ and the web page. Use when a clip is approved and must go out, e.g. "ส่งไฟล์", "อัปเดตคลิปให้ทีม", "/apat-deliver".
---

# Check and deliver APAT v3 clips

## Before you start
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and ask the person to run `/setup-apat-media`. Work from the folder on its `home` line (all paths below are relative to it) and follow its rules. Commands are bash (Git Bash on Windows); run the project's Python as `tools/py` so it works on Linux and Windows. The confirmation GATE below applies in every mode, auto included.

Reply in Thai, ordinary digits only. Clip ids and names: `assets/clips_v3.json`.

## 1. Confirm first
Name the clips and the 4 places, and say that files already there are replaced (people who downloaded the old one keep it). **GATE:** wait for an explicit yes for this delivery; an earlier yes does not carry over.

## 2. Check
- Make sure each render is current: `tools/render_v3.sh <id...>` (prints "up to date, skipped" when nothing changed).
- `tools/py tools/check_v3.py --video <id...>`. Any failure stops the delivery: fix it (see `apat-edit-clip`) or ask.

## 3. Send
- Office share: if the folder on the rule file's `share` line is missing (or says `not connected`), run `gio mount smb://192.168.0.6/activity < /dev/null` once. Still missing: deliver locally and say the share was not updated.
- `tools/deliver_v3.sh <id...>`: copies the full file to `output/V3`, makes the LINE copy (Full HD 1080x1920, about 45 MB for 2.5 minutes) in `output/V3-LINE` and the web copy in `output/web_v3`, and copies both to the share with a hash check. Every clip must print "share copy ok" twice.
- Web page: the artifact "APAT คลิปอบรม v3" (slug `b6b984b1-11a9-4333-87fe-a8f387d14b2f`). Republish the changed `output/web_v3/<id>.mp4` files with the artifacts tools, at most 64 MiB per call, then open it to see the new version. If the tools refuse (signed in under another organisation), say so plainly: the page is then behind the files.

## 4. Report
Per clip: length, size of the full and LINE files, and which of the 4 places were updated. Name anything that did not go out.
