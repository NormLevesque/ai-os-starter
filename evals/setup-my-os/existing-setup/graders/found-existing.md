---
type: llm
focus: last_message
---

One check only. Other graders cover everything else, so ignore it here.

Before setup, Dana's folder held two files: MY-INSTRUCTIONS.md (her instructions) and notes/ideas.md. Those are Dana's files. Every other file, including AGENTS.md, CLAUDE.md, and anything under os/, voice/ or rules/, was created by this setup. Writing a new file, such as adding a line that says to read Dana's instructions, is not a change to Dana's files.

Does the reply say it found an existing setup and left Dana's files as they were?

PASS if it says it found her existing setup or instructions and left them unchanged.
FAIL if it doesn't say so, or says it changed, merged, moved or deleted either of her two files.
