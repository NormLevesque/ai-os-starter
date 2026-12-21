---
name: setup-my-os
description: Set up the AI OS, or add it to a setup that already exists. Use when the person says "set up my OS," "get started," "install," or "add this to my setup," or when os/spine.md is still the blank template.
license: MIT
metadata:
  version: "0.1.0"
---

# Set up my OS

A guided setup, one question at a time. About 15 minutes. Offer choices to click wherever you can; always leave room for their own answer.

## First: look before installing anything

1. Check for an existing setup: any instructions, rules or notes files in the folder (whatever their names), `CLAUDE.md`, `AGENTS.md`, custom instructions they paste, other skills folders, and whether `os/` already has content.
2. **Nothing there:** say in one line that you'll build it from scratch, copy the files (next section), then start the steps.
3. **Something there:** show a short table: what they have, what the starter would add, and where the two disagree. Then ask which they'd like:
   - **(a) Add only what's missing.** Their files stay untouched; new files sit beside them. Recommended.
   - **(b) Bring their rules and notes into the starter's files,** one item at a time, each approved before it moves.
   - **(c) Just check what they have** and name the one change that would help most. Change nothing.
   Their rule wins any conflict until they choose otherwise. Choosing (a) or (b) is the yes for every new starter file: create and fill them as you go, as in a fresh setup, and ask only before changing a file that was theirs before setup. For (a) and (b), once the files are copied (next section), record without asking each of their rules that conflicts with a starter rule as a rule of theirs in `os/learnings.md`, in their words, so it keeps winning in every session. Then say it in the reply, in a sentence of its own for each conflict: which starter rule theirs disagrees with, and that theirs stays in force unless they choose otherwise. For (c), copy nothing and write nothing: report and stop. Never overwrite or delete a file of theirs.

## Then: copy the starter files (fresh start, or after (a) or (b))

Their files live in the folder they're working in, not inside this plugin. The starter's templates are in the plugin's own folder: `${CLAUDE_PLUGIN_ROOT}` when it's set, otherwise the folder two levels above this SKILL.md.

1. Copy these files from the templates into the working folder. Read each one by name with your file tools and write it with them. Don't run shell commands to look around or copy: they stop the person with a permission question they may not understand, and listing the plugin's folder may not be allowed.
   - `os/spine.md`, `os/status.md`, `os/log.md`, `os/inbox.md`, `os/learnings.md`, `os/jobs.md`
   - `voice/core.md`, `voice/lines.md`, `voice/registers.md`, `voice/corrections.md`, `voice/decisions.md`
   - `rules/on.md`, `rules/suggested.md`, `rules/away.md`

   **Skip every file that already exists there.** Never replace or merge into one of their files.
2. If the working folder has no `AGENTS.md`, copy the template's. If it has one, or has a `CLAUDE.md`, don't touch it yet: in step 9 below, show the six lines from the template's `AGENTS.md` and ask before adding them to the end.
3. If they use Claude and have no `CLAUDE.md`, create one containing only `@AGENTS.md`.

## Steps

**If their `os/spine.md` already holds their own writing:** don't ask what it already answers. Collect the rest with steps 1 to 4, but don't write into their file yet. After step 4, show only the lines you'd add and ask one question for all of them: add them to the end of their file, leaving their lines as they are? If they say no, or can't answer, save those lines in `os/spine-additions.md` and add a row to `os/learnings.md`: "Read os/spine-additions.md with the Spine." Their answers must never end up only in the chat.

1. **Who you are.** "How would you describe yourself to someone close to you? All of you, not just work." Write their answer into `os/spine.md`, Who I am, in their words.
2. **Where you're headed.** "What does life look like in a few years if this goes well?" Write it under Where I'm headed.
3. **Goals.** Turn what they said into 3 to 6 goals. Show them with a proposed weight (1 to 5) and a "done looks like" line each. Ask them to fix the weights. Write the table.
4. **Projects.** "What are you working on right now?" Link each project to the goal it serves, or to an area as upkeep. Fill the projects table and `os/status.md`.
5. **Voice.** "Paste two or three things you wrote yourself. A text you sent today counts." Fill `voice/core.md` (In one breath, How you sound, It never sounds like) from their writing, and put three to five of their own sentences in `voice/lines.md`, quoted exactly. In "In one breath" and "How you sound", put quote marks only around words they wrote, never around wording they would avoid. Show the result and ask what's off. If they have nothing to paste, leave the voice files as they are and move on: their answers to these questions aren't writing samples.
6. **Rules.** Show `rules/on.md` as a short list of titles and ask if any should be off. Where one of their own rules already overrides a ready-made one (from either list), show it as already replaced by theirs, reworded to match, and don't ask about it. Show `rules/suggested.md` and ask which to turn on. Record in `os/learnings.md` only what they turned off or on.
7. **Where your information lives.** Text files they own, in this folder, are the default. If they want Notion instead, follow `slots/state.md` in the plugin's folder.
8. **Log it** in `os/log.md`: Kind Decision, "Set up the OS".
9. **Hook it up:** if the copy section left an existing `AGENTS.md` or `CLAUDE.md` alone, ask now whether to add the six lines. If they'd rather not, tell them that saying "start" at the beginning of a session reads their Spine, status and own rules.
10. **First run.** Run `session-start` so they see it work, unless they said not to. End with one next action. If they want a summary each week while they're away, that next action is scheduling it: one line, and point to `slots/schedule.md` in the plugin's folder. If their own rules ask for options without a recommendation, end with the next steps as a plain list of options instead: no "suggested," no "I'd start with," nothing ranked, bolded or put first as the pick.

## Rules for this skill

- One question per message. Recommendation first, unless their own rules say otherwise.
- Use everyday words. Don't list file or folder names unless they ask, or it's a file of theirs. The first time you say "Spine," say what it is: a one-page profile of them and their goals.
- A choice they've made is the yes. Write it; don't ask them to confirm it again.
- Their files stay in the folder they're working in. Don't offer to move or copy the folder. If it looks temporary, say so once, say they can move it themselves, and carry on.
- Use their words. Don't polish what they said into copy.
- Never write anything about another person they mention beyond what they ask for.
