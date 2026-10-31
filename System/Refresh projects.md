---
type: system
created: 2026-10-31
---
**Refresh my projects:** bring each code project's note up to date from its repo. The repo's `NEXT_STEPS.md` is the source of truth; the vault note is a snapshot plus links.

- For each project in [[Code Projects]]: read the top of its `NEXT_STEPS.md` and `git log -10`, then update the note's "Where it stands," "Next up," and `## Log`, and its entry in [[Next Steps]].
- To see the latest from GitHub without touching the user's working tree, run `git fetch`, then `git show origin/main:NEXT_STEPS.md`.
- Don't edit, commit, check out, merge, or push in the project folders from here.
