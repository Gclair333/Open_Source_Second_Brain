---
type: system
created: 2026-10-31
---
**Syncing:** how the vault stays the same on every machine. It's a private Git repo, cloned on each one. AI memory doesn't sync between machines, so [[Devices]] is how the machines stay in the loop.

- **Which machine am I on?** The one whose user folder matches yours in the machine table in `Devices.md`. `brain.sh` works it out for you. Its "Code folder" row tells `brain.sh` where the user's Git repos are (`none` if there aren't any).
- **Check-ins:** if another machine should know about something, add one at the top of the check-in log: `bash System/brain.sh checkin "PC → Laptop and Mac." "What changed, and what to do about it."` It adds the date, time, and time zone. For a longer one, leave out the text and pipe it in. If a machine needs to act on it, also add a one-line pointer under **Where we left off** in [[Next Steps]].
- **Machine lists:** anything machine-specific goes on that machine's list in `Devices.md`, even another machine's. Doing an item on a list (like cloning a missing repo) is fine once the user OKs it that session. Check it off with the date, and update the machine table.
- **Old check-ins** move to `04 Archive/Check-ins YYYY-MM.md` once every machine has signed off past them (`bash System/brain.sh rotate`, at each sign-off and weekly review).
- **Merge conflict:** stop and walk the user through it. Never force-push or discard changes.
- **`.obsidian/`:** `workspace.json` is gitignored, since it's each device's own pane layout. The rest syncs, including the theme.
- **Obsidian re-saves its settings files.** On Windows, that can make `.obsidian/*.json` show as changed when nothing really changed (line endings). If `git diff` shows no real change, `git add` them: it commits nothing and keeps them from blocking a `git pull`. If it shows a real settings change, commit it.
- **Scripts keep LF line endings** (`.gitattributes`), so `brain.sh` runs in Git Bash on Windows and in Terminal on macOS alike.
