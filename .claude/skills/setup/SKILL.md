---
name: setup
description: First-time setup for a new Roblox game. Use when the user types /setup, says "set me up", "get started", "I'm new", or when My Game/Game Idea.md is still the blank template.
---

# Setup

Goal: in about 5 minutes, the user has a filled-in game idea, a short to-do list, and a working Studio connection. Keep it friendly and quick.

## 1. Check Roblox Studio is connected
- Try `list_roblox_studios`. If it works and a place is open, say "✅ Studio is connected" and move on.
- If the Roblox Studio tools aren't available, walk them through the "Connect Roblox Studio" steps in `README.md`, one step at a time, waiting for "done" between steps. Then ask them to start a new chat in this folder so the tools load.
- If Studio is connected but no place is open, ask them to open one (File → New → Baseplate is a fine start).

## 2. Ask for their idea
Ask: "Do you already have a game idea? Tell me about it, even if it's just a few words. No idea yet? That's fine, I'll help you come up with one."
- **They have an idea** → go to step 3.
- **No idea, or unsure** → brainstorm (step 2b).

## 2b. Brainstorm (only if they have no idea)
Keep it fun and quick, one question at a time:
1. "What Roblox games (or other games) do you like playing?"
2. "What do you like in them most?" (collecting stuff, fighting, building, racing, scaring friends, getting rich...)
3. "Pick a theme you think is cool." Offer a few: space, ocean, candy, monsters, ninjas, pets, cooking, zombies.

Then pitch **3 small, original ideas** that mix their answers. Each one is a catchy name plus one sentence on what the player does. Make them different from each other (e.g. one collecting, one obstacle course, one survival). Keep each small enough to build a first version in a few sessions. Never pitch a copy of an existing game.

Let them pick one, mix two, or change anything. If none click, ask what felt off and pitch 3 more. Once they pick, go to step 3 with that idea, and fill in any answers you already know instead of asking again.

## 3. Interview (one question at a time)
Ask these one by one, in casual language. Accept short answers. Offer 2-3 example answers if they seem stuck. Skip any question their idea already answers.
1. What's your game about, in one sentence?
2. What does the player do most of the time? (collect, fight, build, race, explore, survive...)
3. What makes them keep playing? (levels, coins to spend, unlocking areas, beating friends...)
4. What's the vibe? (cartoony, spooky, realistic, cozy...)
5. Any games that inspire it?

If the idea is enormous, gently say: "Let's start with the smallest version that's fun, and grow it from there." For a big game (RPG, MMO, lots of systems), also mention that you'll set up a code structure that can grow (`My Game/Architecture.md`), and later offer to keep the code as files on disk (see "Growing into a big game" in `CLAUDE.md`).

## 4. Fill in the notes
- Rewrite `My Game/Game Idea.md` with their answers, in their words. Remove the "Blank template" line.
- Fill "First playable version" with the 3-5 smallest pieces that make the core loop fun.
- Replace `My Game/To-Do.md` "Now" with those pieces as checkboxes (smallest and most visible first; usually the map or main object comes first). Put bigger ideas under "Later".
- Add a `Decisions.md` entry if they made a real game-wide choice (e.g. "single-player first, multiplayer later").
- Write the vibe into `My Game/Style Guide.md` as a one-line art direction. The quality skills fill in the rest the first time they're used.

## 5. Finish
Show the "Now" list and say: "Type `/next` and I'll build the first one in Studio." Don't build anything yet unless they ask.
