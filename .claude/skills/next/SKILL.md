---
name: next
description: Build the next item from the user's Roblox to-do list in Studio, test it, and update the notes. Use when the user types /next or asks "what's next", "keep going", or "build the next thing".
---

# Next

1. **Read the notes.** `My Game/Game Idea.md`, `My Game/To-Do.md`, `My Game/What's Built.md`. If Game Idea is still the template, there's nothing to build yet. Run the setup flow (`.claude/skills/setup/SKILL.md`) instead: ask for their idea, or help them brainstorm one.
2. **Pick** the top unchecked item under "Now". Tell the user in one line what you're about to build. If it's big, split it into smaller to-do items first and build only the first piece.
3. **Check Studio** is connected and the right place is open (`get_studio_state`). If not, help them fix it first.
4. **Get current guidance.** Load the Roblox skills that fit (`list_roblox_skills` → `get_roblox_skill`) and check `get_best_practices` for the APIs you'll use.
5. **Look** at what's already in the place (`search_game_tree`, `script_read`) so you build on it, not over it.
6. **Build** it. Clear names, scripts in the right services, game rules on the server.
7. **Test.** Start play mode, read `get_console_output`, `screen_capture` if visual, stop play mode. Fix any errors and test again.
8. **Save** the place (`save_place`).
9. **Update notes.** Tick the item in `To-Do.md` (move it to "Done"), add an entry to `What's Built.md`, and log any real choices in `Decisions.md`.
10. **Tell them** in 2-3 lines: what you built, how to try it (e.g. "press Play and walk into the yellow block"), and what's next on the list.
