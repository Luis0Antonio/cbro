# External walkthrough

Produce one narrated MP4. The voice sets the length of each scene. At every moment the viewer sees a useful action or hears an explanation of what is on screen. A still screen works while the voice explains it.

## Language and voice provider

Ask the following questions in one round with the question tool. Skip any question the user already answered for this walkthrough.

1. "Which language should the walkthrough use?" Put the `Demo language:` of the project's `AGENTS.md` first, or the likely language when that line is missing. The answer covers this walkthrough only and does not change the line. Use the answer for the narration, browser locale, labels, voice and subtitles.
2. "Which voice provider should narrate the walkthrough?" Offer the services for `ELEVENLABS_API_KEY` and `FISH_API_KEY` by name, in that order, then "This machine (local speech)". Show all three choices even when no keys are set. Keep variable names out of the question.

Wait for the user's choice before checking credentials or generating a sample. For "This machine", use an installed voice without asking for a key or sending text to a service. For a hosted voice, use only the selected provider's connection or key. If needed, request the key through a secret prompt with file delivery. Never print a key, ask for it in chat or store it in the project or memory.

On a temporary service error, retry once with the same provider after a minute. If the provider is unavailable or lacks a voice in the chosen language, explain why and ask the user to choose again. Never switch providers automatically.

## Prepare the scene

- Prefer the local production build. Reset the disposable data before each rehearsal and take. Use the size the product was designed for, such as 1440 by 900 on desktop or a phone viewport on mobile.
- Visit each screen in each role before recording. Use the live screen and its accessibility tree to get exact controls and names. Note the visible state that proves each action worked.
- Keep a web cursor visible even across navigation. Draw one if the recorder omits it. Move it to the control before acting and show a brief click ripple. On a phone show only the tap. A short role or screen label can sit in a free corner. Leave it out if it covers a control. Never restyle the product, zoom it or substitute stills for a working screen.
- Only a product without its own screen can use a mock client. Recreate the interface where the viewer encounters it, based on a real example. Populate it with actual responses from the product to the same inputs, live or saved. Never invent a reply. Identify every simulated screen at handover.

## Write and time the narration

1. Order the scenes by the viewer's task, one role at a time. Aim for two to four minutes unless the user requested another length. Give each scene an ID and write its text in `narration.json` before scripting the actions.
2. Use one idea on one screen per scene. In one or two spoken sentences, explain what happens and why it matters. Describe only what the app does. Write abbreviations as they sound in the chosen language. Plan for 6 to 13 seconds per scene at roughly 15 characters per second.
3. List the chosen provider's voices in that language. Choose a clear, generic explainer voice and use it throughout. Avoid imitations of real people or characters. Generate the first scene and share the sample with the user while continuing. Save each clip as `audio/<id>.mp3`. Measure each clip and write its duration in seconds by ID in `durations.json`. Regenerate only changed lines.
4. Use subtitles in place of speech only if the user requests them. Allow 0.07 seconds per character with a minimum of 2.5 seconds per scene.

## Rehearse without recording

Drive the real interface with the project's tools. For each scene log its ID, start time and elapsed action time. Start the action with its narration. Leave the result in view for the rest of the clip. Include slow navigation or sign-in while the voice introduces the next task. Do not add silent padding.

- Wait for the next visible control instead of a quiet network. Keep the interaction in the captured window. For a download with no visible result, point to the control and explain the file.
- Start a fresh session on role changes so the previous user's data cannot appear. Restore the pointer and any labels after navigation.
- Check the live state against each spoken claim, including the cursor on web screens. Resolve failed actions and missing controls. If actions run longer than the narration, shorten the sequence, split the scene or rewrite the line and time it again. Repeat the dry run until each scene fits.

## Record and assemble

Reset the data. Record the rehearsed path in a new folder. Write actual scene starts to `timeline.json` using the recorder's time base. If the driver has a separate clock, use a shared start cue, log its time on both clocks and trim it from the export. Subtract the cue time from every scene start. Align each narration clip to its scene's actual start so a small delay does not accumulate across scenes.

For example, if the first clip lasts 7.25 seconds and the save takes 5.85 seconds, keep the saved result in view for the remaining 1.40 seconds of speech. If the next scene starts at 7.253 seconds, place its audio at 7,253 milliseconds. Do not start it when the save finishes.

Use the timing log to catch gaps or overlaps during capture. Keep speech starts within 0.2 seconds of their scenes. Remove silent waits where nothing changes. Keep time to read subtitles when they replace speech. Check the running app, timing data and encoder status. Leave the finished video for the user to review.

Export at the captured size as a web-playable MP4, using H.264 at 30 frames per second and AAC at 48 kHz for speech. Aim for integrated loudness of -16 LUFS and true peaks below -1 dB. Keep narration audible through the final word.

Give the user the MP4 first. Include its duration, language, provider and voice or requested subtitles, simulated screens, unverified claims and any changes to the demo data.
