# cbro

cbro tells a coding agent how to work: size the task, look things up, ask the few questions that matter, build the smallest correct change, prove it and stop for approval. It works in any project and with any technology, because it knows nothing about either.

It supports Claude Code, Codex and pi.

## How it starts

After the install there is nothing to start. Every session of the three agents reads the core rules, in every project. The agent sizes each task and loads the `cbro` skill by itself when the task is normal or big. For a big task, and for a task that starts from raw input such as meeting notes, the `cbro` skill sends the agent on to the `cbro-big-feature` skill. A task that starts from a meeting goes through the `cbro-meeting` skill first, which plans it as one issue per task. For a list of planned items, such as a whole project in the issue tracker, the `cbro` skill sends the agent to the `cbro-long-task` skill. The agent loads the `cbro-code` skill before it writes code, in a task of any size. In a normal or big task, the `cbro` skill sends the agent to the `cbro-features` skill when the project has no feature map yet.

To force a skill, type its name: `/cbro` in Claude Code, `$cbro` in Codex or `/skill:cbro` in pi.

## How agents prove a change works

Each agent runs the relevant checks and tries its change as a user would. For example, after changing how a note is saved, the agent saves a note, reopens it and checks the contents. When several agents build parts of a change, the coordinator also tests the parts together.

The handover shows what the agent ran, what it expected and what happened. Anything the agent could not check is marked "not verified".

### Video demos

The `cbro-demo-video` skill chooses the format by audience. The agent verifies the result in the running app and leaves the video for you to review.

- **For you.** A visible UI change gets a short clip, narrated on your computer: by the `say` command on a Mac and by Piper on Linux. Piper and its voices stay in `~/.cbro`, so every agent and project reuses one download. The agent asks for the language once per project and saves it in the project's `AGENTS.md` as `Demo language:`. The app fills the frame, including on a phone. The agent cuts idle time and keeps the actions at a calm pace. If no local voice works, it shares the clip without audio and calls the demo incomplete. If it cannot record, it explains why and shares screenshots when possible.
- **For clients or stakeholders.** You choose the language and voice provider before the agent makes a sample. If that provider is unavailable, the agent asks you to choose again. It times each scene to the narration and delivers the MP4 to you.

## What is in this repo

| File | What it is | When the agent reads it |
|---|---|---|
| `core.md` | Fourteen working rules and the writing rules | Every session |
| `skills/cbro/SKILL.md` | The full path of a task, in nine steps | When a task is normal or big |
| `skills/cbro/references/propose-a-skill.md` | How to find, read and install a skill for a technology | When a task needs a skill you do not have |
| `skills/cbro-big-feature/SKILL.md` | The path of a big task, in eight steps: sort the input, grill, design the screens, plan, build with one agent per job, prove, hand over and clean up | When a task is big or starts from raw input |
| `skills/cbro-meeting/SKILL.md` | The planning of work that starts from a meeting, in six steps: read the meeting, pick the topic, split it into tasks, ask what matters once, file one issue per task and hand the tasks to the build | When a task starts from a meeting |
| `skills/cbro-long-task/SKILL.md` | The path of a long task, in six steps: read the whole list, ask only what matters, record the run, build one item at a time, do not stop while an item can be built, and hand over | When a task gives a list of planned items, such as a whole project in the issue tracker |
| `skills/cbro-code/SKILL.md` | How to keep code small, test its behaviour and write it without comments | Before it writes code |
| `skills/cbro-demo-video/SKILL.md` | How to record a full-screen clip with local narration for you or a longer walkthrough for others | For a visible UI change or a video demo request |
| `skills/cbro-demo-video/references/external.md` | How to script, narrate and time a walkthrough | Only for an external audience |
| `skills/cbro-features/SKILL.md` | How to write a project's feature map: launch, check, drive and clean up the app, and one file per feature with the steps that prove it | When a project has no `.cbro/features/README.md` |
| `skills/cbro-features/references/` | Example feature files and the conventions of their index | While it writes a feature map |
| `skills/cbro-features-upkeep/SKILL.md` | How to check a feature map against the app and ship the proven corrections | When the map no longer matches the app |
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
| The plan of a big task and the record of a long task | That same memory tool. Both stay after the merge |
| The feature map of a product | That product's `.cbro/features/`, committed. Its proof goes in `.cbro/artifacts/`, which git ignores |
| Issues | The issue tracker that the product's `AGENTS.md` names in its `Issues:` line: Linear, Notion or none |
| The designs of a product | The Figma file that the product's `AGENTS.md` names in its `Figma:` line |
| Skills for a technology | `~/.agents/skills`, installed after you approve them |

## Credits

The writing rules come from the `unslop` skill of pstack by Lauren Tan. See `THIRD_PARTY.md`.
