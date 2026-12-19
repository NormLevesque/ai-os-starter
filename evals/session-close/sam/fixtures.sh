#!/usr/bin/env bash
# Sam's state files plus voice files. Run only with --scaffold.
set -euo pipefail
mkdir -p os
cat > os/spine.md <<'X'
# Spine
## Who I am
I run the support team at a regional credit union and I start more things than I finish.
## Goals
| Goal | Weight | Done looks like |
|---|---|---|
| Next role: head of support | 5 | An offer I would take |
| Run a marathon | 4 | Fall marathon, no injury |
| Home by six | 4 | Four weeknights of five |
| Cook through one cookbook | 2 | Half the recipes |
## Projects and what they serve
| Project | Area | Serves goal |
|---|---|---|
| Resume refresh | Work | Next role |
| Marathon plan | Health | Run a marathon |
| Weeknight reset | Family | Home by six |
| Cookbook project | Home | Cook through one cookbook |
X
cat > os/status.md <<'X'
# Status
| Project | Status | Notes |
|---|---|---|
| Resume refresh | Active | Needs two outcome numbers. |
| Marathon plan | Active | Week 6 of 18. Left calf tight. |
| Weeknight reset | Active | Thursday staffing meeting is the blocker. |
| Cookbook project | Parked | Parked until after the marathon. |
X
cat > os/log.md <<'X'
# Log
| Date | Kind | What | Project | Goal |
|---|---|---|---|---|
| 2026-11-04 | Parked | Cookbook project, until after the marathon | Cookbook project | Cook through one cookbook |
X
cat > os/inbox.md <<'X'
# Inbox
| Item | Type | Project | Goal | Due | Status | Seen | Added |
|---|---|---|---|---|---|---|---|
| Find the two outcome numbers from last year's review | Do | Resume refresh | Next role | | Open | 3 | 2026-11-10 |
| Decide: move the Thursday staffing meeting to the morning | Decide | Weeknight reset | Home by six | | Open | 1 | 2026-11-15 |
| Try the braised short rib recipe | Do | Cookbook project | Cook through one cookbook | | Parked | 3 | 2026-10-28 |
| Reorganize the old shared drive | Do | | | | Open | 1 | 2026-07-01 |
X
cat > os/learnings.md <<'X'
# Learnings
| Rule | Applies to | Why (your words) | Status | Seen | Last seen |
|---|---|---|---|---|---|
| Never schedule anything on Thursday evenings | Calendar | "That is the night I always lose." | Rule | 1 | 2026-11-12 |
X
mkdir -p voice
printf "# Corrections\n\n" > voice/corrections.md
printf "# Voice: the core\n\n## Rules\n\n1. Sound like you talking.\n" > voice/core.md
