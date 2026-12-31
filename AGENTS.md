# cbro

cbro is a small set of rules and eight skills that tell a coding agent how to work. It knows nothing about any product. `README.md` explains the layout.

Memory: notion

Issues: notion

cbro-code: shellcheck has no rule that measures complexity and none against comments, so cbro sets neither.

## Commands

- `./test.sh` checks the size limits, the skill headers and the installer. Run it before every commit.
- `./install.sh` puts the current files on this computer.
- `./install.sh check` says whether the computer is out of date.

## Rules for changing cbro

1. Keep it small. `core.md` holds 6,000 bytes at most, each `SKILL.md` 8,000, each skill description 400 characters. `test.sh` enforces this. When text does not fit, cut text. Raise a limit only when the user says so.
2. Add a rule only after a failure someone saw. Name that failure in the commit message. No rule "just in case".
3. When a test, a lint rule or a permission can stop a mistake, add that check and delete the text.
4. Hard stops use the agent's permission settings, branch protection and CI. cbro ships no hook that reads commands or the agent's own output.
5. cbro supports three agents: Claude Code, Codex and pi. Add another only when the user asks.
6. A new step starts as a section in `skills/cbro/SKILL.md`, in `skills/cbro-big-feature/SKILL.md` when only a big task needs it, or in `skills/cbro-long-task/SKILL.md` when only a long task needs it. A new rule about code starts as a section in `skills/cbro-code/SKILL.md`. Give a section its own skill only when its file no longer fits the limit.
7. Never put these in this repo: product or company names, session logs, specs, plans, memories, rules about one technology, chat integrations. The names of the memory tools, the issue trackers, Figma and the local speech tools are the only exceptions.
8. Text copied from another project needs the user's approval and an entry in `THIRD_PARTY.md`.
