---
name: next
description: Build the next item from the user's Roblox to-do list in Studio, test it, and update the notes. Use when the user types /next or asks "what's next", "keep going", or "build the next thing".
---

# Next

1. **Read the notes** as "What to read" in `CLAUDE.md` describes: `Current.md`, the "Now" part of `To-Do.md`, the `What's Built.md` index, then only the system notes this task touches. If `Game Idea.md` is still the template, there's nothing to build yet. Run the setup flow (`.claude/skills/setup/SKILL.md`) instead.
2. **Pick the task.**
   - If `Current.md` has a task in progress, resume it from its "Next step". Tell the user in one line where you're picking up.
   - Otherwise take the top unchecked item under "Now". If it's big, split it into smaller to-do items first and take only the first piece. Write it into `Current.md` (task, plan, next step) and tell the user in one line what you're about to build.
3. **Check Studio** is connected and the right place is open (`get_studio_state`). If not, help them fix it first.
4. **Get current guidance.** Load the Roblox skills that fit (`list_roblox_skills` → `get_roblox_skill`) and check `get_best_practices` for the APIs you'll use. If it has anything players see or hear, read `My Game/Style Guide.md`, load the matching vault quality skill (`quality-3d-models`, `quality-world`, `quality-ui`, `quality-vfx`, `quality-audio`) and hold the work to its checklist. This is shipping work, not a prototype.
5. **Look** at what's already in the place (`search_game_tree`, `script_read`, or the files if code is on disk) so you build on it, not over it. If a system note disagrees with what's really there, trust what's there and fix the note.
6. **Build** it. If you're adding scripts, remotes or saved data, follow `My Game/Architecture.md`. Clear names, game rules on the server, reuse existing modules and asset kits. List every temporary thing you add (test parts, debug scripts) under "Temporary things" in `Current.md`.
7. **Test.** Start play mode, read `get_console_output`, `screen_capture` if visual, stop play mode. Fix any errors and test again.
8. **Save and checkpoint.** Save the place (`save_place`) and update `Current.md` (see "Checkpoint" in `CLAUDE.md`). Repeat steps 6-8 for each step of a bigger task.
9. **Wrap up** when the task is finished: follow every step of "Wrap-up: done means clean" in `CLAUDE.md`.
10. **Tell them** in 2-3 lines: what you built, how to try it (e.g. "press Play and walk into the yellow block"), and what's next on the list.
