---
name: fix
description: Find and fix a bug in the user's Roblox game. Use when the user types /fix or says something is broken, not working, glitching, erroring, or "doesn't do anything".
---

# Fix

1. **Understand it.** If they haven't said, ask: what did you do, what did you expect, what happened instead? Keep it to one short question.
2. **Check the notes.** `My Game/What's Built.md` (where the related scripts live) and `My Game/Bugs.md` (has this happened before?).
3. **Reproduce it.** Start play mode, read `get_console_output`, and use `screen_capture` or `character_navigation` if you need to see it happen. Stop play mode.
4. **Find the cause.** Read the related scripts. Check `get_best_practices` if the bug might be an outdated API.
5. **Fix it** with the smallest change that solves it. Don't rewrite things that work.
6. **Test again** the same way. Make sure the error is gone and nothing else broke.
7. **Save** the place.
8. **Log it** under "Fixed" in `My Game/Bugs.md`: what happened, cause, fix, date.
9. **Tell them** in plain words what was wrong and what you changed, in 1-3 lines. If it's a common beginner trap, add one sentence on how to spot it next time.

If you can't reproduce it, say so, log it under "Open" in `Bugs.md`, and ask for one specific detail that would help.
