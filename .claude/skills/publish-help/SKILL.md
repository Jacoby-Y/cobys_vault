---
name: publish-help
description: Walk the user through publishing their Roblox game and getting it ready for players. Use when the user types /publish-help or asks how to publish, release, make the game public, or let friends play.
---

# Publish help

Walk them through it one step at a time, waiting for "done" between steps. Roblox's menus change, so check current steps with `http_get` on the Roblox creator docs (create.roblox.com/docs) for publishing and experience settings if you're unsure, instead of relying on memory.

## Before publishing, quick check
1. Check `get_console_output` for red errors. Then ask whether you should do a quick playtest to look for more, or whether they'll press Play and check the Output window themselves. Offer to `/fix` any errors found.
2. Look at `My Game/Bugs.md` "Open" and mention anything still broken.
3. **Roblox rules check** (see `Learn/Roblox Rules.md`). Use `script_grep` to look for:
   - player-written text shown to others that isn't filtered with TextService, or has no per-player rate limit;
   - random items (eggs, crates, spins, luck boosts) bought with Robux, or with any currency players can buy with Robux, that don't show % odds before purchase or don't check PolicyService `ArePaidRandomItemsRestricted` on the server;
   - DataStore keys built from player names instead of UserId.
   Fix these before publishing (ask first). They can get the game taken down.
4. **Greybox check.** Use `search_game_tree` for any `Greybox` folder or `GB_`-named instance, and read "Known limits" in the system notes. Greybox must be finished or removed before the game goes public (a private test with friends is fine; say what's still greybox).
5. **Credits check.** If the game uses icons or other assets that need credit (for example game-icons.net, CC BY 3.0; see "UI style" in `My Game/Style Guide.md`), make sure the credit is in the game description or a credits screen.
6. **Leftovers check.** No test parts, debug scripts or leftover debug prints (`script_grep` for `print(`), and `My Game/Current.md` has nothing half-done that players would see.
7. Save the place.

## Steps to cover
1. **Publish to Roblox** from Studio (File → Publish to Roblox), with a name and description.
2. **Game settings**: icon and thumbnails, genre, and which devices it supports (phone, PC, console).
3. **Data saving**: if the game saves data (see `Learn/Saving Player Data.md`), it works in the published game automatically. To test saving inside Studio, turn on **Game Settings → Security → Enable Studio Access to API Services** (only possible after the first publish).
4. **Privacy**: start private or friends-only to test with friends, then make it public when ready.
5. **Maturity / content questionnaire**: Roblox asks about the game's content before it can be public. They should answer honestly.
6. **Test on a phone** if they can. Lots of Roblox players are on mobile.

## After
Add or update a `Decisions.md` entry with the publish date and settings chosen, and add "Get feedback from 3 players" to `To-Do.md`.
