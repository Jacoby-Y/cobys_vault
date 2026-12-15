# Server vs Client

Every Roblox game runs in two places at once:

- **The server**: one computer owned by Roblox that runs the "real" game. Everyone shares it.
- **The client**: each player's own device (PC, phone, console). It shows the game and reads their buttons.

## Why it matters
Players (and cheaters) control their own client. They **can't** control the server.

So:
- ✅ The server decides: coins, damage, who won, what you bought, what gets saved.
- ✅ The client handles: buttons, menus, camera, sounds, "looks nice" effects.
- ❌ Never let the client say "give me 1000 coins". The server should check.

## How they talk
They send messages using **RemoteEvents** (like a walkie-talkie):
- Client → Server: "I clicked the buy button."
- Server checks: "Do they have enough coins? Yes → give the item."

Claude follows this rule automatically. If you're curious why something lives where it does, type `/explain`.

Next: [[Where Scripts Go]]
