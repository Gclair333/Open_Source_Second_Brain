# Open Source Second Brain

A second brain you can hand to any AI. It's an [Obsidian](https://obsidian.md) vault organized with the PARA method, plus the rules and step-by-step procedures an AI agent needs to manage it for you: taking notes, filing and linking them, keeping one short "what's next" list, and keeping your machines in sync through Git.

It works with Claude Code and with any agent that reads `AGENTS.md`, such as Codex, Cursor, GitHub Copilot, OpenCode, and Hermes, including agents running local models.

> **Status:** early. It's being tested with cloud and local models now.

## Quick start
1. Click **Use this template** on GitHub, and make your copy **private**. Your notes are personal.
2. Clone it to your computer, and open the folder as a vault in Obsidian.
3. Open your AI agent in the same folder, and say **"Set me up."** It asks about your machines, your projects, and how you like to work, then fills everything in.
4. Start every session after that with **"Where did we leave off?"**

## What's inside
| Part | What it is |
|---|---|
| `AGENTS.md` | The rules. It's the only file that loads every session (about 2,000 tokens). Claude Code reads it through `CLAUDE.md`. |
| `System/` | One note per procedure (signing on and off, taking notes, the weekly review, setup, and more), read only when it runs |
| `System/brain.sh` | The mechanical steps, one command each: pull everything, list what's left on this machine, leave check-ins, and archive old ones |
| `Templates/` | Daily note, note, project, and weekly review |
| Your notes | `Next Steps.md`, `Devices.md`, `Preferences and Writing Style.md`, `Code Projects.md`, and the PARA folders. They start as examples; setup makes them yours. |

The engine (`AGENTS.md`, `System/`, and `Templates/`) holds no personal facts, so you can pull in updates from this repo later without touching your notes.

Notes marked `demo: true` are examples, so the dashboard and graph aren't empty on day one. Setup offers to remove them.

## Talk to it
| Say | What happens |
|---|---|
| "Where did we leave off?" | Sign on: pull the vault and your repos, then a short lineup of what's next |
| "Capture: …" | A new note, filed and linked |
| "Dump: …" | A bullet in your Brain Dump, to sort later |
| "Log: …" | A line in today's daily note |
| "Process my brain dump" or "Process my inbox" | A plan as a table; it files everything once you OK it |
| "What do I have on X?" | A summary of your notes, with links |
| "Weekly review" | A guided review, in its own session |
| "Sign off" | Your repos pulled, a look at what isn't pushed yet, and only what you OK pushed, plus a note for your other machines |
| "Calibrate my style" | It learns how you write and code from a few samples |

## Several machines
The vault syncs through a private Git repo. `Devices.md` holds a to-do list for each machine and a check-in log your AI sessions leave each other, since an AI's memory doesn't follow you between machines.

## Make it yours
- The starter preferences are the template author's. Keep what fits, and change the rest.
- Say **"Calibrate my style"** and share a few things you wrote. The AI drafts the rules, and you approve them.
- When the AI gets something wrong, correct it. It adds a row to your preferences, so it sticks.

## Requirements
- [Obsidian](https://obsidian.md), with its core plugins only (nothing extra to install)
- [Git](https://git-scm.com). On Windows, Git for Windows includes Git Bash, which runs `brain.sh`.
- An AI agent that can read files and run commands

## Privacy
Keep your copy private. Never commit secrets: `.env` files are ignored, and the rules tell the AI not to open them. They also keep the AI inside the vault's folder unless you point it somewhere else. That's an instruction, not a lock: for a hard wall, run the agent in a sandbox.

## Roadmap
- Agents talking to each other over an end-to-end, post-quantum encrypted channel
- A guide to hosting that channel's relay on a Raspberry Pi

## License
[MIT](LICENSE): anyone can use it, change it, and share it. Keep the `LICENSE` file in your copy.
