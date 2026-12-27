---
name: cbro-features
description: Creates the project's feature map in .cbro/features/. It says how to launch, doctor, drive and clean up the app, and has one file per user-facing feature with the steps that prove it works. Use when the cbro skill sends you here because a project has no .cbro/features/README.md, and when the user types /cbro-features.
---

# cbro-features

The feature map tells an agent how to start the real app, drive each feature the way a user does and capture proof. That agent reads it cold, in the middle of a task, and has never seen the app. Write for that reader.

The map lives in the project at `.cbro/features/`: a `README.md` and one file per feature. It is committed, so every clone and every worktree has it. Proof goes in `.cbro/artifacts/`. When the map can launch the app, add that folder to the project's `.gitignore`.

The map runs the app on local, disposable data only. If the only database, queue or account the app can reach is shared or in production, stop and ask the user before any launch.

## 1. Interview the repo, not the user

Answer these from the code. Ask the user only what you cannot see, in one round.

- Entry. What does a user touch: a web UI, a CLI or TUI, a desktop app, an API, a mobile app or a library? A repo can have several. Pick the main one and note the rest.
- Run. How does the app start locally? Prefer the repo's own dev command from its package scripts, Makefile or README. Note ports, environment variables, seed data and sign-in.
- Drive. How can an agent use it from a script? Look for the repo's own harnesses first: browser test specs, expect scripts, terminal helpers, endpoints a script can call, a debug port. Only then pick a generic recipe: a browser driven over its debugging protocol for a web or desktop app, a terminal multiplexer or a pseudo-terminal for a command-line or terminal app, plain HTTP for a service.
- Observe. Can you record the running UI? Which screenshots, terminal transcripts, response bodies, logs, exit codes or stored values show the result?
- Isolate. Can two instances run side by side, each with its own ports, data folder and profile? If not, the map says so. Refusing to drive a shared instance twice is better than breaking the user's session.

If the repo has nothing a user runs, such as a set of rules or documents, write only `.cbro/features/README.md` with one sentence that says so, and go to step 5. The map then exists, and no later task tries to create it again.

If the checkout does not build or start as it is, write in the Launch section exactly what fails, tell the user and go to step 5. Do not fix product code here. Once the app starts, the `cbro-features-upkeep` skill finishes the map. A map written against a broken checkout teaches wrong steps. When a missing file that no feature uses blocks startup, such as a static folder the API never serves or a sample config, the map may create it. Mark it as verification setup and remove it in Cleanup.

## 2. Write the README

`.cbro/features/README.md` has these sections. Each holds what the interview found, with no placeholder left.

- Launch. The exact command that starts the app for verification, and how to tell it is ready, such as a log line or a prompt. Launch reaches a usable state from an empty data folder, with migrations and seed data. Ready means usable, not only that a process answers. A database health check can pass while its init scripts still run. Include teardown. A short-lived command-line or terminal app has no server to keep alive. Build the binary or install the dependencies once, then start each drive in its own session.
- Doctor. One read-only check that says whether this instance is worth driving: the process is up, the build is the right one, the port belongs to this run and the sign-in works. An agent runs it first, and again whenever something looks wrong.
- Drive. The harness recipe, with real selectors and commands from this repo. Prefer stable handles, such as ARIA labels, data attributes, prompt strings and route paths, over coordinates and tab order.
- Evidence. What to capture for a proof, and its path in `.cbro/artifacts/`. Drive the real user path, never internal setters or test-only endpoints. Capture the action and the state after it, not only the last screen. Check side effects, such as files written, rows inserted or messages sent, next to what is visible. Use mocks only where a production boundary already isolates the outside system. When the safe path is a dry run or a test mode, watch the files, the network and the git refs to see what it skips. Some dry runs still use the network or open a browser.
  - For a UI, give the steps to record a short video for visual changes. Start before the action and stop once the result is visible. Check that the recording shows both. Play it back or extract and inspect frames from before, during and after the action. If recording is unavailable, give the reason and the steps to capture screenshots instead.
- Cleanup. How to stop what the run started. Stop only what you started, never a process by its name. Cleanup removes instances and scratch data, never proof.
- Helpers. Each script the map ships sits in `.cbro/features/`, is executable and has its command in the README. A helper the reader must work out from its code is not a helper.
- Features. The index, with one line per feature file.

The README in `references/feature-map-example/` shows only the conventions and the index. Yours has all the sections above.

## 3. Seed the feature files

Write one file per user-facing feature. Start with the 3 to 5 most used, found in routes, commands, menus or docs. Follow the feature files in [`references/feature-map-example/`](references/feature-map-example/). Each file says, from the user's side, what the feature is, how to reach it, how to drive it with the harness and which visible end state proves it works. Its four H2 headings are `Sub-features`, `How to get to it (user POV)`, `Driving it with <harness>` and `Gotchas`.

If the seed data lacks something a journey needs, the journey reports a failure, and the reason goes in that feature's `Gotchas`. Never weaken a journey to make it pass. A proof that drives one entry point is incomplete when the map lists others.

## 4. Prove the map

Follow the README once from start to end: launch, doctor, drive one mapped feature, capture its proof and clean up. One feature is enough, because later runs cover the rest. After cleanup, check that the proof is still in `.cbro/artifacts/`. A cleanup that deletes the proof fails this step.

Fix what fails, and run the cleanup after every failed try, so that no try leaves a process or a port behind. A map that never ran is a draft. If you proved it somewhere that stands in for the real target, such as a container in place of a fresh machine, list each setup step the stand-in did that the target will not do. Those steps stay "not verified" until a run on the real target covers them.

## 5. Hand over

When the `cbro` skill sent you here, go back to its step 2 and go on with the task. The map ships with the task's change. In a big or long task, commit the map on its own branch, open its pull request first and start every worktree of the task from that branch. When the user asked only for the map, report as step 8 of `cbro` says. When the map no longer matches the app, the `cbro-features-upkeep` skill corrects it.
