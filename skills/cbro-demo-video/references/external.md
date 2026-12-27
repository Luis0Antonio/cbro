# External walkthrough

Produce one narrated MP4. The voice sets the length of each scene. At every moment the viewer sees a useful action or hears an explanation of what is on screen. A still screen works while the voice explains it.

## Language and voice

Ask which language to use for each new walkthrough, even if the app suggests one. Use the question tool with the likely choice first. Use the answer for the narration, browser locale, labels, voice and subtitles.

Prefer the speech service that uses `FISH_API_KEY`. Check for an existing key without printing it. If it is missing, ask once through a secret prompt for an optional key delivered as a file. Never ask for a key in chat or store it in the project or memory. If no secret prompt is available, use the fallback below. These are the only setup questions.

## Prepare the scene

- Prefer the local production build. Reset the disposable data before each rehearsal and take. Use the size the product was designed for, such as 1440 by 900 on desktop or a phone viewport on mobile.
- Visit each screen in each role before recording. Use the live screen and its accessibility tree to get exact controls and names. Note the visible state that proves each action worked.
- Keep a web cursor visible even across navigation. Draw one if the recorder omits it. Move it to the control before acting and show a brief click ripple. On a phone show only the tap. A short role or screen label can sit in a free corner. Leave it out if it covers a control. Never restyle the product, zoom it or substitute stills for a working screen.
- Only a product without its own screen can use a mock client. Recreate the interface where the viewer encounters it, based on a real example. Populate it with actual responses from the product to the same inputs, live or saved. Never invent a reply. Identify every simulated screen at handover.

## Write and time the narration

1. Order the scenes by the viewer's task, one role at a time. Aim for two to four minutes unless the user requested another length. Give each scene an ID and write its text in `narration.json` before scripting the actions.
2. Use one idea on one screen per scene. In one or two spoken sentences, explain what happens and why it matters. Describe only what the app does. Write abbreviations as they sound in the chosen language. Plan for 6 to 13 seconds per scene at roughly 15 characters per second.
3. List available voices for that language and choose a clear, generic explainer voice. Avoid imitations of real people or characters. Generate the first scene and share the sample with the user while continuing. Save each clip as `audio/<id>.mp3`. Measure each clip and write its duration in seconds by ID in `durations.json`. Regenerate only changed lines.
4. If the preferred service reports a model or account error, check the model available to that account and retry once after a minute. If the user declines, no key is available or the retry fails, use an authorized or local speech engine. If none is available, show the narration as subtitles. Allow 0.07 seconds per character with a minimum of 2.5 seconds per scene. Tell the user which fallback you used.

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

Give the user the MP4 first. Include its duration, language, voice or subtitle fallback, simulated screens, unverified claims and any changes to the demo data.
