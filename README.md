# AI OS starter

Set up your own AI operating system in one sitting. You get an assistant that knows you and what you're working toward, remembers where you left off, writes like you, and gets better every time you correct it.

## Why

Most AI setups fall apart the same way. Rules end up scattered across chats. Every session starts from zero. You correct the same mistake three times because nothing remembers it. A better prompt library doesn't fix that. The problem is the system around the prompts.

## What you get

- **Your Spine.** Who you are, what you're working toward, your goals and how much each one matters. Every session reads it first, so suggestions follow your priorities instead of whatever is oldest.
- **A status page, a log and an inbox,** so work picks up where it left off.
- **Session start and wrap-up.** Start a session and it tells you what needs you. End one and nothing gets lost.
- **Corrections that stick.** Tell it once and it becomes a rule.
- **Your voice.** Rules for how you sound, a bank of your own lines, and a log where every correction you make becomes part of how it writes for you.
- **Ready-made rules.** The ones on from the start each come with the mistake behind them. Turn on the others if they fit how you work.
- **A weekly summary while you're away.** Every Monday it tells you the one thing worth your time and any work that didn't run. You schedule it in the tool you already use, and `slots/schedule.md` shows how.

## Start

1. **Install it.**
   - Claude Code: `/plugin marketplace add NormLevesque/ai-os-starter`, then `/plugin install ai-os-starter@ai-os-starter`.
   - Claude app: download `ai-os-starter.zip` from the latest release on GitHub and upload it under Customize, then Browse plugins.
   - Anything else (ChatGPT, Codex, Cursor): copy `skills/` into your tool's skills folder, copy `os/`, `voice/`, `rules/` and `AGENTS.md` into the folder you work in, and point your tool at `AGENTS.md`.
2. **Open the folder you want to work in and say "set up my OS."** It copies the starter files into that folder, then asks one question at a time: who you are, what you're working toward, a few things you've written, and which rules you want.

   **How long it takes:** in our latest test runs, setup finished in 8 to 17 replies, with about 1.5 to 3 minutes of waiting on the assistant in total. The three test users were a newcomer starting from nothing (10 replies), someone with a half-built setup and rules of their own (17) and someone who answers in a few words (8). Another AI model played each of them, so your own reading and typing time comes on top. File edits were allowed automatically; your tool may ask you to approve them.
3. **Use it.** Start each session with "start." End with "wrap up." To get the weekly summary, schedule "Run the weekly-summary skill" for Monday mornings.

Already have a setup? Setup looks at what you have first, shows you what it would add and where the two disagree, and never overwrites your files.

## What's where

| Folder | What it holds |
|---|---|
| `os/` | Your Spine, status, log, inbox, learnings, and the board your scheduled work reports to. Text files you own. |
| `voice/` | How you sound. |
| `rules/` | Ready-made rules and the mistakes behind them, and the ground rules for work that runs while you're away. |
| `skills/` | Setup, session start, session wrap-up and the weekly summary. |
| `examples/sam/` | A complete setup for a made-up person, so you can see every file filled in. |
| `slots/` | How to swap where your information lives, and how to run the weekly summary on a schedule. |

## Works with

Skills use the open [Agent Skills](https://agentskills.io) format, so they run in Claude, ChatGPT, Codex, Cursor and other tools. Everything here is tested on Claude.

## Credit and license

Code is MIT. Writing is CC BY 4.0. Skills from other builders keep their own licenses; see `NOTICE.md`.

Want to add something? See `CONTRIBUTING.md`.

If something here helps you, or you find a better way, open an issue.
