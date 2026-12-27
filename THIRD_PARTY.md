# Third-party text

## The `cbro-demo-video` skill

The user supplied the `demo-video` skill in `SKILL (1).md` and asked to use it for external walkthroughs. The external guide adapts its narration, timing, recording and delivery workflow. It describes the method without the original project examples or tool scripts. The agent checks the live app and timing data and leaves the video for the user to review. The short validation clips follow the user's separate instructions.

## Writing rules in `core.md`

The rules in the "Write" section of `core.md`, from "No trailing -ing phrases" to the end, come from the `unslop` skill of pstack by Lauren Tan.

- Source: https://github.com/cursor/plugins/blob/main/pstack/skills/unslop/SKILL.md
- Commit read: `a19705b`, 4 December 2026
- Changes: the header, the introduction and the rule numbers are removed. The word "harness" is removed from the list of abstract metaphor nouns. The first four rules of the section are cbro's own.

## The `cbro-features` and `cbro-features-upkeep` skills

`skills/cbro-features` comes from the `create-verification-skill` skill of pstack by Lauren Tan, and `skills/cbro-features-upkeep` from its `maintain-verification-skill` skill. `skills/cbro-features/references/feature-map-example/` is pstack's example feature map.

- Sources: https://github.com/cursor/plugins/tree/main/pstack/skills/create-verification-skill and https://github.com/cursor/plugins/blob/main/pstack/skills/maintain-verification-skill/SKILL.md
- Commit read: `c49b37a`, 12 October 2026, for both skills and the example map
- Changes to both skills: the text is rewritten with the writing rules of `core.md`, without em dashes. Tool names such as browser test frameworks are replaced with generic words, because rule 7 of `AGENTS.md` bars product names. The `disable-model-invocation` line is removed, so the agent can load them by itself. The map lives in `.cbro/features/` and the proof in `.cbro/artifacts/`, in place of `.cursor/skills/verify-<app>/`. No project skill is generated: the Launch, Doctor, Drive, Evidence, Cleanup and Helpers sections go in `.cbro/features/README.md`, next to the feature index.
- Changes to `cbro-features`: a repo with nothing a user runs gets a one-sentence README, so the map is not created again. The map runs only on local, disposable data. A checkout that does not start is reported in the README, not fixed. Questions come in one round. The skill hands back to the `cbro` skill, and in a big task the map gets its own branch.
- Changes to `cbro-features-upkeep`: the steps are numbered from 1, not 0. With one map path there is no choice among candidates. The label "verified-unreachable" is "unreachable". Without subagents, the agent reads the source itself and says so. The pull request follows the project's rules for branches and commits.
- The example map uses proof paths under `.cbro/artifacts/` and shows how to record a UI demo.

pstack is under the MIT License:

```
MIT License

Copyright (c) 2026 Lauren Tan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
