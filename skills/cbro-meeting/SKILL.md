---
name: cbro-meeting
description: "Plans the work that a meeting agreed: read the meeting, pick its topic, split the topic into tasks or phases, ask what matters in one round and file one issue per task. Use when a task starts from a meeting, given as a link, a recording, a transcript or notes, when a task names something a client or the team agreed, and when the user types /cbro-meeting."
---

# cbro-meeting

This skill plans the work that starts from a meeting. It ends with one issue per task, each one ready for a build. The screens and the technical plan come later, in the build.

Do step 2 of `cbro` first, then follow the steps below in order.

## 1. Read the meeting

- Read the meeting before you ask anything about the product. Never ask what the meeting settled.
- If the task gives no link and no file, search the meeting notes that the session can reach, by topic and by date. Ask for the link only when the search finds nothing.
- Read the transcript. A summary leaves lines out and gets some wrong. If you can reach only the summary, say so in your first reply, mark each task "from the summary" and go on.

## 2. Pick the topic

- List the topics of the meeting, one line each.
- If the task names its topic, plan that topic.
- If the meeting holds several topics and the task names none, ask the user which to focus on. Plan only what the user picks.

## 3. Split the topic into tasks

- A task is a part of the topic that the person who uses it can see working. It ends with its own demo.
- A part that cannot be shown alone is too small. Join it to the task it serves. A split by repo or by layer, such as backend and frontend, belongs to the build.
- Quote, for each task, the line of the meeting that agreed it. A task with no line behind it is your reading of the meeting. Mark it so.
- Check each task against the code, the open work and the issue tracker, as step 1 of `cbro-big-feature` says. Mark it already done, in progress elsewhere or pending.
- If the topic is a long feature, group its tasks in phases, in the order to build them. Each phase ends with something its user can use.

## 4. Ask what matters, once

Ask as step 3 of `cbro` says, in one round.

- Start with the scope, wherever the meeting left it open: which tasks are built now and which wait. With phases, recommend the first phase.
- Then ask how the product should work, wherever the meeting left it open, and what you do not understand.
- Decide everything else yourself and list it in the report. Never ask for a yes on the tasks.

## 5. File the tasks

File the tasks in the project's issue tracker without asking first.

- One issue per pending task. A task that waits gets its issue too, in the backlog.
- If an issue already covers a task, update it. Never file a second one.
- File a phase as the group the issue tracker has for it, such as a milestone. If it has none, start the title of each issue with its phase.
- With `Issues: none`, write the tasks as one record in the project's memory, which step 9 of `cbro` names. It is a plan, not a decision record. Edit it while the work runs.

Each issue holds:

- what changes, and who uses it
- the line of the meeting, quoted, and the link to the meeting
- the answers of step 4 that touch it
- what is out
- the demo that will show it working

## 6. Hand the tasks to the build

- Show one table: the task, its phase, its state and its issue.
- If the user asked only for the plan, stop here.
- In every other case go on without asking. Go back to step 1 of `cbro` with the pending tasks to build now. They are planned work, no longer raw input. One task is sized by what it changes. Several tasks are a list of planned items. The list is one big task, unless step 1 of `cbro` sends a list to another skill.
