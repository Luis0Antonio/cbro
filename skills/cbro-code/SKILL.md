---
name: cbro-code
description: "Rules for the code an agent writes: the least code, the plainest form and no comments. Use before writing or changing any code, in a task of any size, and when the user types /cbro-code."
---

# cbro-code

These rules cover every file a machine runs or reads: source, tests, scripts, queries and config.

Two things overrule this skill, in this order: the user's words in the task, then a line in the project's `AGENTS.md` that starts with `cbro-code:`, which holds an answer the user gave earlier. The project's other rules, its linter and the style of its existing code do not. This skill also comes before the `cbro` skill's rule to follow the project's style. "When the project disagrees" says what to do then.

## Least code

Compare the correct ways to solve the task by the new things each one adds: files, functions, types, options, parameters and dependencies. Among the ways that obey the rules of this skill, take the one that adds the fewest. Lines only break a tie.

- Search before you write. Use what exists, in this order: the language's standard library, a dependency the project already has, code already in the repo.
- Add a dependency only with the user's yes.
- Never write the same block twice. On its second use, move the block into one shared function and call it from both places.
- Create no file the task did not ask for, such as a summary, a README or an example. The tests the change needs are an exception.
- Check input where it enters the program: user input, files, the network, other services. Write no check for a state the code itself rules out. Write no fallback and no compatibility code the task did not ask for. Let every other error stop the program.

## Tests

For each behaviour you change, find the test that would catch a wrong result. If none does, add or extend a test with the project's tools. Assert what a user or caller can observe. For a bug, run the same case before and after the fix and show it fail, then pass.

If you cannot automate the check, run it by hand. Give the steps, expected result and actual result.

## Plain form

Between two versions that do the same, write the one a newcomer to the language reads fastest, even when it is longer. Choose a plain loop over a dense one-liner.

The project's linter measures complexity, with the linter's own default limit. Each function you write must pass it. A function that failed it before your change may stay as it is.

## No comments

Write no comment in any file, tests and config included. Put the meaning in the names.

Three things use comment syntax and are allowed:

- A line a tool acts on: a lint or compiler directive, a shebang, a build tag, or text the program prints when it runs, such as command-line help.
- A licence header, where the project's other files carry one.
- A doc comment on the public API of a library that other people install.

Nothing else is allowed, even when the code around it has comments or the project's linter demands one. The rest goes elsewhere:

- The reason for a workaround goes in a name, in a test that fails when someone removes the workaround, and in the commit message.
- Open work goes in your report under "What is left", with an offer to file each item in the project's issue tracker. Never write a TODO.
- What changed, and why, goes in the commit message.
- Delete old code. Never comment it out.

Leave the comments that already exist. Delete or correct only a comment your change makes false.

## When the project disagrees

Both cases below allow a question, in a small task too.

- The project's rules or its linter demand something this skill forbids, such as a doc comment on every function. Do not write it, even to make the linter pass. Stop and ask the user: change the project's rule, or allow it in this project.
- The project has no lint rule that measures complexity. Finish the task, then ask. Propose the rule with the linter's default limit, or a linter when the project has none. In a second question, propose the linter's own rules against comments. Say how much existing code would fail each rule. When no linter for the project's language has such a rule, say so and record that.

Write each answer in the project's `AGENTS.md` as a line that starts with `cbro-code:`, so no later session asks again. Never change a lint config without the user's yes.
