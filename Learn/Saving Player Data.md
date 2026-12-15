# Saving Player Data

By default, when a player leaves, **everything about them is forgotten**: coins, levels, items.

To remember it, Roblox has **DataStores**: a save file in the cloud for each player.

## Things to know
- Saving only works in Studio if you turn it on: **Game Settings → Security → Enable Studio Access to API Services**. (Your game must be published at least once first.)
- Saving and loading happens on the **server** only. See [[Server vs Client]].
- Save when the player leaves, and every few minutes as a backup.
- Roblox limits how often you can save, so don't save every second.
- Each save file is labeled with the player's **ID number**, not their name. Players can change their name, but never their ID.

Just ask Claude: "make my coins save when I leave." It will set it up the safe way and note it in [[My Game/What's Built|What's Built]].

Next: [[Roblox Rules]]
