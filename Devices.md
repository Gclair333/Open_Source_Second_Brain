---
type: dashboard
created: 2026-10-31
aliases:
  - Machines
  - Check-ins
---
**Your machines: what each one has, what each still needs, and the check-ins your AI sessions leave each other.** An AI's memory stays on the machine it's on, so anything machine-specific goes here, where every machine sees it after a `git pull`. [[Next Steps]] stays about the work. The sign-on and sign-off steps are in [[Sign on]] and [[Sign off]].

## The machines
*Setup ("Set me up") fills this in. `System/brain.sh` finds this machine by its "User folder," and your Git repos in its "Code folder" (`none` skips them). Check-ins and handoffs are stamped in its "Time zone" (US Eastern unless you change it). Add a column for each machine.*

| | Desktop | Laptop |
|---|---|---|
| System | Windows | macOS |
| Time zone | US Eastern | US Eastern |
| User folder | `C:\Users\you` | `/Users/you` |
| Code folder | `none` | `none` |
| Vault | Cloned | Not cloned yet |
| Obsidian | ✅ | Not yet |

## To do, by machine
*Your AI reminds you of anything open on this machine's list at the start of a session. Check items off with the date; the weekly review clears them.*

### Desktop
- [ ] Say "Set me up" to your AI

### Laptop
- [ ] Clone the vault, open it in Obsidian, and sign on

## Check-in log
*Newest first. Each entry has the date, time, and time zone, the machine that wrote it, and who it's for. `bash System/brain.sh checkin` adds one, and `bash System/brain.sh rotate` archives the ones every machine has signed off past.*

- **2026-10-31 08:00 EDT · Desktop sign-off → all.** Example sign-off: everything's clean and pushed. Setup offers to remove this once you've left a real one.
