# Slot: what runs the schedule

## What the system needs

Something that opens a session in your folder on a timetable and says one line: "Run the weekly-summary skill." The steps live in the skill, so the scheduled prompt never needs to change (`rules/away.md`, rule 8).

If a run is missed because your computer was asleep or the tool was down, nothing is lost. The next run sees the gap on `os/jobs.md`, picks up from the last run that finished, and tells you what was missed.

## Claude Code on your computer

Run it from your computer's scheduler. On a Mac or Linux, `crontab -e` and add one line (Mondays at 7:00):

```
0 7 * * 1 cd /path/to/your/folder && claude -p "Run the weekly-summary skill." --allowedTools "Read,Write,Edit,Glob,Grep,Skill"
```

Your computer has to be on at that time. If it often isn't, use a tool that runs in the cloud and keep your information somewhere it can reach (below).

## Tools with scheduled tasks

Many assistants can run a prompt on a schedule, including the Claude app and ChatGPT. Create a weekly task with the prompt "Run the weekly-summary skill." It needs to reach your information: either the folder (when the tool runs on your computer) or wherever you moved your information through `slots/state.md`, such as Notion.

## Getting the summary somewhere you'll see it

By default the summary is saved in `os/summaries/`, one file a week. To get it by email or in Notion too, add one line to `AGENTS.md`, for example "Send the weekly summary to my own email address," and connect that service to your assistant. The summary only ever sends to you.
