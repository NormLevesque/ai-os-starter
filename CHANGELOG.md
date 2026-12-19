# Changelog

## 0.2.0 (2026-12-19)

- Wording: "approval" in place of "yes" in the rules, setup and instructions, and a plainer heading in the product doc.
- Work that runs while you're away: a weekly summary skill, a jobs board that catches work that stopped or never ran, eight ground rules for scheduled work, and a guide to scheduling it in Claude Code, the Claude app and other assistants. Setup copies the new files.
- Two eval cases for the weekly summary: a missed job on Sam's files, and a second run starting while the first is still going.
- Sam's example now shows a jobs board and a weekly summary.
- Product and architecture docs (`docs/product.md`, `docs/architecture.md`), kept in step with the repo by a test.
- Wording: "text files you own" in place of "plain files."

## 0.1.0 (2026-12-14)

- Spine, status, log, inbox and learnings as plain files.
- Voice kit: core, formats, lines, corrections and decisions.
- Twelve rules on from the start, each with the mistake behind it, and five you can turn on.
- Skills: set up my OS (fresh or on top of an existing setup), session start, session wrap-up.
- A made-up example person with every file filled in.
- Checks for shape, voice and privacy, and four eval cases.
- Fixed: setup names every template it copies (it was leaving out the inbox); session start stays quiet about parked items and says when one has stalled; setup quotes only the person's own words when describing their voice; wrap-up closes a decision once it's made.
- Evals: the four case files load; a new check for the copied inbox; the untouched-instructions check is an exact whole-file match and replaces a looser one; the next-step and voice checks no longer contradict the person's rule or count lines to avoid; sample dates are in the past.
- Fixed, from three simulated setups: answers are no longer left only in the chat when a Spine already exists; rules their own rules replace aren't asked about again; a choice isn't re-confirmed; templates are copied with file tools, so no shell permission questions; plainer wording; the writing question says a text counts.
- Evals: a new case for setup on a partly filled Spine.
- Fixed, from a second round: after they choose to add to their setup, new files are written without a second yes; session start and wrap-up read and update `os/spine-additions.md`; setup doesn't offer to move their folder.
- Fixed: when their rule and a starter rule disagree, setup says so in its own sentence and that theirs stays in force.
- Fixed, from a third round: with nothing pasted, setup no longer treats their answers as writing samples. The privacy check skips local eval output, so it no longer blocks a release.
