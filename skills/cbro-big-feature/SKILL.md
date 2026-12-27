---
name: cbro-big-feature
description: "Plan a big task, build on separate branches, track progress, prove the jobs together and group pull requests by what can ship independently. Use when cbro sizes a task big, when a task starts from raw input such as a recording or meeting notes, and when the user types /cbro-big-feature."
---

# cbro-big-feature

Do step 2 of `cbro` first. On resuming, recover the plan as in step 4 and continue where you left off.

## 1. Sort the input

- For meetings, use the `cbro-meeting` skill first and list the tasks it filed. Otherwise list each request in the input.
- Check each item against the code and against the open work: branches, worktrees and pull requests. Mark it already done, in progress elsewhere or pending. Name the file or the pull request that shows it.
- List the worktrees and branches that an earlier task left behind after its pull request merged. Offer to remove them.
- Show the list. Size each pending item by what it changes, as step 1 of `cbro` says. If one item is pending and it is small or normal, take it through `cbro` at that size and leave this skill. In every other case the pending items are the jobs of one big task.

## 2. Grill

Ask as step 3 of `cbro` says: the question tool, one decision per question, your recommendation first. Start with the decision that is hardest to undo. Ask only what the user's words and the code left open, and continue until each of these has an answer:

- what exists today and why it is wrong
- one real example
- what must stay as it is, such as data that users already have
- what is out of scope
- the failure cases
- what counts as finished, and how it will be proven

If an installed skill covers a decision, use it.

## 3. Design the screens

Skip this step when the task adds no screen and changes none. Otherwise no build starts before the user signs off the design.

The project's `AGENTS.md` names its Figma file in a line that starts with `Figma:`. If the line is missing, ask once and write the answer there: the link, or `none`.

- With a Figma file: design the feature in that file, with the components it already has. Show it and wait for the sign-off. If you have no tool that edits the file, say so and draw mocks from its designs.
- With `none` and screens that exist: generate mocks that match those screens.
- With `none` and no screen yet: ask for the brand book and generate the mocks from it. If there is none, tell the user to make one first, and stop.

## 4. Plan

Write the plan as one record in the project's memory, which step 9 of `cbro` names. Number it after the last plan there and name it, as in `22-inventory`. After you save it, search the memory for that number again. If another plan holds it, the plan saved later takes the next number. The plan holds these sections:

1. For the user: what changes, in words, with no code, and what is out of scope.
2. For agents: the steps, with file and line references. Each step names the test, number or behaviour that proves it alone.
3. The jobs: each branch, its files and which jobs must ship together. No file has two owners.
4. The contract, when there are two or more jobs: every name, field and route that more than one job uses. It wins over the other sections.
5. The risks, and how to undo the change.
6. Links: the signed-off design and the pull requests.

Before you show the plan, look for what can reach production from this session: a deploy command, production credentials, production settings. List each one under the risks. Change no setting yourself.

Show the plan and wait for a yes before any code.

The plan is separate from decisions. Close it when the user says "done". Never delete it. If memory is unavailable, use `~/.cbro/plans/<repo>/<plan>.md`. Report `not recorded`, the reason and path under `Decisions:`.

Keep a progress table in the plan. At each job state change, save its state, branch, worktree, tested commit, proof link, pull request, blocker and next action. Record open findings, pending decisions and servers. Save results outside temporary folders as you go. Report progress and blockers at milestones.

After a restart or context summary, find the record in memory or the fallback folder. Check it against issues, branch tips, local edits, proof and open work. Reprove missing or stale results. Resume the next unfinished step.

## 5. Build

You coordinate. You write no code, even when the plan has one job.

- Start one fresh agent per job, each in its own worktree on its own branch.
- A job knows only its brief. Write into each brief:
  - its worktree and its branch, and that it works and commits only there
  - that the task is sized and its plan approved: it builds only its steps, follows `cbro-code` and loads neither `cbro` nor this skill
  - the files to read first
  - its steps from the plan and the whole contract, as text
  - the project's rules from its `AGENTS.md`, and these three: never deploy, never change a production setting, stop only a server it started
  - core rules 8 and 9 and step 6 of `cbro` as text. The job runs focused checks and tries its own change. Only the coordinator does the full run after review
  - a request for the steps, expected results, actual output, demo, what it could not verify and why, open questions and each server it started
- A job never asks the user. It returns its questions to you. Ask the user once, with the questions of all jobs in one round. The jobs that need no answer go on.
- Give the user the updates that step 5 of `cbro` asks for.
- Only you change the contract. When you do, tell every job.
- Include your own worktrees, branches and servers in the record.

If you cannot start another agent, build the jobs yourself, one at a time, each on its own branch from its brief. Say in the handover that the build was not parallel and that the review was not independent.

## 6. Prove and review

- For jobs that must ship together, combine their branches in a separate worktree per repo before acceptance. Prove each job on that group. Record the tested revisions and any failures seen separately.
- Accept each job only when a run proves its changed behaviour as in step 6 of `cbro`.
- Review each job as step 7 of `cbro` says, without its full run, before the user sees it. A proven finding goes back to the job that owns the file.
- With multiple groups, combine them in separate worktrees per repo as soon as you accept all jobs. Run them together during review. Send failures to the file owner. Leave the user's checkout alone.
- Bring fixes together. Repeat affected proof on each final group and run the jobs together again if a fix changed one. When no fix is left, run all checks once, prove the agreed outcomes and use that run for the demo under core rule 9. Send failures back to the owner and repeat.

## 7. Hand over

- Each independent change gets its own group. Check each diff against its base for unrelated work. Prove each group together, even across repos or if split by request. Push the review branches and open one pull request per group per repo unless the user asks for separate ones. Include each job's proof, the joint result and merge order. Ask for approval only after proof. Merge only with approval for the whole group and a safe release order.
- Report as step 8 of `cbro` says. Add one table for all jobs: the job, its pull request, its proof and the decision it needs from the user.

## 8. Clean up

- At the handover, stop each server on your list. Name the worktrees and branches that stay for the user's feedback.
- Before removing a worktree, copy its `.cbro/artifacts/` to `~/.cbro/artifacts/<repo>/<branch>/`. Update proof links in the record and report the path.
- When the pull requests have merged, remove those worktrees and branches. Never remove one with uncommitted or unpushed work. Remove nothing else without the user's yes.
