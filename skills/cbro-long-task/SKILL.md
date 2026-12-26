---
name: cbro-long-task
description: "Runs a long task: read every item of a list, ask only what matters, build the items that need no answer while the others wait, record the run in the issue tracker and the memory, never ask to continue and hand over one table with a demo per item. Use when a task gives a list of planned items, such as a whole project in the issue tracker, and when the user types /cbro-long-task."
---

# cbro-long-task

A long task is a list of planned items, such as the issues of one project in the issue tracker. The user gives the list and leaves. The run ends when every pending item is built or waits for the user.

Do step 2 of `cbro` first. If the run already has a record in memory or a fallback file, resume as in step 3. Otherwise follow the steps below in order.

## 1. Read the whole list

- Read every item before you build one: its text, its comments, its links, what it needs and what needs it.
- Check each item against the code and the open work, as step 1 of `cbro-big-feature` says. Mark it already done, in progress elsewhere or pending.
- Put the pending items in build order after their dependencies. Mark which items must ship together, even if you build them at different times.
- If one item is pending, the task is that item and no longer a list. Take it through `cbro` at its size and leave this skill.

## 2. Ask only what matters

Ask a question only when another rule of cbro tells you to ask it, or when it is about one of these:

- how the product should work
- a design the user must sign off
- a choice of architecture
- an item you do not understand

Answer every other question yourself and list your answer in the handover. Never ask whether to continue, whether to start the next item, or whether to do what the task already says. The list is the plan. It needs no second yes.

A question stops only the items that need its answer:

- Collect the questions of all items while you read the list. For an item that adds or changes a screen, design the screen as step 3 of `cbro-big-feature` says. Its sign-off is one of the questions, and only that item waits for it.
- Before the first build, write all questions to the user in one numbered message, your recommended answer first. Do not use the question tool here, because it waits. Write each question on its item's issue too, when the project has an issue tracker.
- An item that needs an answer waits, and so does each item that needs it. Build the others.
- Before each build, read what the user wrote since the last one, in the session and on the issues. An answer makes its items pending again.

## 3. Record the run

A long run lasts longer than the context of one session. The next session must find its state.

- Keep the issue of each item current, as the core rules say.
- Write the run as one record in the project's memory. Number it, name it and close it as step 4 of `cbro-big-feature` says for a plan, and use the same place when the memory is out of reach. Like that plan it is no decision record. It needs no yes from the user.
- Keep the progress table and follow the recovery rules in step 4 of `cbro-big-feature`. Use one row per item in build order. Include its group, demo and decisions you made alone. Record the questions of step 2 and their answers, and every server the run created.

## 4. Build one item at a time

You coordinate. You write no code.

- Take the first pending item in build order.
- Start a fresh agent for it, in its own worktree on its own branch, with a brief as step 5 of `cbro-big-feature` says. In that brief the list is the approved plan, and the steps are the item's text and the answers that touch it. The agent also returns the item's demo, or the reason it has none.
- Base an item on unmerged work only when it needs that work. Name the dependency in the pull request. Keep independent changes on separate branches even when they edit the same file.
- If the group is incomplete, record partial results, mark the item awaiting joint proof and take the next pending item. Build the remaining items without waiting for acceptance.
- Once the group is built, combine its branches in a separate worktree per repo. For an independent item, use its own branch. Prove each item on the group as in step 6 of `cbro` before accepting it. Review each as in step 7 of `cbro`, without a full run per item. Send proven findings back to their authors. Bring fixes together, repeat affected proof and run the full checks once on the final group.
- Follow the pull request rule in step 7 of `cbro-big-feature`. Include each item's demo and record its actual pull request on its row.
- Then take the next item. Do not wait for the merge.

If you cannot start another agent, build each item yourself on its own branch, and say in the handover that the review was not independent.

## 5. Do not stop while an item can be built

- An item that is built is not the end of the task. Do not end your turn while a pending item is left.
- A question that comes up during a build makes its item wait, as step 2 says. So does an item you cannot prove. Write the reason in the record and on its issue.
- When the user approves an item during the run, merge its pull request as step 6 says, and go on.

## 6. Hand over

When no pending item is left, the run ends.

- Report as step 8 of `cbro` says. Add one table for all items, in the order to merge them: the item, its issue, its pull request, its demo and its state. A waiting item shows what it waits for.
- Ask the questions that still have no answer in one round with the question tool, as step 3 of `cbro` says. An answer makes its items pending again, and the run goes on at step 4.
- List each group together in merge order. Merge only after the user approves the whole group and all earlier pull requests have merged.
- Clean up as step 8 of `cbro-big-feature` says.
