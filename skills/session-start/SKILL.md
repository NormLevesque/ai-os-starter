---
name: session-start
description: Start a working session: load the Spine and status, surface what needs the person, then get to their topic. Use when they say "start," "what's up," "where are we," or open a session about their work, life or plans.
license: MIT
metadata:
  version: "0.1.0"
---

# Session start

Short. The person came here to do something; get them there fast.

## Steps

0. If the working folder has no `os/spine.md`, say the OS isn't set up here yet and offer to run `setup-my-os`. Stop.
1. **Read** `os/learnings.md` (their rules), `os/spine.md` (and `os/spine-additions.md` if it exists), then `os/status.md`. Read only the parts of `os/inbox.md` with Status Open.
2. **Find what needs them,** in this order:
   - Anything with a Due date in the next 7 days.
   - Open questions that cross projects, from `os/status.md`.
   - Inbox items tied to their highest-weight goals.
   - Items at Seen 3 or more that serve a goal of weight 3 or more. Say they have stalled, before their topic.
3. **Report in 150 words or fewer:** the one thing that matters most and why, then anything else worth knowing. If nothing needs them, say so and say what you checked.
4. **Get to their topic.**
5. Add 1 to Seen on each inbox item you raised.

## Guards

- Rank by goal weight, deadlines and what they've said and done. Never by age.
- Skip anything they parked. Don't mention it, not even to say you skipped it.
- Read only. Session wrap-up does the writing, except the Seen counts.
