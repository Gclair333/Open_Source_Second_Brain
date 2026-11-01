---
type: system
created: 2026-10-31
---
**Taking notes:** what to do with each kind of note request. The rules for writing and linking notes are in `AGENTS.md`.

- **"Capture: …", "Note: …", "Remember …":** write it up as its own note. Keep the user's facts and wording, and only tidy the formatting. Give it a clear title. If it obviously belongs to an existing project, area, or topic, file it there and link it; otherwise put it in `00 Inbox/`.
- **"Dump: …":** append the text as is, as a bullet under `## Dump` in [[Brain Dump]]. Don't process it yet; that's the point of a dump.
- **"Process my brain dump":** for each bullet, propose where it goes (a new note and where to file it, a task in a project's `## Next actions`, a line in a daily note, or delete), as a table. Apply it once the user approves, then remove the handled bullets and leave an empty `- ` under `## Dump`. Never delete or move `Brain Dump.md` itself.
- **"Log: …":** append a bullet to today's daily note (`Daily/YYYY-MM-DD.md`). If it doesn't exist yet, create it from `Templates/Daily Note.md`.
- **About a project?** Also add a dated line to that project note's `## Log`.
- **"Process my inbox":** for each inbox note, propose where it goes (Project, Area, Resource, Archive, or delete) and what it should link to, as a table. Move the files once the user approves.
- **"What do I have on X?":** search the vault, summarize what's there, and cite the notes as `[[links]]`. If there's nothing, say so clearly. If your tool has subagents, hand the search to one (`System/Subagents.md`).
- **"Start a project for X":** create `01 Projects/X.md` from `Templates/Project.md`. Ask for the goal and a due date if they weren't given. A code project also gets `folder` and `repo` in its frontmatter, and a row in [[Code Projects]].
- **Afterwards,** say in one line where it went and what it links to.
