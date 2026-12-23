---
name: cbro-big-feature
description: "Runs a big task: sort the input into done and pending, grill the user, design the screens, write the plan into memory, build each job with a fresh agent, prove the jobs together, hand over one pull request per job and clean up. Use when the cbro skill sizes a task big, when a task starts from raw input such as a recording or meeting notes, and when the user types /cbro-big-feature."
---

# cbro-big-feature

Use this skill for a big task, when the `cbro` skill sends you here. Do step 2 of `cbro` first, then follow the steps below in order. They name the other steps of `cbro` that still apply.

## 1. Sort the input

- A task that starts from a meeting goes through the `cbro-meeting` skill first. When the tasks it filed come here, they are the items of this step.
- List what the task asks for, item by item. Raw input, such as a video, a recording, a photo of notes or meeting notes, holds several items.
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
3. The jobs: for each one its branch and the files it owns. No file has two owners.
4. The contract, when there are two or more jobs: every name, field and route that more than one job uses. It wins over the other sections.
5. The risks, and how to undo the change.
6. Links: the signed-off design and the pull requests.

Before you show the plan, look for what can reach production from this session: a deploy command, production credentials, production settings. List each one under the risks. Change no setting yourself.

Show the plan and wait for a yes before any code.

The plan is not a decision record. Edit it while the work runs, close it when the user says "done", and never delete it. If the memory is out of reach, write the plan to a file outside the repo and work from it. Mark it `not recorded` in the `Decisions:` line, with the reason and the path.

## 5. Build

You coordinate. You write no code, even when the plan has one job.

- Start one fresh agent per job, each in its own worktree on its own branch.
- A job knows only its brief. Write into each brief:
  - its worktree and its branch, and that it works and commits only there
  - that the task is sized and its plan approved: it builds only its steps, follows `cbro-code` and loads neither `cbro` nor this skill
  - the files to read first
  - its steps from the plan and the whole contract, as text
  - the project's rules from its `AGENTS.md`, and these three: never deploy, never change a production setting, stop only a server it started
  - the first two points of step 6 of `cbro`, as text, and that the coordinator does the full run, after the review
  - what to return: the proof that step 6 of `cbro` asks for, its open questions, and each server it started
- A job never asks the user. It returns its questions to you. Ask the user once, with the questions of all jobs in one round. The jobs that need no answer go on.
- Give the user the updates that step 5 of `cbro` asks for.
- Only you change the contract. When you do, tell every job.
- Keep a list of each worktree, branch and server that you and the jobs create.

If you cannot start another agent, build the jobs yourself, one at a time, each on its own branch from its brief. Say in the handover that the build was not parallel and that the review was not independent.

## 6. Prove and review

- Accept a job only with its proof: a run of the changed behaviour, as step 6 of `cbro` says. For a screen, that is a screenshot or a recording from the running application.
- Review each job as step 7 of `cbro` says, without its full run, before the user sees it. A proven finding goes back to the job that owns the file.
- With two or more jobs, merge their branches in one more worktree as soon as you accept them all, and run the jobs together there while the reviews run. A failure goes back to the job that owns the file. Leave the user's checkout as it is.
- When no fix is left, bring the fixes together. Run all checks once and the jobs together again if a fix changed one, prove what counts as finished and record the demo. A failure goes back to the job that owns the file, then run this again.

## 7. Hand over

- Push each job's branch and open one pull request per job, with its proof in the description. Merge them only when the user approves the work.
- Report as step 8 of `cbro` says. Add one table for all jobs: the job, its pull request, its proof and the decision it needs from the user.

## 8. Clean up

- At the handover, stop each server on your list. Name the worktrees and branches that stay for the user's feedback.
- Before you remove a worktree, copy its `.cbro/artifacts/` to `~/.cbro/artifacts/<repo>/<branch>/` and name that folder in the report. Git removes ignored files without a warning.
- When the pull requests have merged, remove those worktrees and branches. Never remove one with uncommitted or unpushed work. Remove nothing else without the user's yes.
