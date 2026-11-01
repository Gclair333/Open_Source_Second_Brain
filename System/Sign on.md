---
type: system
created: 2026-10-31
---
**Sign on:** every session in the vault starts with one (or with "Where did we leave off?"), so every project starts current. The machines and check-ins are in [[Devices]].

1. **Run `bash System/brain.sh sign-on`** from the vault folder. It pulls the vault, then each of the user's repos in this machine's code folder (fast-forward only), and prints only what matters: repos that didn't pull cleanly, this machine's list, every check-in since this machine's last one, and each machine's newest sign-off.
   - **A pull failed or won't fast-forward:** stop and ask the user about it.
   - **Pulls only.** Commits and pushes are for the work itself, or the sign-off. The user's call: every one of their repos gets pulled, even one whose own instructions say the user runs Git there.
   - **Skipped repos** aren't on the user's GitHub (third-party downloads, or folders with no GitHub remote yet). They can stay behind, and so can old copies kept on purpose.
   - **A machine the user used has no sign-off since its last check-in:** say so, because it may have work that isn't pushed. The script flags it.
   - **On Windows,** `bash` can start WSL instead of Git Bash. If `bash` fails, or the script can't find this machine or Git, run it again with Git Bash's full path: `"C:\Program Files\Git\bin\bash.exe" System/brain.sh sign-on`.
   - **Still an unknown machine:** its user folder isn't in the table in [[Devices]]. If the table still has the example machines (a user folder like `C:\Users\you`), this copy hasn't been set up yet: offer "Set me up" (`System/First run.md`) and stop there. Otherwise, ask the user before adding a column. Either way, don't go looking for other copies of the vault.
   - **No Bash at all?** Do the same by hand: `git pull --ff-only` in the vault and each repo, then read this machine's list and the top of the check-in log in `Devices.md`.
2. **Read** [[Next Steps]], especially **Where we left off**, and the two tables in [[Preferences and Writing Style]].
3. **Give the lineup** the way the preferences' "daily lineup" row describes it: anything open on this machine's list, then the active items, every Parked project with its next step, and every open loop.
