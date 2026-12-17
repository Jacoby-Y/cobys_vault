---
name: update-vault
description: Update this vault to the newest version from GitHub (CLAUDE.md, built-in skills, Learn, Templates, References) without overwriting the user's game notes or their own changes. Use when the user types /update-vault or asks to update the vault, get the newest skills or commands, or pull vault changes.
---

# Update vault

The vault has two kinds of files:
- **Vault files** (CLAUDE.md, README, `START HERE.md`, `.gitignore`, built-in skills in `.claude/skills/`, `Learn/`, `Templates/`, `References/*.md`) come from GitHub and can be updated.
- **Game files** (`My Game/`, `Ideas/`, `References/images/`, `.claude/settings*.json`, any skill the user or Claude made that isn't in the vault) belong to their game. **Never overwrite or delete these.** The only exception is a template change the user agrees to (step 5).

The update doesn't touch Studio, and it's fine to run with a task open in `Current.md`.

1. **Check.** Tell them in one line what you're doing, then run `bash .claude/skills/update-vault/update.sh check`. This downloads the latest vault into `.vault-update/` and prints a report. Nothing else changes yet. If the download fails, say so plainly (no internet, or git missing) and stop.
2. **Explain** the report in plain words, short:
   - What's new (from "What's new upstream"), especially new `/commands` (new folders under `.claude/skills/`).
   - **ADD / UPDATE**: safe to copy. These files are new, or they were never edited here.
   - **CUSTOMIZED**: these were edited here and also changed upstream. You'll merge them by hand.
   - **TEMPLATE_CHANGED**: a game-note template or the vault's `.claude/settings.json` changed. Their copy stays as it is.
   - **REMOVED_UPSTREAM**: these are gone from the vault but still here.
   If it says "Already up to date", run `update.sh clean`, tell them, and stop.
   Then ask: "Want me to apply the update? Your game notes won't be touched." Wait for yes.
3. **Apply.** Run `bash .claude/skills/update-vault/update.sh apply`. It copies only ADD and UPDATE files and records the version in `.claude/vault-version`.
4. **Merge each CUSTOMIZED file.** Read the local file, the new one at `.vault-update/upstream/<path>` and, if it exists, the old upstream version at `.vault-update/base/<path>`. Comparing base with upstream shows what the vault changed. Comparing base with local shows what they changed. With a base you can start from `git merge-file -p "<path>" ".vault-update/base/<path>" ".vault-update/upstream/<path>"`. Bring in the vault's changes and keep theirs. If the two truly clash (the same rule changed two ways), show both in one or two plain lines and ask which to keep. With no base, show what's different and ask before changing anything.
5. **TEMPLATE_CHANGED** (`My Game/` notes or `.claude/settings.json`): diff `.vault-update/base/<path>` against `.vault-update/upstream/<path>` to see what the template changed, such as a new section or a new size limit. Offer to make the same structural change to their note, keeping all their content and the size limits. For `.claude/settings.json`, offer to add the new entries (for example new allowed tools) and keep every entry of theirs. Leave it as is if they say no.
6. **REMOVED_UPSTREAM**: list them and ask before deleting. Keep any that look edited or that the game uses.
7. **Clean up.** Run `bash .claude/skills/update-vault/update.sh clean`.
8. **Tell them** in 2-4 lines what changed and any new commands. Also tell them: "Start a new chat so I load the new instructions." CLAUDE.md and skills are read when a chat starts.
9. **Offer a snapshot.** If this folder is a git repository, offer to commit with a message like "Update vault". Commit only if they say yes.
