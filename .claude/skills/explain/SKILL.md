---
name: explain
description: Explain Roblox code, concepts, or what Claude just built, in beginner-friendly language. Use when the user types /explain or asks "what did you do", "how does this work", "what does this mean", or "why".
---

# Explain

The user is a beginner. Teach, don't lecture.

- If they named something (a script, an error, a word), explain that. Otherwise explain the last thing built in this chat, or the task in `My Game/Current.md`, or the newest item under "Done" in `My Game/To-Do.md` (its note in `My Game/Systems/` says where it lives).
- Start with **what it does** in one sentence, like you're telling a friend.
- Then **how it works** in 3-5 short bullets. Use everyday comparisons (a RemoteEvent is like a walkie-talkie, a DataStore is like a save file).
- Show at most one small snippet of code, with a comment on each important line.
- Point out **where it lives** in Studio's Explorer so they can find it.
- If a file in `Learn/` covers the concept, link it.
- End with one optional "try this" idea: a tiny safe change they could make themselves (change a number, a color, a message) to see how it works.

Don't change anything in Studio during an explanation unless they ask.
