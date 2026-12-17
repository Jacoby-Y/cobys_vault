# Roblox Starter Vault for Claude

Make your own Roblox game with Claude, even if you've never coded.

This folder is your game's **notebook**. Claude reads it every time, so it remembers your game idea, what's built, and what's next. Claude also connects straight to Roblox Studio, so it can build, test and fix things for you.

*Fan-made, not affiliated with Roblox.*

---

## Quick start: just tell Claude

1. **Make an empty folder** wherever you want your game to live, like `Documents/My Roblox Game`.
2. Open the **[Claude desktop app](https://claude.ai/download)**, click the **Code** tab, and pick that folder.
3. **Copy this, paste it into Claude, and press Enter:**

```
Set up the Roblox Starter Vault in this folder. Download everything from
https://github.com/Jacoby-Y/cobys_vault straight into this folder (not a subfolder).
Then walk me through connecting Roblox Studio one step at a time, using
the README. When that's done, help me plan my game by following
.claude/skills/setup/SKILL.md.
```

Claude downloads the files, helps you connect Roblox Studio, and asks you about your game. Want to do it yourself instead? Follow the steps below.

---

## What you need
- A **Windows or Mac** computer
- **[Roblox Studio](https://create.roblox.com/)** (free)
- The **[Claude desktop app](https://claude.ai/download)**

---

## Or set it up by hand (about 5 minutes)

### 1. Download this folder
1. At the top of this page, click the green **`<> Code`** button → **Download ZIP**.
2. Find the ZIP in your Downloads folder.
   - **Windows:** right-click it → **Extract All** → **Extract**.
   - **Mac:** double-click it.
3. Move the folder somewhere easy, like **Documents**. You can rename it to your game's name.

### 2. Open it in Claude
1. Open the **Claude desktop app** and sign in.
2. Click the **Code** tab at the top.
3. Choose this folder as the folder to work in.

### 3. Connect Roblox Studio
1. Open **Roblox Studio** and open your game (or **New → Baseplate** to start fresh).
2. Open the **Assistant** panel. Click the **`...`** menu → **Manage MCP Servers**.
3. Turn on **Enable Studio as MCP server**.
4. In **MCP Servers**, open **Quick connect** and turn on **Claude**.
5. **Close and reopen** both Roblox Studio and the Claude app.

You'll see a green dot next to Claude in Studio when it's connected.

### 4. Start!
In Claude, type:
```
/setup
```
Claude asks you a few questions about your game and makes a plan. Then type `/next` to start building.

---

## Everyday use

| Type this | What happens |
|---|---|
| `/next` | Builds the next thing on your to-do list |
| `/fix` | Something broken? Describe it, Claude fixes it |
| `/explain` | Explains what Claude just did, in plain English |
| `/save` | Saves your game and updates your notes |
| `/publish-help` | Walks you through putting your game on Roblox |
| `/update-vault` | Gets the newest version of this vault (new commands, better instructions) without touching your game notes |

Or just talk normally: *"add a coin that gives 10 points"*, *"make the door open when I touch it"*.

**Tip:** Keep Roblox Studio open with your game whenever you're working with Claude.

**Tip:** Type `/save` before you stop for the day. Next time, `/next` picks up right where you left off.

---

## What's in the folder

| | |
|---|---|
| `START HERE.md` | Quick guide |
| `My Game/` | Your game's memory: idea, to-do list, current task, what's built (one note per system in `Systems/`), code layout (`Architecture.md`), style guide, decisions, bugs. Claude keeps these short and up to date. |
| `Learn/` | Short beginner explainers (server vs client, where scripts go, reading errors, saving data, Roblox's rules) |
| `Ideas/` | Dump any idea here |
| `References/` | Links to great-looking game UI and worlds, sorted by style. Claude studies these before designing so your game doesn't look generic. |
| `Templates/` | Blank bug report and feature idea forms (copy one, fill it in, and point Claude at it), plus the system note template Claude uses. |
| `CLAUDE.md` | Instructions for Claude. You don't need to touch this. |

**Optional:** open the folder in [Obsidian](https://obsidian.md) (free) to read your notes in a nicer app: **Open folder as vault** → pick this folder.

---

## Help!

**Claude says Studio isn't connected.**
Make sure Studio is open with a game loaded, redo step 3, then close and reopen both apps. Starting a new chat in Claude also helps.

**`/setup` or `/next` doesn't do anything.**
Make sure you picked *this folder* in Claude's Code tab, not a folder inside it or above it.

**Claude keeps asking permission to do things.**
That's normal. Looking at your game (reading scripts, screenshots, the Output window) is already allowed, so Claude only asks before it *changes* something. Click allow if it looks right.

**I messed something up in my game.**
Tell Claude what happened and type `/fix`. If your game has been published or saved to Roblox, you can also roll back to an older version from **Version History** on your game's page in the [Creator Dashboard](https://create.roblox.com/dashboard/creations).

**How do I get the newest version of the vault?**
Type `/update-vault`. Claude downloads the latest version, shows you what's new and asks before changing anything. Your `My Game` notes, your ideas and anything you changed yourself are kept.

**Can I make more than one game?**
Yes. Download a fresh copy of this folder for each game.
