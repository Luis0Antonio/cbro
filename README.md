# cbro

cbro tells a coding agent how to work: size the task, look things up, ask the few questions that matter, build the smallest change, prove it and stop for approval. It works in any project and with any technology, because it knows nothing about either.

It supports Claude Code, Codex and pi.

## How it starts

After the install there is nothing to start. Every session of the three agents reads the core rules, in every project. The agent sizes each task and loads the `cbro` skill by itself when the task is normal or big. It loads the `cbro-code` skill before it writes code, in a task of any size.

To force a skill, type its name: `/cbro` in Claude Code, `$cbro` in Codex or `/skill:cbro` in pi.

## What is in this repo

| File | What it is | When the agent reads it |
|---|---|---|
| `core.md` | Ten working rules and the writing rules | Every session |
| `skills/cbro/SKILL.md` | The full path of a task, in nine steps | When a task is normal or big |
| `skills/cbro-code/SKILL.md` | The rules for code: the least code, the plainest form, no comments | Before it writes code |
| `install.sh` | Puts them on this computer | Never |
| `test.sh` | Fails if a file passes its size limit or the installer breaks | Never |
| `AGENTS.md` | The rules for changing cbro itself | Only when working in this repo |

## Install

```sh
./install.sh            # install or update
./install.sh check      # is this computer up to date?
./install.sh uninstall  # remove what install added
```

Install does three things:

1. It writes `core.md` into `~/.agents/AGENTS.md`, between two marker lines. Your own text in that file stays as it is. The previous version is kept in `~/.agents/AGENTS.md.previous`.
2. It links each folder in `skills` into `~/.agents/skills`, and from there into `~/.claude/skills` and `~/.codex/skills`. A second Claude Code account folder, such as `~/.claude-work`, gets the same links when it holds a `.claude.json`. pi reads `~/.agents/skills` by itself. It removes the links of a skill that is no longer in this repo.
3. It links each agent's own instructions file to `~/.agents/AGENTS.md` when that link is missing: `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` and `~/.pi/agent/AGENTS.md`.

Each skill is a link, so an edit in this repo is live in the next session. The core rules are a copy, so run `./install.sh` after you change `core.md`.

## Where things live

cbro holds only the way of working. Everything else has a home outside this repo.

| What | Home |
|---|---|
| The stack and the commands of a product | That product's `AGENTS.md` |
| Decisions and your preferences | The memory tool that the product's `AGENTS.md` names in its `Memory:` line: Notion, files in the repo or an Obsidian vault |
| Issues | The issue tracker that the product's `AGENTS.md` names in its `Issues:` line: Linear, Notion or none |
| Skills for a technology | `~/.agents/skills`, installed after you approve them |

## Credits

The writing rules come from the `unslop` skill of pstack by Lauren Tan. See `THIRD_PARTY.md`.
