---
name: cbro-features-upkeep
description: Checks the feature map in .cbro/features/ against the app. One read-only agent per feature reads the source, one live session drives every feature, and at most one pull request ships the proven corrections. Use when the user asks to audit the map, and when the user types /cbro-features-upkeep. A single wrong line found during a task is fixed in that task instead.
---

# cbro-features-upkeep

A feature map goes stale as soon as the app changes. This skill corrects the map that the `cbro-features` skill wrote. Rigor is per feature, not per sentence. Read every feature file against the source and drive every feature live, without proving each bullet.

## Outcomes

Pick one and say which.

- Clean. Every feature got source and live coverage, and nothing needs to ship. No branch, no pull request.
- Changed. One pull request ships proven corrections to the map, its helpers or its text.
- Blocked. Coverage could not finish, or a proven fix could not ship safely. Say exactly what blocked it.

## Edit scope

Edit only `.cbro/features/`: the README, the feature files and the helpers. Never edit product code in this pass. When the app no longer does what the map says, it is map drift or a product regression. Fix map drift in the map. Report a regression to the user, and never rewrite the map to hide it.

## Pass

1. Find the map. Read `.cbro/features/README.md`. If it is missing, stop and load the `cbro-features` skill instead.
2. Index. List the files next to the README. Fix missing, extra, duplicate and dead entries in its index.
3. Source pass. Start one read-only agent per feature file, all at the same time. Each explains from the source how its feature works for the user, flags likely drift with the file and line, and returns one recipe to verify it live. These agents never drive the app and never edit files. Each returns a summary of the feature, its source entry points, likely drift or none, and one recipe. If you cannot start agents, read the source yourself, one feature at a time, and say so in the report.
4. Reconcile. Every feature file has a summary back. Merge recipes that overlap into as few app states as you can. Spot-check the drift the agents cited, and do not prove clean claims again. Look through recent commits for user-facing features the map lacks. Call a feature missing only with a source path.
5. Live pass. Run it even when the source looks clean. You alone drive the app, as the README's Launch section says: one long-lived instance driven in order for servers and UIs, or a fresh isolated session per drive for a short-lived command-line app. Drive every feature at least once. Keep these three rules for the whole pass, whatever fails:
   - Never drive an instance that did something surprising since its last Doctor run. Run Doctor before the first drive, on each fresh session where sessions are the unit, and after any failed drive. Where Doctor cannot see the failure, such as a stuck UI on a healthy process, reset to a known state or relaunch.
   - Proof captured so far survives every cleanup. Check it in `.cbro/artifacts/`. Never assume it is there.
   - Nothing a drive started outlives its use. Clean up what a failed try left, whether its session is stuck, finished or shared. On a shared instance, clean what the try left and leave the instance.

   A Doctor failure caused by map drift is drift. Fix it within the edit scope and try once more, restarting only what the fix changed, before you call the pass blocked. A feature you cannot reach counts as unreachable only with the exact prerequisite, such as a sign-in, a plan, an operating system or an outside state, and the route you tried. If the map leaves that prerequisite out, that is drift. Drive each helper fix live again before it ships. Tear down after the last drive of the pass, re-proofs included, and keep the proof.
6. Sort. A wrong or missing description from the user's side is map drift, so fix it. Working behaviour the harness cannot drive is a harness gap, so fix it with the helper rules of the `cbro-features` skill. App behaviour that is broken is a product gap. Report it to the user and keep it out of this pull request.
7. Ship or stop. For changed, reread every changed file, then open one pull request of proven corrections, following the project's rules for branches and commits. For clean or blocked, open none, and report the outcome and the coverage.

Keep short notes of the pass in a scratch folder: the features covered, the unreachable prerequisites, the confirmed drift and the outcome. Do not commit them.
