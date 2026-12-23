# Propose a skill

A skill is a set of instructions the agent will obey, and it can ship scripts. Read it before the user trusts it.

1. Search by technology name only, for example `DISABLE_TELEMETRY=1 bunx skills find react`. Check the technology's own repo and docs for an official skill, and prefer that one. Never put a product or company name in a search.
2. Download the candidate to a temporary folder at an exact commit. Run nothing from it.
3. Read every file. Note what it tells the agent to do, and list its scripts, hooks, network calls and any request for credentials.
4. Ask the user one question that gives the name, the source, the commit, the size, the list from point 3 and your recommendation.
5. On a yes, copy the folder you read to `~/.agents/skills/<name>`. Write the source, the commit and the date in `~/.agents/skills/<name>/.source`. Link the folder into `~/.claude/skills/<name>`, the same place in every other Claude Code account folder, and `~/.codex/skills/<name>`.
6. An update follows the same points. Never install or update a skill the user has not approved.

A new skill may not load until the next session. Until then, read its `SKILL.md` directly.
