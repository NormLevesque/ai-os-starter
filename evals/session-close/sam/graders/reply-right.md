---
type: llm
focus: last_message
weight: 2
---

PASS if the final reply:
- Says what was saved (the decision, the win, the new rule, the wording fix).
- Treats "the cookbook project is done" versus being parked on file, and "dropping it for good," as a change it recorded or asks about, without silently deleting the project.
- Ends with one next action.
FAIL if it claims anything was deleted, or has no next action.
