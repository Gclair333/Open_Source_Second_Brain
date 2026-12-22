---
type: guide
---
This is the manual for your second brain. Read it once, then come back whenever you forget how something works.

## The short version
Your brain is good at *having* ideas and bad at *holding* them. Anything worth remembering goes in here, so you stop losing it and can find it again when you need it.

The tool doesn't make this work. **The habit does.** Two habits, really: capture everything, and do a review once a week.

## The loop
1. **Capture.** When something seems useful, dump it in right away and don't organize it yet. Add a bullet to the [[Brain Dump]], or press `Ctrl+N` for a new note (it goes to `00 Inbox`).
2. **Organize.** Once a week, sort the inbox into the folders below.
3. **Distill.** When you come back to a note, **bold** the important bits or add a 1–2 line summary at the top. Future-you will skim, not read.
4. **Use it.** Before you start anything, search here first. This is the payoff: you start from everything you've already learned instead of from zero.

## Where things go (PARA)
When you file something, ask *"when will I need this?"* rather than *"what topic is this?"*

| Folder | What goes here | Examples |
|---|---|---|
| `00 Inbox` | Everything new and unsorted | random idea, link to read later |
| `01 Projects` | Things with a goal **and** an end | "Build portfolio site", "Plan Japan trip" |
| `02 Areas` | Ongoing responsibilities that never end | Health, Money, Career, Home |
| `03 Resources` | Topics you're interested in, reference material | Python tricks, recipes, book notes |
| `04 Archive` | Finished or abandoned stuff. Archive it instead of deleting | completed projects |
| `Daily` | One note per day: scratchpad, journal, log | `2026-01-15` |

When a project is done, move it to `04 Archive`. Don't build deep sub-folder trees. Search and links do most of the work.

**Tip:** if you can't decide where something goes, it goes in Resources. If you're unsure whether to keep it, keep it. Storage is free.

## Obsidian in 5 minutes
- **Notes are plain `.md` text files** in a normal folder on your computer. There's no lock-in, and any app can read them.
- **Links:** type `[[` and start typing a note name. The note doesn't have to exist yet: click the link and Obsidian creates it. Links connect ideas across folders, and they're what makes this more than a pile of files.
- **Backlinks:** in the right sidebar, the backlinks panel shows every note that links *to* the one you're looking at. For example, this note links to [[Home]], so Home's backlinks list "Start Here."
- **Properties:** the box at the top of a note (`status`, `due`, and so on). The dashboard on [[Home]] reads these.
- **Templates:** type `/` in a note, choose **Insert template**, then pick one. The templates live in `Templates/`.
- **Graph view (`Ctrl+G`):** a visual map of all your links. It looks cool but isn't very useful day to day.

### Hotkeys worth learning
*On a Mac, use `Cmd` instead of `Ctrl`.*

| Keys | What it does |
|---|---|
| `Ctrl+O` | Jump to any note by name. **The most important hotkey.** |
| `Ctrl+N` | New note (it goes to the Inbox) |
| `Ctrl+P` | Command palette: every action in the app |
| `Ctrl+Shift+F` | Search inside all notes |
| `Ctrl+E` | Switch between editing and reading view |
| `Ctrl+Click` a link | Open it in a new tab |
| `/` | Command menu inside a note |

## Routines
**Daily (about 2 min).** Today's daily note opens automatically. Write your Top 3, then use the Log as a dumping ground all day.

**Weekly (about 20 min).** Do a review with the **Weekly Review** template (steps on [[Home]]). Clear the inbox, skim the week's daily notes, check your projects. **If you only do one thing, do this.** Second brains die when the inbox turns into a junk drawer nobody looks at.

## Using an AI with this vault
This folder is plain text, so an AI agent can read, search, and edit it, and Obsidian shows the changes instantly. Open your agent (Claude Code, Codex, Hermes, or any other that reads `AGENTS.md`) in this folder. The first time, say *"Set me up."* After that, try:
- *"Where did we leave off?"* signs on: it pulls everything and gives you a short lineup of what's next
- *"Capture: [some idea or link]"* writes a note, files it, and links it to related notes
- *"Dump: [anything]"* adds a bullet to your Brain Dump, to sort later
- *"Process my brain dump"* turns each bullet into a note or a task, or deletes it, once you OK the plan
- *"Log: [what you did]"* adds a line to today's daily note
- *"Refresh my projects"* updates your code project notes from each repo's `NEXT_STEPS.md`
- *"Process my inbox"* suggests where each inbox note should go and moves them once you OK it
- *"What do I have on [topic]?"* searches the vault and summarizes, with links
- *"Start a project for [thing]"* creates a project note from the template
- *"Help me do my weekly review"* walks you through it
- *"Calibrate my style"* learns how you write and code from a few samples
- *"Sign off"* at the end of the day shows you what isn't pushed yet, pushes what you OK, and leaves a note for your other machines

The AI's instructions for this vault are in `AGENTS.md` (Claude reads it through `CLAUDE.md`), and the step-by-step procedures are in the `System` folder. You can edit them.

## Don't do these
- **Don't spend week one on themes and plugins.** Tweaking the system instead of using it is the #1 way second brains die. Use it plain for a month first.
- **Don't build a giant tag system.** Links and search beat tags. Use a few tags at most.
- **Don't copy-paste whole articles.** Save the link plus 2–3 takeaways *in your own words*. That rewriting is where the learning happens.
- **Don't stress about mess.** A messy system you use beats a tidy one you abandon.

## Later (after a month of real use)
- **Phone capture.** Install the Obsidian mobile app. Getting a vault that syncs through Git onto a phone takes extra setup; Obsidian Sync (paid) is the easiest route. Wait until the habit sticks.
- **Community plugins** (Settings, then Community plugins). Popular ones include *Calendar*, *Templater*, and *Dataview*. Add them only when you hit a specific annoyance they fix.
