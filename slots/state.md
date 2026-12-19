# Slot: where your information lives

## What the system needs

Five things, each readable and writable by the assistant:

| Piece | Holds | Default file |
|---|---|---|
| Spine | Who you are, where you're headed, goals with weights, projects | `os/spine.md` |
| Status | Where each project stands; questions that cross projects | `os/status.md` |
| Log | Decisions, wins and priority signals, newest first | `os/log.md` |
| Inbox | Open items with type, goal, due date, status and a Seen count | `os/inbox.md` |
| Learnings | Your rules and the assistant's hunches | `os/learnings.md` |

Any store that can hold these five works. The skills only need to read a piece, add a line, and change a line.

## Text files you own (default)

Nothing to set up. The files live in this folder. If the folder is a git repo, you get the full history of every change for free.

## Notion

1. Connect Notion to your assistant.
2. Create one page for the Spine and one for Status, and three databases: Log, Inbox and Learnings, with the columns shown in the default files.
3. Add the page and database links to the top of `AGENTS.md`, under a line that says "State lives in Notion."
4. The skills then read and write there instead of the files.

## Your own

Write the five pieces wherever you like, and add one line per piece to `AGENTS.md` saying where it lives and how to reach it.
