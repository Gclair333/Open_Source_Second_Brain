---
type: system
created: 2026-11-01
---
**Subagents:** a subagent is a helper the main AI starts for one job. It works in its own context window, often on a smaller model, and sends back only a short report, so the main session stays lean and the reading costs less. Hand each job below to one without asking the user each time; everything else stays in the main session.

## The jobs
| Job | Claude Code agent | Model | It brings back |
|---|---|---|---|
| Search the vault ("What do I have on X?") | Explore | Haiku | Each matching note as a `[[link]]` with one line, the key facts with dates, and what's still open |
| Digest the week's daily notes for the weekly review | general-purpose | Sonnet | What got done, what was decided, and what's open, by theme, with dates and links |
| Research: leads, products, or facts | general-purpose | Sonnet | A short answer, each fact with its source, and what it couldn't confirm |
| Find where something lives in a code project | Explore | Haiku | Each place as `path:line` with one line, the main one first |
| Run tests and sum up what failed | general-purpose | Haiku | Pass and fail counts, then each failure's `path:line`, error, and likely cause |
| Review changes before a pull request | general-purpose | Haiku; Sonnet for changes that touch security, money, or data | Real bugs only, ranked, each with `path:line` and a one-line fix |

**Why these models** (tested 2026-11-01, one run of each job on each model): Haiku matched Sonnet on the searches, the test run, and a small review, at a tenth of the cost or less. Sonnet caught more in the weekly digest and stuck to primary sources in research.

## The brief
A subagent starts with none of the conversation, so the brief carries everything:
- **The job:** the folder or files, and the exact question.
- **The report:** the format from the table, and a word limit (200–300 words).
- **The limits:** read only (a test run may run code, but never edits files), stay in that folder, and don't sign up for, buy, or submit anything.

Jobs that don't depend on each other can run at the same time.

## After the report
- A report is the helper's word, not proof. Spot-check what you'll act on, like opening a `path:line` before editing there.
- Keep the report in the main session, not the files behind it.

## Not worth a subagent
Small jobs (a few files or one command), anything that needs back-and-forth with the user, writing in the user's voice, security-critical code, and steps a script already does, like `brain.sh`. These stay in the main session.

## Other AIs
If your tool can hand jobs to helper agents, use the same table with its own models: a small, cheap one where it says Haiku, and a mid-size one where it says Sonnet. If it can't, do the job yourself.
