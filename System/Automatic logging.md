---
type: system
created: 2026-10-31
---
**Automatic logging:** what a session in one of the user's code projects does for the vault when it wraps up. The end of a session means: you update the project's `NEXT_STEPS.md`, you open the session's last PR, or the user says they're wrapping up.

1. Run `git pull` in the vault, and mention anything open on this machine's list (`bash System/brain.sh todo`).
2. Find the project's note in [[Code Projects]]. At minimum, append a dated bullet to its `## Log`, saying what changed and what's next: `- 2026-01-15: Login screen, chunk 1 (PR #12). Next: chunk 2.`
3. Keep that note's "Where it stands" and "Next up" sections current, and the project's entry in [[Next Steps]].
4. Update anything else the session touched: other project notes, topic notes, today's daily note, and **Where we left off** in Next Steps. Capture new ideas and decisions where they belong, and link them.
5. Commit the vault with the machine's name first (`Desktop: Example App log`) and push.

- Never commit vault files into a project's repo; they go only in the vault's own repo. Don't copy secrets, code, or `.env` contents into the vault.
- Mention it in a short clause in your wrap-up, nothing more.
