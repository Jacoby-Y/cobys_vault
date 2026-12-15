# Where Scripts Go

In Studio, the **Explorer** window (usually on the right) shows everything in your game. Where a script sits decides where it runs.

| Folder in Explorer | What goes here | Runs on |
|---|---|---|
| **Workspace** | Everything you can see: parts, maps, models | (it's the 3D world) |
| **ServerScriptService** | Game rules: coins, rounds, saving | Server |
| **ServerStorage** | Stuff only the server needs (hidden tools, maps to load later) | Server |
| **ReplicatedStorage** | Shared things both sides use (RemoteEvents, modules) | Both |
| **StarterGui** | Menus, buttons, health bars | Client |
| **StarterPlayer > StarterPlayerScripts** | Player-side code (controls, effects) | Client |

## Three kinds of scripts
- **Script**: runs on the server.
- **LocalScript**: runs on a player's client.
- **ModuleScript**: a reusable chunk of code other scripts can load.

Don't worry about memorizing this. Claude puts things in the right place. Check [[My Game/What's Built|What's Built]] and the notes in `My Game/Systems/` to see where everything lives.

Next: [[Reading Errors]]
