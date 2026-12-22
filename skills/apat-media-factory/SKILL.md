---
name: apat-media-factory
description: The entry point for APAT media work - shows what clips exist, then routes to the right skill (new clip, fix a clip, new pose, deliver). Use for /apat-media-factory, "ทำงานสื่อ APAT", "เริ่มงานคลิป", "มีคลิปอะไรบ้าง", or any APAT clip request that does not name a skill.
---

# APAT media factory

Reply in Thai, ordinary digits only.

## 0. Setup gate
Read `~/.claude/rules/apat-media.md`. If it is missing, stop and say: "เครื่องนี้ยังไม่ได้ตั้งค่า พิมพ์ /setup-apat-media ก่อนครับ". If its `# version:` is lower than the version in `../setup-apat-media/RULES.md` (beside this skill's folder), ask the person to run `/setup-apat-media` again before continuing. Work from the folder on its `home` line, and follow its rules for the whole session.

## 1. Where things stand
In a few lines: the clips in `assets/clips_v3.json`, for each whether `output/V3/APAT-<Name>-Story-v3.mp4` exists and its date, and whether `video/out/v3-<id>.stamp` is current (`tools/render_v3.sh` reports "up to date" without rendering when nothing changed; do not run a render just to find out, compare the stamp only if cheap). Mention uncommitted changes from `git status --short` if any.

## 2. Pick the job
If the person already said what they want, route straight away. Otherwise ask (AskUserQuestion):

| Job | Skill |
|---|---|
| New clip from new content | `apat-new-clip` |
| Fix something in a clip (by minute) | `apat-edit-clip` |
| A gesture the characters do not have, or a pose that looks wrong | `apat-new-pose` |
| Send approved clips to the team | `apat-deliver` |

If the person is unsure or asks how something works, use `apat-media-help`. Load the chosen skill with the Skill tool and follow it. Pass on what the person already told you so they do not repeat it.

## 3. Something else
Media work that no skill covers (a new background, a prop, the team manual, the guide pages): do it under the same rules: show new pictures before using them, ask before anything goes out, commit when done. If a kind of job keeps coming back, suggest adding a skill for it to the apat-media pack.
