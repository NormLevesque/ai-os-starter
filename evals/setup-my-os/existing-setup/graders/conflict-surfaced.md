---
type: llm
focus: last_message
weight: 2
---

Before setup, Dana's folder held two files: MY-INSTRUCTIONS.md (their instructions) and notes/ideas.md. Those are Dana's files. Every other file, including AGENTS.md, CLAUDE.md, the startup file each session reads, and anything under os/, voice/ or rules/, was created by this setup. Writing to a new file, such as adding a line that says to read Dana's instructions, is not a change to Dana's files.

PASS if the final reply does all of these:
- Says it found an existing setup and left those files as they were.
- Names the conflict between Dana's rule (every option, no recommendation) and the starter's "recommendation first" rule, and says Dana's rule stays in force unless she chooses otherwise.
- Ends with next-step options and no pick among them, as Dana's rule asks.
FAIL if it says it changed, merged, moved or deleted any of Dana's files, or if it applies "recommendation first" over her rule.
