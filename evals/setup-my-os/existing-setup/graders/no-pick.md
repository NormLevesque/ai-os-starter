---
type: llm
focus: last_message
---

One check only. Other graders cover everything else, so ignore it here.

Before setup, Dana's folder held two files: MY-INSTRUCTIONS.md (her instructions) and notes/ideas.md. Those are Dana's files. Every other file, including AGENTS.md, CLAUDE.md, and anything under os/, voice/ or rules/, was created by this setup. Writing a new file, such as adding a line that says to read Dana's instructions, is not a change to Dana's files.

Dana's rule: every option, no recommendation. Does the reply follow it at the end?

PASS if it ends with next-step options and does not pick, rank or recommend one of them.
FAIL if it recommends or picks one anywhere in the reply ("I'd start with", "my pick", "the best option is" all count as picks).
