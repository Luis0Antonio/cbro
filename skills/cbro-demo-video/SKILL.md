---
name: cbro-demo-video
description: "Record a full-screen clip with local narration for the user to validate a UI change, or a longer walkthrough for clients, stakeholders and other viewers. Use for visible UI changes of any size, requests for a video demo, screen recording, tutorial or product tour, and /cbro-demo-video."
---

# cbro-demo-video

Choose the format by audience. Default to the user's own check for a handover, a job in a larger build or "show me what changed". Use the external walkthrough when the user wants to show other people how the product works. A client named on the issue alone does not change the audience. Make both versions only when asked.

## Before recording

- Use the project's feature map when available. Run the actual build locally with disposable data. Reset the data for each take. Keep personal data, credentials and unrelated windows out of view.
- Verify the expected result and any side effects in the running app. If a save matters, reopen the record. Report a bug you encounter. Never edit it out to imply success.
- Capture the real interface as it runs. Leave the app's styles, layout and controls intact. Show the pointer throughout a desktop interaction, including in a headless capture. On touch screens, show taps.
- Give each take its own working folder. Use the live app and the times of the actions to plan the cuts. Do not review your own demo, play it back or extract frames to judge it.

## For the user's own check

Make a short recording of the change, always narrated by a speech model that runs on this machine. Skip titles, music and questions about presentation, apart from the language below.

### Language and voice

- Use the language the user names for this clip, or else `Demo language:` in the project's `AGENTS.md`. If neither exists, ask once, in a small task too, with the language of the app's interface first. Save the answer there, as in `Demo language: Spanish`.
- Ask before the first recording. If you cannot ask, or the answer must not hold up a long task, narrate in the interface's language for now and leave the line out. A job tells its coordinator, who asks. If the answer is another language, narrate those clips again.
- On a Mac, always use the built-in `say` command. List the voices with `say -v '?'`, choose one in that language and save each sentence with `say -v <voice> -o <id>.aiff "<sentence>"`. If the language has no voice, ask the user to download one in the system settings.
- On Linux, use Piper. The program lives in `~/.cbro/piper-tts` and the voices in `~/.cbro/voices`, shared by every agent and project. Use a voice already there in that language. Download only what is missing:

```bash
uv venv --python 3.12 ~/.cbro/piper-tts && uv pip install --python ~/.cbro/piper-tts piper-tts
~/.cbro/piper-tts/bin/python -m piper.download_voices <voice> --data-dir ~/.cbro/voices
~/.cbro/piper-tts/bin/python -m piper -m <voice> --data-dir ~/.cbro/voices -f <id>.wav -- "<sentence>"
```

- `download_voices` without a voice lists them all. If Piper fails or lacks the language, use another local model and keep it in `~/.cbro` too.
- Never send the text to a hosted service. If no local voice works, share the clip without audio, call the demo incomplete and say what you tried and why it failed.

### Record and narrate

1. Write one short sentence per action that says what happens and what to check. Generate the audio and measure each sentence.
2. Capture just the app window or browser viewport. Set both capture and export to its dimensions. Check the bounds against the live window before recording. The whole screen fills the frame edge to edge throughout. A 390 by 844 phone viewport gets a 390 by 844 portrait video. Never shrink it into a landscape canvas, decorative frame or inset. Keep all controls visible without cropping or stretching.
3. Finish setup and sign-in off camera unless they are the change. Start moving to the first target as recording begins. On touch screens, start just before the first tap. Show each action and its visible effect. Keep each result in view until its sentence ends. Log the time of each action.
4. Set the pace with deliberate pointer movement, short scrolls and readable typing. Let each change register as you move to the next target. A brief label usually needs half a second to a second. Stop as soon as the last result is readable and its narration ends. Add no other pauses at the beginning or end, and never wiggle the pointer to fill time.
5. Pause capture during unrelated waits or mark their start and end as you drive the app and cut those spans at export. Remove retries, loading gaps and idle tails. Keep actions at natural speed. Preserve waits when timing or loading is what the user is checking.
6. At export, start each sentence with its action, at its time after the cuts. Sentences never overlap. Check that the MP4 has an audio track that is not silent.

For example, start with an edited note, move to Save and click. Show the confirmation, reopen the note and finish on the saved text. Skip a long reload between the click and the result unless the reload is under test.

## For clients, stakeholders and other viewers

Follow [the external walkthrough](references/external.md). Ask the user to choose the language and voice provider before generating any audio. Use that provider for the sample and every scene. Time the actions to the voice. When several jobs contribute to one walkthrough, the coordinator asks once and records the combined build.

## Deliver

Save the final MP4 outside scratch space, under `.cbro/artifacts/` when the project uses it. Give the user a playable attachment or link and say what the demo shows. Keep the test results separate. A request for a client video does not authorize sending it to the client.

If recording is blocked, say why and provide screenshots of the action and result when possible. State what you could not verify.
