---
type: system
created: 2026-10-31
---
**First run:** when the user says "Set me up" in a fresh copy of this vault. Ask one short group of questions at a time, and fill in the notes as you go. Keep it friendly: they may be new to Obsidian, Git, or both.

1. **About them:** what to call them, and how they want answers. Show the starter rows in [[Preferences and Writing Style]], and keep, change, or drop each group.
2. **This machine:** a name for it (like Desktop or Laptop), its system, its time zone, the user folder (`echo $HOME` in a terminal, or `cygpath -w "$HOME"` in Git Bash on Windows), and the folder their Git repos live in (or `none`). Ask for that folder; don't list or open folders outside the vault to guess it. For the time zone, US Eastern is the default: run `date +%Z` to see the computer's, and if it isn't theirs, ask them to change the computer's time zone setting, since check-ins and handoffs are stamped with it. Fill in its column in the machine table in [[Devices]], and add a column for each other machine they'll use.
3. **Sync:** is the vault in a private Git repo yet? If not, walk them through making one. It must stay private. Put any steps left for another machine on that machine's list.
4. **Projects:** their two active projects, anything parked, and any code projects, with their folders and repos. Make a note for each from `Templates/Project.md`, fill in [[Next Steps]], and add the code projects to [[Code Projects]].
5. **Style:** offer to calibrate their style now or later (`System/Calibrate my style.md`).
6. **Demo notes:** offer to remove the notes marked `demo: true`, plus the example rows and the example check-in. Ask first, and archive instead of deleting if they're unsure.
7. **Finish:** run `bash System/brain.sh sign-on` to check that it finds this machine, leave the first check-in, update **Where we left off**, and commit and push if Git is set up.
