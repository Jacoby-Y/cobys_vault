# UI style references

Real, polished game UI grouped by style. Claude uses these before designing any UI (see the `quality-ui` skill). **Learn the principles. Never copy another game's art, layout or branding.**

## How Claude uses this file
1. Pick the style that fits `My Game/Game Idea.md`, or the UI that already exists in the game. Start with the Roblox-made references in section 0; use the others for layout and hierarchy ideas.
2. Download 2–3 images from that style into `References/images/ui/<style>/`. That folder is gitignored: the images belong to their creators and stay on this computer.
   ```
   curl -L -A "Mozilla/5.0" --create-dirs -o "References/images/ui/<style>/<name>.<ext>" "<image URL>"
   ```
3. Look at them with Read. Write down what you're taking: panel shapes, palette, font feel, how buttons and states are built, the spacing rhythm.
4. When a screen is done, put your screenshot next to the reference and be honest about the gap.

If a link has died, use the credit page to find the image, or pick another one from the same style.

---

## 0. Built in Roblox (study these first)
These were made in Roblox Studio, so they show what Frames, strokes, gradients and icons can really do. Compare your screens against these before the console-game references below, which are for **principles only** (layout, hierarchy, restraint), not a look to match with Frames.

**Front-page (simulator / tycoon)**
| Reference | Image | Take from it |
|---|---|---|
| Jumping sim HUD (SoaringKeyy) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/c/1/1/8/c118941d5ae6d0361f31dfad74a12ab3134396c3.jpeg | 3 identical currency pills top-center with "+" bubbles; round side buttons, each with its own color ring and a thick outline |
| Jumping sim settings (same) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/5/7/9/2/57920ce1e1d9e0698389dd1c13835adcf07b3345.jpeg | Tilted heavy-outlined title over a stroked panel; rows with a red/green state dot; round red close button breaking the corner |
| VIP / x2 store (its_zaiven) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/8/2/f/e/82fe2b47e07ab0f79badd767b36bb0dcc4546f73.jpeg | One wide hero card over two half cards, a gradient per product, outlined italic names, green price pills bottom-right |
| Robux shop (FirstLostData) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/b/3/4/7/b3473bc56d909439b8aa42e4a9e1f7d20280d296.png | 3×2 grid with price top-left and amount bottom-right, patterned tile background, side category buttons. The thread is a step-by-step tutorial |
| Wardrobe (Roblox UI/UX guide) | https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-14.png | Ribbon title, slanted blue tabs with icons, cream input field with a check button |

**Clean / modern**
| Reference | Image | Take from it |
|---|---|---|
| Loadout (Otron_TV) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/b/9/4/a/b94a4abd47a3e4c9487a1227f53fc5048ba9fbba.jpeg | Small all-caps tab row, dense skin grid, big item render with a title block on the right; navy plus one accent |
| Save slots (Withoutruless) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/e/2/8/0/e280636747ff1fe2299ac8833d8eb805ed59f183.jpeg | 3 tall numbered cards: art, completion %, LOAD button and trash icon; the empty slot is a ghosted NEW GAME card |

**RPG**
| Reference | Image | Take from it |
|---|---|---|
| Stats allocation (Roblox UI/UX guide) | https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-11.png | Dark translucent panel, serif title, stat table left, colored attribute rows right |
| Gear shop list (same guide) | https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-13.png | Narrow dark list: icon, serif name, gray category, coin price; coin total pinned at the top |
| Illustrated menu (mewnmowse) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/c/f/4/6/cf461433681332f1e26847d6700a2fc21901bcba.jpeg | Painted item icons instead of flat glyphs; the ornate frame only on the sidebar and popup |

**Horror**
| Reference | Image | Take from it |
|---|---|---|
| Sketchbook controls (AlbertH55580) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/c/4/b/6/c4b626623a7702b16828466363d24963a08827dd.png | The menu is an in-world object: an open book, hand-drawn figures, paper tabs, grayscale only |
| Main menu (Rylvns) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/2/4/4/6/2446def08365cb49349a1973d08ac13d48d078cd.jpeg | Almost no UI: a 3-item text list with thin bars and a distressed logo; the dark scene does the work |

**Cozy / casual tycoon**
| Reference | Image | Take from it |
|---|---|---|
| Restaurant workers (EGOTISMS) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/9/d/0/8/9d086cca2dce937b0581cc8877526a84a82b0ca7.jpeg | Cream panel, blue header with an icon, filter chips, portrait cards with level and price pills, padlocked cards for locked items |
| Restaurant menu (same) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/6/0/a/1/60a19fd4dbafc1b239a2897fe87698ffafab9f97.jpeg | Collapsible blue section bars, a search field, food icon grid with price above and name below |

**An original look** (proof that "not generic" doesn't need painted art)
| Reference | Image | Take from it |
|---|---|---|
| Settings (Phaxyi) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/d/c/d/1/dcd109911ee07b06507487a46c84c554bd614ddf.png | Lo-fi paper-and-terminal language: monospace labels, serif text, hatched dividers, "—Settings—" headers, used consistently |

Credit pages: https://devforum.roblox.com/t/jumping-simulator-ui-showcase/2458759, https://devforum.roblox.com/t/professional-uiux-designer/5025049, https://devforum.roblox.com/t/how-to-make-ui-styled-for-simulator-detailed-tutorial/2895762, https://create.roblox.com/docs/production/game-design/ui-ux-design, https://devforum.roblox.com/t/open-roblox-uiux-designer-front-page-experience-1b-visits/4996994, https://devforum.roblox.com/t/show-off-your-ui-designs/311776/2628, https://devforum.roblox.com/t/show-off-your-ui-designs/311776/2074, https://devforum.roblox.com/t/show-off-your-ui-designs/311776/2730, https://devforum.roblox.com/t/show-off-your-ui-designs/311776/2882, https://devforum.roblox.com/t/show-off-your-ui-designs/311776/2629, https://devforum.roblox.com/t/portfolio-%E2%9C%B2-ui-designer-builder-5-years-experience/4947719

## 1. Roblox "front-page" (simulator, tycoon, fighting)
**Look:**
- Chunky rounded panels with thick dark outlines and inner bevels, and saturated two-tone gradients.
- Bold heavy-outlined display fonts and ribbon headers.
- Each tab has its own color, and one bright "BEST VALUE" card anchors a shop.
- Prices sit in identical pill buttons with a currency icon. Item art is large.
- It looks busy but is **perfectly consistent**.

| Reference | Image | Take from it |
|---|---|---|
| Premium Shop (Roblox UI/UX guide) | https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-9.png | Ribbon title, color per tab, 2×3 grid plus a tall BEST VALUE card, identical price pills |
| Tower Defense Simulator shop (same guide) | https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-10.png | Groups separated by size and spacing, icon tab bar, rarity labels |
| Season pass (same guide) | https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-8.png | Numbered reward track, outlined comic headers, countdown plate |
| Pet/item inventory (same guide) | https://prod.docsiteassets.roblox.com/assets/game-design/ui-ux-design/ui-ux-design-12.png | Slot grid with stats, detail panel on the right, bottom action bar |
| Community shop by RIPWhipp | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/a/b/4/e/ab4e41e759ce423ca22017eba54ae6fce76733a3.jpeg | Three colored product cards, struck-through sale price |
| Community shop (DevForum show-off) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/5/7/e/a/57eaa3bc7664c2e3e5073668bcdae367183b1450.png | Cleaner, lighter version: white cards, corner tags (Owned / 20% Off), preview panel |

Credit pages: https://create.roblox.com/docs/production/game-design/ui-ux-design, https://devforum.roblox.com/t/ripwhipps-portfolio-ui-designer/4559562, https://devforum.roblox.com/t/show-off-your-ui-designs/311776/2588

## 2. Clean minimal / modern
**Look:**
- Dark translucent panels with sharp or slightly chamfered corners and **one** accent color.
- Small all-caps labels next to big numbers. Thin dividers instead of boxes.
- Lots of empty space: the art does the work.

| Reference | Image | Take from it |
|---|---|---|
| Valorant buy menu | https://interfaceingame.com/wp-content/uploads/valorant/valorant-buy.png | A dense grid kept readable by headers and consistent cells; accent marks owned items |
| Valorant main menu | https://interfaceingame.com/wp-content/uploads/valorant/valorant-main-menu.png | Thin top nav, one small card, key art left clear |
| Apex Legends armory | https://interfaceingame.com/wp-content/uploads/apex-legends/apex-legends-armory.jpg | Slanted cards, a single red hover state |
| Overwatch 2 hero gallery | https://interfaceingame.com/wp-content/uploads/overwatch-2/overwatch-2-hero-gallery.png | Portrait grid grouped by role, big italic title |
| The Finals store | https://interfaceingame.com/wp-content/uploads/the-finals/the-finals-store.png | Full-bleed product images, price pinned to a corner, rarity stripe |
| The Finals HUD | https://interfaceingame.com/wp-content/uploads/the-finals/the-finals-hud.png | A minimal combat HUD |
| FPS menu built in Roblox Studio | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/6/4/7/6/6476cf9c7e02f19282f7db204856322a78bd4b8c.jpeg | Proof it works in Studio: black and red, monospace name, stat bars |

Credit: https://interfaceingame.com (game pages), https://devforum.roblox.com/t/show-off-your-ui-designs/311776/2271

## 3. Fantasy RPG
**Look:**
- Near-black or parchment backgrounds, serif type, thin gold or bronze rules.
- Ornate frames only on special panels. Icon-slot grids, and stat tables with before → after columns.

| Reference | Image | Take from it |
|---|---|---|
| Hades, Mirror of Night | https://interfaceingame.com/wp-content/uploads/hades/hades-mirror-of-night.jpg | Ornate gilded frame, but a simple table inside |
| The Witcher 3 inventory | https://interfaceingame.com/wp-content/uploads/the-witcher-3-wild-hunt/the-witcher-3-wild-hunt-inventory.jpg | Paper-doll layout: character centered, gear slots around it |
| The Witcher 3 quests | https://interfaceingame.com/wp-content/uploads/the-witcher-3-wild-hunt/the-witcher-3-wild-hunt-quests.jpg | Three columns: list, objectives, story |
| Elden Ring equipment | https://interfaceingame.com/wp-content/uploads/elden-ring/elden-ring-equipment.png | Restraint: ghosted slot icons, serif text |
| Elden Ring level up | https://interfaceingame.com/wp-content/uploads/elden-ring/elden-ring-level-up.png | Stat changes as before → after |
| Diablo IV skill tree | https://interfaceingame.com/wp-content/uploads/diablo-iv-beta/diablo-iv-beta-skill-tree.png | Branching tree with themed connector lines |
| Slay the Spire map | https://interfaceingame.com/wp-content/uploads/slay-the-spire/slay-the-spire-map.jpg | Parchment map and a hand-drawn icon legend |

## 4. Sci-fi / futuristic
**Look:**
- Thin 1 px lines, chamfered and hex shapes, a neon accent on a dark base.
- Condensed or monospace labels, corner brackets. Panels feel projected rather than solid.

| Reference | Image | Take from it |
|---|---|---|
| Cyberpunk 2077 inventory | https://interfaceingame.com/wp-content/uploads/cyberpunk-2077/cyberpunk-2077-inventory.png | Two-color neon, glitch edges, small labels |
| Cyberpunk 2077 perks | https://interfaceingame.com/wp-content/uploads/cyberpunk-2077/cyberpunk-2077-perks.png | Hex layout drawn with thin strokes |
| Death Stranding cargo | https://interfaceingame.com/wp-content/uploads/death-stranding/death-stranding-cargo-management.png | Holographic: translucent teal rows, wireframe portrait |
| Destiny 2 character | https://interfaceingame.com/wp-content/uploads/destiny-2/destiny-2-character.jpg | "Clean sci-fi": gear columns either side, big power number |
| The Ascent loadout | https://interfaceingame.com/wp-content/uploads/the-ascent/the-ascent-loadout.png | One-color red palette, angled tab notches |
| Halo Infinite HUD | https://interfaceingame.com/wp-content/uploads/halo-infinite/halo-infinite-hud-2.png | Ammo shown on the gun, curved visor tracker |

## 5. Horror / dark
**Look:**
- Very little UI and low contrast: desaturated grays with small thin white type.
- UI often lives in the world (photos, boards, a heartbeat line). Grain, vignette and darkness are part of the design.

| Reference | Image | Take from it |
|---|---|---|
| Resident Evil 2 inventory | https://interfaceingame.com/wp-content/uploads/resident-evil-2/resident-evil-2-inventory.png | Heartbeat line as the health readout, gray slot grid |
| Alan Wake II case board | https://interfaceingame.com/wp-content/uploads/alan-wake-ii/alan-wake-ii-case-board.png | The menu is a physical object (cork board, photos, notes) |
| Alan Wake II HUD | https://interfaceingame.com/wp-content/uploads/alan-wake-ii/alan-wake-ii-hud-2.png | A HUD that almost disappears |
| The Last of Us Part II weapon switcher | https://interfaceingame.com/wp-content/uploads/the-last-of-us-part-ii/the-last-of-us-part-ii-weapon-switcher.jpg | Semi-transparent cross of item cells |

## 6. Cozy / cute
**Look:**
- Very rounded "blob" panels in cream or warm beige, friendly rounded fonts or warm wood frames.
- Pastel accents and speech-bubble choices.

| Reference | Image | Take from it |
|---|---|---|
| Animal Crossing NookPhone | https://interfaceingame.com/wp-content/uploads/animal-crossing-new-horizons/animal-crossing-new-horizons-nookphone.jpg | Rounded app tiles, each with its own pastel |
| Animal Crossing pockets | https://interfaceingame.com/wp-content/uploads/animal-crossing-new-horizons/animal-crossing-new-horizons-pocket-inventory.jpg | Organic blob panel, floating confirm bubble |
| Animal Crossing shop | https://interfaceingame.com/wp-content/uploads/animal-crossing-new-horizons/animal-crossing-new-horizons-shop.jpg | Buying done as dialogue; currency pill |
| Stardew Valley inventory | https://interfaceingame.com/wp-content/uploads/stardew-valley/stardew-valley-inventory.png | Wood-frame 9-slice panel reused for tooltips |
| Stardew Valley shop | https://interfaceingame.com/wp-content/uploads/stardew-valley/stardew-valley-store.png | Shopkeeper portrait plus price rows |
| A Short Hike inventory | https://interfaceingame.com/wp-content/uploads/a-short-hike/a-short-hike-inventory.png | Chunky pixel font, dark rounded plates |

## 7. Anime / action
**Look:**
- Tilted panels and jagged shapes, with two or three loud colors (red/black/white, yellow/black).
- Big italic display type. Character art breaks out of its frame, and menus snap in.

| Reference | Image | Take from it |
|---|---|---|
| Hi-Fi Rush pause | https://interfaceingame.com/wp-content/uploads/hi-fi-rush/hi-fi-rush-in-game.png | Skewed panel, yellow selection bar, jagged logo |
| Hi-Fi Rush skill store | https://interfaceingame.com/wp-content/uploads/hi-fi-rush/hi-fi-rush-skill-store.png | The selected card pops into color; the others stay muted |
| Marvel Rivals hero select | https://interfaceingame.com/wp-content/uploads/marvel-rivals/marvel-rivals-hero-selection.png | Curved portrait arc, big italic timer, slanted slots |
| Honkai: Star Rail character | https://interfaceingame.com/wp-content/uploads/honkai-star-rail/honkai-star-rail-character-details.png | Calmer anime look: slim stat card, pill button |
| Honkai: Star Rail HUD | https://interfaceingame.com/wp-content/uploads/honkai-star-rail/honkai-star-rail-hud-5.png | Calm overworld HUD |
| Persona 5 battle menu (low-res) | https://upload.wikimedia.org/wikipedia/en/a/a5/Persona_5_Palace_Combat.jpg | Ransom-note collage labels, strict red/black/white |

## 8. Mobile-first casual
**Look:**
- Huge tap targets in thumb reach, currencies top-right, and **one** dominant yellow or green call to action.
- Chunky outlined fonts, with badges and timers on offers.

| Reference | Image | Take from it |
|---|---|---|
| Brawl Stars shop | https://interfaceingame.com/wp-content/uploads/brawl-stars/brawl-stars-shop.png | Slanted offer cards with timers, "4x value" burst. The template many Roblox shops follow |
| Brawl Stars lobby | https://interfaceingame.com/wp-content/uploads/brawl-stars/brawl-stars-lobby.png | Giant yellow play button bottom-right, menus stacked on the left |
| Clash Royale main menu (portrait) | https://interfaceingame.com/wp-content/uploads/clash-royale/clash-royale-main-menu.png | Main buttons in the thumb zone, bottom tab bar |
| Fall Guys lobby | https://interfaceingame.com/wp-content/uploads/fall-guys-ultimate-knockout/fall-guys-ultimate-knockout-lobby.png | One bright background color, skewed PLAY! button |
| Bloons TD 6 bundle | https://interfaceingame.com/wp-content/uploads/bloons-td-6/bloons-td-6-hero-mega-bundle.jpg | Offer popup: value list and a big price button |
| Mario Kart Tour store | https://interfaceingame.com/wp-content/uploads/mario-kart-tour/mario-kart-tour-store-menu.jpg | Stacked offer cards with "x left" labels |

## 9. Minimal HUDs
| Reference | Image | Take from it |
|---|---|---|
| Ghost of Tsushima | https://interfaceingame.com/wp-content/uploads/ghost-of-tsushima/ghost-of-tsushima-hud.png | The whole HUD is three dots plus a thin bar |
| Ghost of Tsushima (area title) | https://interfaceingame.com/wp-content/uploads/ghost-of-tsushima/ghost-of-tsushima-hud-2.png | Location names fade in centered with small flourishes |
| The Last of Us Part II aiming | https://interfaceingame.com/wp-content/uploads/the-last-of-us-part-ii/the-last-of-us-part-ii-hud-aiming-crosshair.jpg | A dot crosshair and a small ammo arc, nothing else |
| Hellblade | https://interfaceingame.com/wp-content/uploads/hellblade-senuas-sacrifice/hellblade-senuas-sacrifice-focusing.jpg | No HUD at all: one rune ring in the world |

## 10. Best shops and inventories (from above)
Premium Shop (Roblox guide) • Tower Defense Simulator shop • Brawl Stars shop • Valorant buy menu • Animal Crossing shop • The Witcher 3 inventory • Hades Mirror of Night • Resident Evil 2 inventory.

---
*More references:* https://interfaceingame.com (full-resolution screens per game; the image URL pattern is `/wp-content/uploads/<game>/<game>-<screen>.png`) and the DevForum thread "Show off your UI designs". gameuidatabase.com is excellent for browsing but blocks automatic downloads.
