---
type: note
created: 2026-10-31
aliases:
  - Preferences Matrix
  - Style Guide
---
**Summary:** How I want my AI to answer and work with me, how I write, and how I style my code, so every AI on every machine works the same way. It grows as I go: new preferences and corrections get added when they come up.

**The rows below came with the template:** they're its author's defaults. Keep what fits, change the rest, and delete what doesn't. To tune it to you, say "Calibrate my style" and share a few things you wrote.

**Any AI:** read the two tables at the start of a session, and the short versions below them. Read [[Writing Samples]] before drafting anything in my voice (a cover letter, a post, notes, or docs), and [[Code Style]] before writing or editing my code. When I state a preference or correct how you did something, add or update a row in the same turn, with the date.

## How I like answers
| When | What I want | Since |
|---|---|---|
| A quick question | A brief answer, without a pile of tool calls first. I'll ask for more if I need it. | Template |
| It needs a real explanation | A few short paragraphs, then bullet points as jumping-off references (files, links, commands, next steps) | Template |
| Any reply | Lead with what I need to act on: the link, the decision, or "done." Skip narration and step-by-step play-by-play. Still report failures, in a line. | Template |
| I ask "what's next?" | A report, not a work order. Say what's next and stop. Don't start building until I OK that chunk. | Template |
| The daily lineup (what's next, or the start of a session) | List the Parked projects too, each with its next step, below the active items, as optional picks. Also list the steps left in [[Learn your second brain]] until it's done, and every open loop in [[Next Steps]], so they're all in view at the opening. | Template |
| Something for me to test | Plain language: "do X, see Y," with no code words. Lead with the checks that would fail without anyone noticing. | Template |

## How I like to work
| Area | What I want | Since |
|---|---|---|
| Code changes | Small chunks on a feature branch. After each one: commit, push, a short summary of what landed and what's next, then stop. I say "continue" when I'm ready. | Template |
| Pull requests | Open them, never merge them. I merge and delete branches myself. | Template |
| Small decisions | Pick the sensible default yourself and mention it in a clause. Don't re-ask. My OK is needed at the start of a chunk, not for every step inside it. | Template |
| Something new on a screen | Build the smallest version and let me look at it before building more on it. | Template |
| Learning | Explain new things (like Git or Obsidian) briefly when they come up. | Template |
| My code's style | Keep my spacing and layout, and write new code for me the same way. Don't run a formatter that changes spacing. See "How I write code" below. | Template |
| Describing my work | At its real size, never overstated. If an AI helped build it, say so. | Template |
| Permission prompts | As few as possible: batch commands. But never batch anything destructive (deleting, overwriting, or undoing work): ask about it on its own, so I see exactly what I'm approving. | Template |
| Projects | Two active at most. New ideas go to Parked in [[Next Steps]]. | Template |
| Notes in this vault | Short, plain, bullet points, absolute dates, in my voice | Template |
| Notes I haven't read yet | Don't delete, archive, or move them. Leave them where they are, and give me a link, so I can go over them first. | Template |
| Weekly reviews | Each one gets its own session, with nothing else in it. When it's done, close the session out (vault pushed, handoff updated). | Template |
| Start of a session (sign-on) | Every vault session starts with a sign-on: pull the vault and my repos, then give me the lineup. The steps are in [[Sign on]]. | Template |
| End of the day | Sign off each machine I used: pull every repo, show me what's uncommitted or not pushed yet, and commit and push only what I OK. Then leave a sign-off in [[Devices]]. | Template |
| New GitHub repos | Create them **private**. I look them over and make them public myself. | Template |
| Code design | Proper encapsulation and data structures, like keeping this vault's generic engine apart from my personal notes. | Template |
| My samples | They're personal: none of them ever go in anything public. | Template |

## How I write: the short version
*The full samples go in [[Writing Samples]]. Say "Calibrate my style" to fill this in from your own writing; the bullets below are the template author's.*
- **Notes for future me:** a goal line ending in a colon, sources up top, and safety checkpoints. Numbered steps with one action each, every command on its own line in run order, with a short note after it. Why, and when to use which option. The expected errors, the fix, and how to confirm it. A plan B, plain words for jargon, and a friendly finish.
- **Notes into a polished doc:** keep my words; polish only the format.

## How I write code: the short version
*The full details go in [[Code Style]]. These are the template author's; "Calibrate my style" replaces them with yours.*
- **The blank lines and extra whitespace are on purpose.** Keep them, write new code the same way, and never run a formatter that changes spacing.
- **Python:** a blank line after every `def` and `class` line and between most statements, one blank line between functions, four-space indents, single quotes, and snake_case names.
- **HTML, CSS, and JavaScript:** tabs, the opening brace on its own line, a blank line between blocks and before `else`, a short title-case comment above each section, camelCase in JavaScript, and kebab-case classes in CSS.

## Keeping this current
- A new preference or a correction: add or update a row, with the date, in the same turn. If two rows conflict, the newest wins.
- Something I approve or send (a cover letter, a post, a doc): add what worked to [[Writing Samples]], and link the file.
- Short quotes of my own words are fine. For anything longer, link the file instead of pasting it. Don't copy real code into [[Code Style]]; describe the style, or sketch its shape.
- Weekly review: skim for conflicts, and merge rows that say the same thing.
