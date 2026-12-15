---
name: fix
description: Find and fix a bug in the user's Roblox game. Use when the user types /fix or says something is broken, not working, glitching, erroring, or "doesn't do anything".
---

# Fix

1. **Understand it.** If they haven't said, ask: what did you do, what did you expect, what happened instead? Keep it to one short question.
2. **Check the notes.** Find the related system in the `My Game/What's Built.md` index and read only its note in `My Game/Systems/` (where its scripts live, its rules). Check `My Game/Bugs.md` (has this happened before?). If a fix will take more than one step, track it in `My Game/Current.md`.
3. **Look for it without playing.** Use their description, `get_console_output` (errors from their last play session are often still there), and edit-mode `screen_capture` if it's visual. Don't start play mode on your own (see "No playtesting unless asked" in `CLAUDE.md`). If you truly can't find it without playing, ask: "Want me to playtest to reproduce it, or can you play it and tell me what the Output window says?"
4. **Find the cause.** Read the related scripts. Check `get_best_practices` if the bug might be an outdated API.
5. **Fix it** with the smallest change that solves it. Don't rewrite things that work.
6. **Double-check the fix.** Re-read the changed code and anything that calls it, and read `get_console_output` again. Make sure nothing else broke.
7. **Clean up, save, and ask.** Remove any debug prints or test parts you added, then save the place. Tell them what to try to confirm the fix, and ask whether you should playtest it or they will. End your turn there; finish steps 8-9 once it's confirmed fixed.
8. **Update the notes.** Remove it from "Open" in `Bugs.md` if it was there. Only if it's a trap likely to come back, add it under "Traps to remember". If the fix changed how the system works, rewrite its system note to match. If you used `Current.md`, reset it.
9. **Tell them** in plain words what was wrong and what you changed, in 1-3 lines. If it's a common beginner trap, add one sentence on how to spot it next time.

If you can't reproduce it, say so, log it under "Open" in `Bugs.md`, and ask for one specific detail that would help.
