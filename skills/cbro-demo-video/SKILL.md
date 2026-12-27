---
name: cbro-demo-video
description: "Record a full-screen clip for the user to validate a UI change, or a narrated walkthrough for clients, stakeholders and other viewers. Use for visible UI changes of any size, requests for a video demo, screen recording, tutorial or product tour, and /cbro-demo-video."
---

# cbro-demo-video

Choose the format by audience. Default to the user's own check for a handover, a job in a larger build or "show me what changed". Use the external walkthrough when the user wants to show other people how the product works. A client named on the issue alone does not change the audience. Make both versions only when asked.

## Before recording

- Use the project's feature map when available. Run the actual build locally with disposable data. Reset the data for each take. Keep personal data, credentials and unrelated windows out of view.
- Verify the expected result and any side effects in the running app. If a save matters, reopen the record. Report a bug you encounter. Never edit it out to imply success.
- Capture the real interface as it runs. Leave the app's styles, layout and controls intact. Show the pointer throughout a desktop interaction, including in a headless capture. On touch screens, show taps.
- Give each take its own working folder. Use the live app and the times of the actions to plan the cuts. Do not review your own demo, play it back or extract frames to judge it.

## For the user's own check

Make a short, silent recording of the change. Skip narration, titles, music and questions about presentation.

1. Capture just the app window or browser viewport. Set both capture and export to its dimensions. Check the bounds against the live window before recording. The whole screen fills the frame edge to edge throughout. A 390 by 844 phone viewport gets a 390 by 844 portrait video. Never shrink it into a landscape canvas, decorative frame or inset. Keep all controls visible without cropping or stretching.
2. Finish setup and sign-in off camera unless they are the change. Start moving to the first target as recording begins. On touch screens, start just before the first tap. Show each action and its visible effect.
3. Set the pace with deliberate pointer movement, short scrolls and readable typing. Let each change register as you move to the next target. A brief label usually needs half a second to a second. Stop as soon as the last result is readable. Add no fixed pauses at the beginning or end, and never wiggle the pointer to fill time.
4. Pause capture during unrelated waits or mark their start and end as you drive the app and cut those spans at export. Remove retries, loading gaps and idle tails. Keep actions at natural speed. Preserve waits when timing or loading is what the user is checking.

For example, start with an edited note, move to Save and click. Show the confirmation, reopen the note and finish on the saved text. Skip a long reload between the click and the result unless the reload is under test.

## For clients, stakeholders and other viewers

Follow [the external walkthrough](references/external.md) before recording. Choose the language with the user, prepare one narration clip per scene and time the actions to the voice. This version explains the viewer's task and why the result matters. When several jobs contribute to one walkthrough, the coordinator asks the setup questions once and records the combined build.

## Deliver

Save the final MP4 outside scratch space, under `.cbro/artifacts/` when the project uses it. Give the user a playable attachment or link and say what the demo shows. Keep the test results separate. A request for a client video does not authorize sending it to the client.

If recording is blocked, say why and provide screenshots of the action and result when possible. State what you could not verify.
