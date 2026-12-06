---
name: cbro
description: "Runs one coding task from start to finish: size it, equip, ask, plan, build, prove, review, hand over and record decisions. Use at the start of a bug fix, feature, refactor, migration or any change bigger than a one-file fix, when a decision needs recording, when a new technology may need a skill, and when the user types /cbro."
---

# cbro

Run one task through the steps below. The size you pick in step 1 decides which steps apply.

## 1. Size it

Read the code the change touches before you choose. Tell the user the size and the reason in one line, so they can overrule you.

| Size | Signs | Steps |
|---|---|---|
| Small | One file. Easy to undo. No open question. | 5, 6 and 8. |
| Normal | A bug or a feature that fits the existing structure. | All steps. The plan goes in the chat. |
| Big | A new module or dependency, a change to stored data, access or money, work across services, or anything hard to undo. | All steps, with a grilling round and a written plan the user approves before any code. |

When two sizes fit, take the smaller one. A change to stored data, access, money or production takes the bigger one. If the task grows while you work, say so and move up a size.

## 2. Equip

- Read the project's `AGENTS.md` or `CLAUDE.md` for the stack and the commands that run and test it. If a command is missing, look for it in the package file, the Makefile and the CI config. If it is still missing, ask once and offer to write the answer into the project's `AGENTS.md`.
- Read the past decisions that touch this task: the project's `docs/adr/`, the company decisions list if `AGENTS.md` names one, and the user's own memory as their instructions say.
- If the task uses a technology you have no installed skill for, and a skill would change how you do the work, follow "Propose a skill" below.

## 3. Ask

- Use the question tool, which is `AskUserQuestion` in Claude Code. If the agent has no question tool, ask in the reply and wait.
- One decision per question. Put your recommended answer first and say why.
- Never ask what you can look up or try.
- Normal task: one round, four questions at most.
- Big task: a grilling round. Go through the open decisions, hardest to undo first: the goal and who it is for, what is out of scope, the shape of the data, the failure cases, how the result will be proven. Continue until none is open. If an installed skill covers a decision, use it.
- A question for someone other than the user: write it for the user to carry. Never message anyone yourself.

## 4. Plan

- Normal task: three to seven lines in the chat. Say what changes, where, and how you will prove it. Then start.
- Big task: write the plan to a file outside the repo, show it, and wait for a yes before any code. It holds the goal, what is out of scope, steps that can each be proven alone, the risks and how to undo the change. Delete the file when the work merges.
- If the project's `AGENTS.md` says where plans live, follow it.

## 5. Build

- Make the smallest change that solves the task. No refactor the task does not need.
- Follow the project's rules for style, branches and commits. If it has none, ask before the first commit or push.
- If you reach a decision nobody made and it is hard to undo, stop and ask. If it is easy to undo, choose and list it in the handover.

## 6. Prove

- Run the project's checks: tests, types, lint.
- Run the changed behaviour itself, such as the endpoint, the screen or the command, and show the output. Passing tests do not show that the feature works.
- For a bug, show it failing before the fix and passing after.
- A claim counts only if a run shows it. Mark the rest "not verified" and say why.
- Never weaken or delete a check to make it pass.

## 7. Review

For normal and big tasks.

- Start a fresh agent. Give it the goal and the diff. Do not give it your reasoning or your conclusion.
- Its job is to break the change. Each finding needs proof: a command, a test or an input that shows the wrong result.
- List a finding without proof as "unproven". Do not act on it.
- Fix what is proven, then repeat step 6.
- If you cannot start another agent, reread the diff yourself and say the review was not independent.

## 8. Hand over

Say "built", never "done". Report in this order:

1. What changed, in the user's terms.
2. The proof.
3. What is not verified.
4. Decisions you made alone.
5. What is left.

If a decision passed the bar in step 9, offer to record it.

## 9. Record a decision

Record a decision only if one of these is true:

- It is hard to undo.
- A new teammate would ask why it was done this way.
- A serious option was rejected.
- It binds the company: a promise, a price, a date or a legal duty.

A person decides. You draft the record and ask with one question. Never record alone.

Each kind has one home:

- A code decision goes in the project's `docs/adr/NNNN-short-title.md`, in the same pull request as the change.
- A product or business decision goes in the company decisions list. The project's `AGENTS.md` names it in a line that starts with `Company decisions:`. If that line is missing, tell the user and do not choose a place yourself.
- A preference of the user goes in their own memory, as their instructions say.

A record holds eight short fields: the decision in one sentence, why, what was rejected, who decided, the date, the product, the status, and a link to the proof.

Never edit or delete a recorded decision. Write a new one and mark the old one "replaced by" with a link. Never record secrets, session logs, task status or how the code works.

## Propose a skill

A skill is a set of instructions the agent will obey, and it can ship scripts. Read it before the user trusts it.

1. Search by technology name only, for example `DISABLE_TELEMETRY=1 bunx skills find react`. Check the technology's own repo and docs for an official skill, and prefer that one. Never put a product or company name in a search.
2. Download the candidate to a temporary folder at an exact commit. Run nothing from it.
3. Read every file. Note what it tells the agent to do, and list its scripts, hooks, network calls and any request for credentials.
4. Ask the user one question that gives the name, the source, the commit, the size, the list from point 3 and your recommendation.
5. On a yes, copy the folder you read to `~/.agents/skills/<name>`. Write the source, the commit and the date in `~/.agents/skills/<name>/.source`. Link the folder into `~/.claude/skills/<name>` and `~/.codex/skills/<name>`.
6. An update follows the same points. Never install or update a skill the user has not approved.

A new skill may not load until the next session. Until then, read its `SKILL.md` directly.
