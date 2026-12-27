---
name: cbro
description: "Runs one coding task from start to finish: size it, equip, ask, plan, build, prove, review, hand over and record decisions. Use at the start of a bug fix, feature, refactor, migration or any change bigger than a one-file fix, when a decision needs recording, when a new technology may need a skill, and when the user types /cbro."
---

# cbro

## 1. Size it

Read the affected code first. Give the size and reason in one line.

| Size | Signs | Steps |
|---|---|---|
| Small | One file. Easy to undo. No open question. | 5, 6 and 8. |
| Normal | A bug or a feature that fits the existing structure. | All steps. The plan goes in the chat. |
| Big | A new module or dependency, a change to stored data, access or money, work across services, anything hard to undo, or a task that starts from raw input such as a recording or meeting notes. | Load the `cbro-big-feature` skill and follow it. |

When two sizes fit, take the smaller one. A change to stored data, access, money or production takes the bigger one. If the task grows while you work, say so and move up a size.

A task that gives a list of planned items, such as a whole project in the issue tracker, is a long task, whatever its size. Load the `cbro-long-task` skill and follow it in place of the table.

## 2. Equip

- Read `AGENTS.md` or `CLAUDE.md` for the stack, run and test commands. Check the package file, Makefile and CI for missing commands. If still missing, ask once and offer to add them to `AGENTS.md`.
- Find or ask for the memory tool as in step 9. Read past decisions on this task.
- Read `Issues:` in `AGENTS.md`. If missing, ask once with the question tool and save the answer there. Offer `linear`, `notion` and `none`, the user's preference for this project first. Read any named issue before planning.
- If the project has no `.cbro/features/README.md`, load the `cbro-features` skill, create the feature map, then come back here.
- If the task uses a technology you have no installed skill for, and a skill would change how you do the work, follow `references/propose-a-skill.md`.

## 3. Ask

- Use the question tool, which is `AskUserQuestion` in Claude Code. If the agent has no question tool, ask in the reply.
- The user may see only the question. Explain in it each name they may not know, such as a service or an internal term.
- Never ask what you can look up or try.
- Normal task: one round, four questions at most.
- When part of the task does not depend on the answer, ask in a message, because the question tool waits, and build that part. Use the question tool when nothing else is left to build. Always stop for the approval of a design or a plan and for anything hard to undo.
- A question for someone other than the user: write it for the user to carry. Never message anyone yourself.

## 4. Plan

- Normal task: three to seven lines in the chat. Say what changes, where, and the test, number or behaviour that will prove it. Start when the user told you to build it, now or earlier, or reported a bug. When they have only said what they want, even as an answer to your question, show the plan and wait for a yes.

## 5. Build

- Tell the user in one line when you start a major part, change the plan, launch something slow or wait for something. Name what you wait for.
- Follow the project's rules for style, branches and commits. If it has none, ask before the first commit or push.
- If you reach a decision nobody made and it is hard to undo, stop and ask. If it is easy to undo, choose and list it in the handover.

## 6. Prove

- Run focused checks as you work. Run all project checks, including tests, types and lint, once after the last fix and any review in step 7.
- Reuse a passing check's output for the same code and inputs, whoever ran it. Repeat as needed for stored data, access, money, production or a bug that is hard to reproduce.
- Even when tests pass, try each requested outcome through the real screen, command or API. Check the result and side effects. For example, reopen a saved record. Try a relevant failure case too. For written instructions, follow the changed steps.
- When `.cbro/features/` exists, drive every entry point the feature file lists. If you add or change a feature, write or update its file in the same change as the `cbro-features` skill says.
- For a bug, show the same case failing before the fix and passing after.
- For performance work, measure before editing and repeat with the same workload and conditions. Report both results, what users experience, resource use and regressions. With usage counts, estimate recurring savings net of slowdowns. Give the period and assumptions. Count overlapping savings once. Keep machine time separate from user wait.
- Fix what you broke and repeat the affected checks and demo. Never weaken or delete a check to make it pass.
- A claim counts only if a run shows it. Mark the rest "not verified" and say why.

## 7. Review

For normal and big tasks.

- Start a fresh agent. Give it the goal and the diff. Do not give it your reasoning or your conclusion.
- Its job is to break the change. Each finding needs proof: a command, a test or an input that shows the wrong result.
- List a finding without proof as "unproven". Do not act on it.
- For a new or changed screen, a fresh agent also opens the running app and names what looks worst, as a demanding designer would. Use a screenshot for this one round of critique. Fix what you agree with. List the rest in the handover, with each finding against a design the user approved.
- Fix what is proven, then repeat step 6 for what the fix changed.
- Then do the full run.
- If you cannot start another agent, reread the diff yourself and say the review was not independent.

## 8. Hand over

Say "built" only for what you proved. Never say "done". Report in this order:

1. What changed, in the user's terms.
2. What you ran, what you expected and what you saw. Include the demo from core rule 9.
3. What failed or is "not verified", and why.
4. Decisions you made alone.
5. What is left.
6. A `Decisions:` line. Give each decision of this task one state: `recorded` with the link, `below the bar`, or `not recorded` with the reason. Write `Decisions: none` when there were none. Never leave the line out.

Save each decision that passes the bar in step 9 before you write the line.

## 9. Record a decision

Record a decision only if one of these is true:

- It is hard to undo.
- A new teammate would ask why it was done this way.
- A serious option was rejected.
- It binds the company: a promise, a price, a date or a legal duty.
- The user stated a preference or corrected you, and it applies to later tasks.

You decide what passes, and you save it without asking. The `Decisions:` line shows the user what you saved.

Each project has one memory tool for code decisions, product decisions and preferences. The project's `AGENTS.md` names it in a line that starts with `Memory:`. If that line is missing, ask once with the question tool, with these options in this order, and write the answer into the project's `AGENTS.md`:

- `notion`: the user's memory in Notion, through its connector. This is the default.
- `local`: one file per record in the repo's `docs/memory/`, committed with the change.
- `obsidian`: one note per record in a vault folder. Ask for the folder and put it on the line.

If the tool is out of reach from this machine, mark the decision `not recorded` with the reason. Never save it somewhere else instead.

A record holds eight short fields: the decision in one sentence, why, what was rejected, who decided, the date, the product, the status, and a link to the proof.

The plan of a big task lives in the same memory. The `cbro-big-feature` skill gives its form and its rules.

Never edit or delete a recorded decision unless the user tells you to. Write a new one and mark the old one "replaced by" with a link. Never record secrets, session logs, task status or how the code works.
