# Architecture

How the game's code is organized. Claude reads this before adding or moving scripts, remotes, modules or saved data, and keeps it true. Edit in place. Limit: 80 lines.

These are starting defaults. If the game already does it differently, describe what it actually does instead. Check APIs with `get_best_practices` before using them.

## Code on disk
_Not set up yet. Code lives in the place file. (Once set up: tool used, and the folder → Studio mapping.)_

## Where code goes
- **Server systems:** `ServerScriptService/Systems/<System>` (a ModuleScript per system), started by one `ServerScriptService/Main` script in a fixed order.
- **Client systems:** `StarterPlayerScripts/Systems/<System>`, started by one `StarterPlayerScripts/Main` LocalScript.
- **Shared code and config:** `ReplicatedStorage/Shared/<Name>` (constants, item and enemy data tables, helper modules).
- **UI:** the vault kit in `ReplicatedStorage/UI` (`Theme`, `Screen`, `Components`, `Behavior`; see `quality-ui`). Screens are real instances in `StarterGui` layers (HUD, Menus, Modals, Notifications), built in edit mode with `Components`; client systems find them in PlayerGui and connect events. Only dynamic items (list rows, toasts) are created at runtime.
- **Assets:** `ReplicatedStorage/Assets` (things clients clone, like effects and UI art), `ServerStorage/Assets` (models only the server spawns).

## Module pattern
- Each system module exposes `Init()` (set up, no yielding) and `Start()` (connect events, start loops). Main calls every `Init`, then every `Start`.
- Systems talk to each other through their public functions, never by reaching into each other's instances.
- One system per module. Split a module when it passes about 400 lines.

## Remotes
- All remotes live in `ReplicatedStorage/Remotes/<System>/<Name>`, created by the server at startup.
- Every remote the server receives checks its input: types, ranges, rate limit, and whether the player is allowed. Never trust client values for anything that matters.
- Cosmetic-only events can use `UnreliableRemoteEvent`.

## Saved data
- One profile per player, keyed `Player_<UserId>`.
- The profile has a `Version` number. When the shape changes, bump it and add a migration step, never break old saves.
- Load on join and save on leave, every few minutes, and on server shutdown (`BindToClose`). Stop a second server from writing the same profile at once (session locking); check `get_best_practices` for the current way.
- Each system owns its own fields; its note lists them under "Saved data".

## Places and servers
_One place for now. (If the game grows into several places: list them and how players travel between them.)_
