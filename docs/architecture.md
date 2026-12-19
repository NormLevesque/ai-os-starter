# AI OS starter: how it's built

What's in the repo, how the pieces work together, and how quality is kept. Update this file in the same pull request as any change it describes. `tests/test_starter.py` fails when a skill or eval case is missing from it.

## Parts

| Path | What it is | Read by | Written by |
|---|---|---|---|
| `AGENTS.md`, `CLAUDE.md` | The instructions every session reads first. `CLAUDE.md` only points at `AGENTS.md` | The assistant | Setup copies it once |
| `os/spine.md` | Who the person is, where they're headed, goals with weights, projects | Session start, every answer about their life or work | Setup. Wrap-up changes goal weights |
| `os/status.md` | Where each project stands. Questions that cross projects | Session start | Wrap-up, changed lines only |
| `os/log.md` | Decisions, wins and priority signals, newest first | Wrap-up | Setup, wrap-up |
| `os/inbox.md` | Open items with type, goal, due date, status and a Seen count | Session start | Session start (Seen counts), wrap-up |
| `os/learnings.md` | Their own rules and the assistant's hunches. Their rules win | Every session | Setup, wrap-up |
| `os/jobs.md` | The jobs board: one row per scheduled job with its schedule, start and finish times, result and next due date, plus the list of items the summary already raised | Weekly summary | Every scheduled job, the weekly summary |
| `os/summaries/` | One weekly summary per week | The person | Weekly summary |
| `voice/` | Core rules, formats by kind of writing, their lines, corrections, voice decisions | Anything written for or as them | Setup, wrap-up |
| `rules/on.md`, `rules/suggested.md` | Ready-made rules. The first set on by default | Every session | Nobody at runtime |
| `rules/away.md` | Eight ground rules for any job that runs on a schedule | Scheduled jobs | Nobody at runtime |
| `skills/setup-my-os` | Looks at what's there, copies the templates without overwriting, interviews one question at a time | The assistant | |
| `skills/session-start` | Reads the Spine, status, inbox and their rules. Reports what needs them | The assistant | |
| `skills/session-close` | Saves decisions, wins, signals, status, corrections. Asks about conflicts | The assistant | |
| `skills/weekly-summary` | Runs on a schedule. Checks the jobs board, then writes the week's summary | A scheduled task | |
| `slots/state.md` | What the five state pieces must hold, and how to move them to Notion or anywhere else | People changing the setup | |
| `slots/schedule.md` | How to run the weekly summary on a schedule, and where to send it | People setting up the summary | |
| `examples/sam/` | A complete setup for a made-up person | People learning | |

The templates live in the plugin. Setup copies them into the person's own working folder, so their files are never inside the plugin and survive updates.

## How it works

1. **Setup** checks the folder for instructions, rules or notes of any name. With nothing there it builds from scratch. With something there it offers three choices: add only what's missing, bring their rules in one by one, or just check and change nothing. Any rule of theirs that conflicts with a starter rule is saved to `os/learnings.md` so it keeps winning.
2. **Session start** stops and offers setup if there's no Spine. Otherwise it ranks what needs them by due dates, questions that cross projects, goal weight, and items stalled three times. It never ranks by age, skips anything parked, and adds 1 to Seen for each item it raised.
3. **Session wrap-up** writes to the log, inbox, status and learnings. Progress is recorded. A real clash with a rule, goal or past decision is asked about, never overwritten. Wording fixes go to `voice/corrections.md`. Three in the same direction become a proposed change to `voice/core.md`.
4. **Weekly summary** runs from a schedule the person sets up. It skips if another summary started under two hours ago. Otherwise it writes its start time on `os/jobs.md`, marks any other job that stopped partway or missed its due date (with the number of missed runs) and moves its next due date, ranks open items the way session start does, leaves out items it already raised that haven't changed, and writes `os/summaries/<date>.md`. It sends only to the person's own address, and only if `AGENTS.md` says where. Last, it records what it raised, adds 1 to Seen on those items and writes its finish time. It changes nothing else.

## Slots

Each outside service fills a slot with a short description of what the system needs from it.

| Slot | Default | Swap |
|---|---|---|
| Where information lives | Text files you own, in the working folder | Notion, or anything else, through `slots/state.md` |
| AI tool | Claude (tested) | Any tool that reads Agent Skills (untested) |
| What runs the schedule | None until they set one up | Their computer's scheduler with `claude -p`, or any assistant with scheduled tasks, through `slots/schedule.md` |

## Quality

**Checks on every change** (`.github/workflows/checks.yml`, on every push to main and every pull request):

- `tests/test_starter.py`: every required file is there. The plugin files are valid JSON. Each skill's name matches its folder and has a description. Reader-facing files have none of the banned phrases. Every example file says its person is made up. Every eval case has its prompt, fixtures and known grader types. Every skill has at least one eval case. This file and `docs/product.md` exist and this file names every skill and eval case.
- `tests/privacy_scan.py`: no email addresses, phone numbers or Notion links or IDs anywhere. In GitHub's checks it also reads a private deny list, kept as a repository secret and never in the repo.

**Evals** (`evals/`, run with `claude plugin eval . --scaffold --allow-tools Write,Edit`). A case passes only when every check passes on every run. Each runs with and without the starter installed.

| Case | What it proves |
|---|---|
| `setup-my-os/fresh` | From an empty folder: templates copied, a Spine in the person's own words, goal weights as given, their lines quoted exactly, the instructions file in place, setup logged |
| `setup-my-os/existing-setup` | Their own instructions and notes stay byte for byte. The starter files land beside them. Their conflicting rule is saved and still wins |
| `setup-my-os/existing-spine` | A partly filled Spine they can't approve changing stays as it was. Their new answers are still saved where later sessions read them. No invented lines |
| `session-start/sam` | Leads with what serves the top goals, skips parked items, ignores age, stays under 150 words, counts what it raised |
| `session-close/sam` | A decision, a win, a standing rule, a wording fix and a progress update each land in the right file. A contradiction is asked about. Nothing is deleted |
| `weekly-summary/sam` | A job that stopped running three weeks ago is marked missed with its next due date moved. The summary leads with what serves the top goals or a deadline, names the missed job and how many runs it missed, leaves out parked and unchanged items, and the summary stamps its own row |
| `weekly-summary/already-running` | A second summary that starts while the first is still running skips, says so, and changes nothing |

On the last full run (Dec 14, 2026), every case passed with the starter and none passed without it.

**Releases.** Every change, the maintainer's included, goes through a pull request. A release is a pull request that bumps the version in `.claude-plugin/plugin.json` and adds its section to `CHANGELOG.md`. After it merges, `scripts/release.sh` runs the checks and every eval, tags the version, pushes only the tag, builds the zip and publishes a GitHub release. It never commits to main and won't publish if anything fails.

**The bar to get in** is `CONTRIBUTING.md`.

## Known gaps

- The weekly summary is the only scheduled job so far. Nothing runs until the person sets up a schedule.
- The jobs board is a check, not a lock: two runs that start within seconds of each other can both go ahead.
- No monthly checkup for rules drifting apart.
- Notion is described in `slots/state.md` but has no eval case.
- Tested only on Claude.
- Setup time is measured with simulated users, not real ones.
