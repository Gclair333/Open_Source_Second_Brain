---
type: system
created: 2026-10-31
---
**Sign off:** when the user signs off a machine (for the night, say), close everything out so the next session starts clean. The machines and check-ins are in [[Devices]].

1. **Run `bash System/brain.sh status`.** It pulls the vault, fetches each of the user's repos, and lists only the ones with uncommitted, unpushed, or incoming work.
2. **Bring each one in sync:** pull (fast-forward only), commit, and push. The "End of the day" row in [[Preferences and Writing Style]] says what you may commit and push on your own. If it asks for an OK first, or doesn't say, show the user what's uncommitted or not pushed yet in each repo, and commit and push only what they OK. A full sign-off covers every one of their repos, even one whose own instructions say the user runs Git there. (The vault itself is step 5.) List what you did. Whatever the row says, stop and ask about:
   - a pull that won't fast-forward
   - a file the user hasn't decided on (check this machine's list)
   - anything that looks like a secret
   - a commit straight to `main` in a repo where the user merges pull requests (marked in [[Code Projects]])

   Never force-push. Old copies kept on purpose and third-party downloads can stay behind.
3. **Check this machine's list** (`bash System/brain.sh todo`), and note anything still open.
4. **Leave the sign-off,** with this machine's own name: `bash System/brain.sh checkin "Desktop sign-off → all." "What's clean, what you did, what's left, and anything the next session should know."` Then `bash System/brain.sh rotate` moves the check-ins no machine needs anymore into `04 Archive/`.
5. **Commit the vault** (`Desktop: Sign off for the night`) and push, then check that `git status` shows it's in sync.
