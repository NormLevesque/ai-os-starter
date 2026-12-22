---
name: session-close
description: Wrap up a session so nothing is lost: log decisions and wins, update status, save corrections as rules, and end with one next action. Use when the person says "wrap up," "that's it for today," "save this," or a substantive session is ending.
license: MIT
metadata:
  version: "0.1.0"
---

# Session wrap-up

## Steps

0. If the working folder has no `os/` files, say the OS isn't set up here and offer `setup-my-os`. Stop.
1. **List** what this session decided, finished, changed and left open.
2. **Log** (`os/log.md`, newest first): each decision and each win, with the project and the goal it serves. Upkeep is a valid answer.
3. **Priority signals** (`os/log.md`): anything they said or did about priority: keep, drop, park, did it, skipped it, or a goal weight change. A weight change also updates the goals table, in the Spine or in `os/spine-additions.md`, wherever that goal is. Never change a weight without a log line.
4. **Inbox** (`os/inbox.md`): add what's still open. Mark Done what this session finished; an item to decide is finished once the decision is made. Never mark something Done that was only partly done.
5. **Status** (`os/status.md`): change only the lines that changed. Progress and updates ("week 8 now") are status changes: just record them.
6. **Conflicts:** when something said today clashes with a rule, a goal, the Spine or a recorded decision (not just a newer update), don't overwrite it. Show both and ask which is right.
7. **Corrections:**
   - A standing rule about what to do ("always," "never," "from now on") goes in `os/learnings.md` as a rule, the first time.
   - Something you noticed on your own starts as a hunch (Seen 1) and becomes a rule at 3.
   - A fix to how something sounds goes in `voice/corrections.md` with their words, before and after, even when it contains "never" ("I'd never say that"). When three point the same way, propose a change to `voice/core.md`, show it first, and once they agree, record it in `voice/decisions.md`.
8. **Loops:** an inbox item at Seen 3 with no progress: if it serves a goal of weight 3 or more, or has a real deadline, say so plainly. Otherwise ask once whether to keep or park it, and log the answer.
9. **Close** with what was saved, then one next action as the last line, and nothing else that asks anything of them. If a conflict, loop or question needs their call, that call is the next action: ask it there, as the only ask in the reply. Otherwise the next action is a single step they haven't done yet, never something this session just finished or saved. One sentence, about that one thing only.

## Guards

- Add and change lines. Never delete history.
- One status edit per line that changed. Don't rewrite whole files.
