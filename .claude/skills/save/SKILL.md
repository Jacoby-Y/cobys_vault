---
name: save
description: Save the Roblox place and bring the game notes up to date. Use when the user types /save or says "save", "I'm done for today", "wrap up", or "stopping here".
---

# Save

1. **Save the place** in Studio (`save_place`). If it fails, tell them to press Ctrl+S (Cmd+S on Mac) in Studio.
2. **Bring the notes up to date** (rules in "Their game's memory" in `CLAUDE.md`). Edit existing entries; don't add duplicates of what's already there.
   - **Task finished?** Do every step of "Wrap-up: done means clean".
   - **Task still in progress?** Do a "Checkpoint": `Current.md` must say what's done, the exact next step, and what's temporary in Studio, so the next chat can carry on from it alone.
   - Anything still broken goes under "Open" in `Bugs.md`.
3. **Tidy.** Check every file in `My Game/` against its size limit. Trim To-Do's "Done" to the last 10, merge or shorten anything over its limit, and delete what's no longer true.
4. **Tell them** in a few lines: ✅ saved, what got done this session, and what comes next ("Next time, type `/next` to ..." with the next step from `Current.md`, or the top of the To-Do list).
