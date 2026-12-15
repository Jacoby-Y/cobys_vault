---
name: save
description: Save the Roblox place and bring the game notes up to date. Use when the user types /save or says "save", "I'm done for today", "wrap up", or "stopping here".
---

# Save

1. **Save the place** in Studio (`save_place`). If it fails, tell them to press Ctrl+S (Cmd+S on Mac) in Studio.
2. **Catch the notes up** on everything done since the last save:
   - `My Game/To-Do.md`: finished items moved to "Done", new ideas added.
   - `My Game/What's Built.md`: one entry per new working feature (what it does, where it lives in Studio).
   - `My Game/Decisions.md`: any real choices made.
   - `My Game/Bugs.md`: anything still broken goes under "Open".
3. **Tell them** in a few lines: ✅ saved, what got done this session, and what's first on the list next time ("Next time, type `/next` to build: ...").
