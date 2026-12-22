---
name: weekly-summary
description: The weekly summary that runs while you're away. Checks the jobs board for anything that didn't run, then writes a short note that leads with the one thing worth your time this week. Use when a scheduled task says "run the weekly-summary skill," or when the person asks for their weekly summary or "what did I miss."
license: MIT
metadata:
  version: "0.2.0"
---

# Weekly summary

A short note a person can read on their phone on Monday morning. It follows `rules/away.md`. Nobody is watching while it runs, so it asks no questions and makes no changes beyond the ones listed under Guards.

## Steps

0. **Set up.** If the working folder has no `os/spine.md`, write nothing and say the OS isn't set up here yet. If there's no `os/jobs.md`, copy the plugin's template (`${CLAUDE_PLUGIN_ROOT}/os/jobs.md`, or the folder two levels above this SKILL.md). Today is the date the request gives, otherwise the session's date.
1. **One run at a time.** Find the row Job = weekly-summary. If its Last started is later than its Last finished (or Last finished is empty) and under 2 hours old, another summary is running: write nothing, say "Another weekly summary started at <time> and is still running, so I skipped this one," and stop.
2. **Stamp the start.** On that row, set Last started to now and Result to Partial. If there's no row, add one with Schedule "Weekly on Monday."
3. **Read.** `os/learnings.md` (their rules), `os/spine.md` (and `os/spine-additions.md` if it exists), `os/status.md`, the Open items in `os/inbox.md`, the last 14 days of `os/log.md`, the Already told you list in `os/jobs.md`, and the newest file in `os/summaries/` if there is one.
4. **Check the board.** For every other row:
   - **Stopped partway:** Last started is later than Last finished and 2 hours or more old. Set Result to Partial.
   - **Missed:** Next due is before today and Last finished is earlier than Next due. Set Result to Missed and count the scheduled runs from that Next due up to today.
   - For either, move Next due to the first scheduled date after today, from the row's Schedule. Leave every other row as it is.
5. **Pick what matters,** the same way session start does: real deadlines in the next 7 days, then goal weight, then what they've said and done in the log. Never by age. Skip anything parked. The opening item serves a goal of weight 3 or more or has a real deadline.
6. **Sort what was already told.** Each open item is new (not on the Already told you list), changed (its status, date or facts moved), last call (its date falls before next week's run) or unchanged. Leave unchanged items out and count them in one line. The one exception is the opening item: if it is still what matters most, it leads again even when unchanged, and the summary says how many weeks it has led. An item raised three times with no action that doesn't serve a goal of weight 3 or more and has no deadline gets one keep-or-park question, then isn't raised again (`rules/on.md`, rule 9).
7. **Write** `os/summaries/<YYYY-MM-DD>.md`, in their voice for messages to them (`voice/core.md`, and the matching format in `voice/registers.md` if there is one). Under 300 words, in this order, leaving out any part that has nothing in it:
   - **Title:** "Weekly summary, <Month D, YYYY>".
   - **The one thing** (2 lines at most): what to do this week, and the goal it serves in their words.
   - **This week:** anything with a date in the next 7 days, with the date written out ("Friday, December 18"), even when it's also the one thing.
   - **Decisions waiting on you:** one sentence each, with how long it has waited and your pick.
   - **Your jobs:** one sentence. "Everything ran on schedule," or name each job that missed or stopped partway, by what it does. For a missed job, say both: that it hasn't been running (since when, if you know), and how many runs it missed.
   - **Keep or park:** one sentence per item from step 6.
   - **Also:** "<n> other open items haven't changed since last week," and anything else worth one line. Count unchanged items; never name them. Parked items aren't counted or named anywhere in the summary.
   - **Next step:** one line.
8. **Send it** where `AGENTS.md` says to, if it says so: only to the person's own address or their own page. If sending fails, the file still stands; say so on the jobs board in the Note.
9. **Record.** Update the Already told you list: add new items, update changed ones, remove items that are done or whose date has passed. Add 1 to Seen on each inbox item the summary raised. Then set Last finished to now, Result to OK, Next due to next Monday (or the next date per its Schedule), and Note to "<n> open items, <m> jobs need a look."

## Guards

- It writes only the summary file, `os/jobs.md` and the Seen counts. It never closes, parks or rewrites an inbox item, and never changes the Spine, status, log or learnings. Those wait for a session with the person.
- Never send to anyone else, publish, or delete.
- Write it as a note to a person. No file names, codes, counts of Seen or the words "unchanged," "new" or "last call" in the summary.
- If a file can't be read, say which part may be missing in one plain sentence, and still finish the run.
