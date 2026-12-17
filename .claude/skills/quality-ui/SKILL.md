---
name: quality-ui
description: Required process and quality bar for any Roblox UI - HUD, menus, shops, inventories, buttons, popups, notifications, health bars, currency counters, loading screens, BillboardGui/SurfaceGui labels, or any ScreenGui. Load it before creating the first Frame or TextLabel, even for "just a quick button" or a small change to existing UI.
---

# Quality UI

This is a shipping game, not a prototype. The default failure is the "AI-made" look: gray frames, everything centered, emoji or AI-generated icons, rainbow buttons, a title and subtitle on everything, TextScaled everywhere, no hover states. Good UI is mostly **restraint and consistency**: one style, one kit, one icon set, one meaning per color. Most of that is decided before the first Frame, so follow the steps in order.

## 1. Pick a style you can actually ship
1. **Read `My Game/Style Guide.md`.** If "UI style" is filled in, follow it and go to step 2. If the game already has UI, **match it** (inspect its colors, fonts, radii and strokes first).
2. Otherwise pick **one** style from `References/UI Styles.md` that fits `My Game/Game Idea.md`. Be honest about what's buildable: you build UI from Frames, strokes, gradients and icons, not painted art.
   - **Clean** (dark translucent panels, one accent, Builder Sans, thin strokes) looks finished with Frames alone. It's the safe default.
   - **Stylized "front-page"** (chunky rounded font, thick outlines, lip, lighter-top gradient) works with the kit's Stylized preset plus a strong icon set. Its painted-art version (illustrated banners, rendered item art) needs real art. Without it, keep the chunky look but skip fake ornament.
   - Genre looks (fantasy, sci-fi, horror) are a palette, a font and one signature shape on top of Clean. Don't imitate AAA ornament with stacked Frames.
3. Download 2–3 matching references into `References/images/ui/` and **look at them** with Read. Prefer the Roblox-made ones; they show what Studio can do. Write down what you're taking (shapes, palette, font feel, how buttons and states are built). Take principles, never another game's art or layout.
4. Save the style, the preset and what you took under "UI style" in `My Game/Style Guide.md`.

## 2. Plan the screen before building it
Write a short wireframe in the chat and show it to the user before building:
- **Purpose:** the one thing this screen is for, and its **one** primary action.
- **Layout:** a text sketch of the regions (what's top, left, right, bottom) and which layer it lives in (HUD, Menus, Modals, Notifications).
- **Contents:** every element with its kit component, size token and text. Cut anything that doesn't serve the purpose. No decorative subtitles, no "Welcome to the Shop!" banners, no icon on every label.
- **Phone check:** does it fit the phone canvas (about 990 × 460 design px)? Say what shrinks, scrolls or hides on a phone.

## 3. Use the vault's UI kit (never style ad hoc)
The kit is in this skill's `kit/` folder: `Theme`, `Screen`, `Components`, `Behavior`. Install it once per game:
1. Create ModuleScripts under `ReplicatedStorage/UI` with each file's exact source (or copy the files into the synced folder once code is on disk).
2. In `Theme`, set `PRESET` ("Clean" or "Stylized") and adjust the palette to the Style Guide colors. Every color, font, size, sound and icon comes from Theme. Add tokens there; never put a literal color or size in a screen.
3. Client `Main` calls `Screen.start()` then `Behavior.start()` once.
4. Note it in `My Game/Architecture.md` and the Style Guide.

**Build screens as real instances in StarterGui, in edit mode,** so they can be screenshotted and audited without playtesting:
- With `execute_luau`: `Screen.createLayers(game.StarterGui)` once, then build each screen into a layer's `Root` with `Components` (`Panel`, `Label`, `Button`, `IconButton`, `Icon`, `CurrencyPill`, `ProgressBar`, `Modal`). Put the build code in the system note or a builder module so the screen can be rebuilt after a Theme change.
- Client systems then find the screen in PlayerGui and connect `Activated`. `Behavior` adds hover, press, disabled and gamepad states, sounds, modal open/close, counters and toasts. See the header of each kit file for its API.
- For rows, use `UIListLayout` plus `UIFlexItem` (Fill) on the part that should stretch, so buttons line up on the right edge.
- Only truly dynamic UI (list items, toasts, damage numbers) is built at runtime, with the same Components.

## 4. Scale and devices
- `Screen` scales each layer's `Root` by screen height relative to 1080, but **never below 0.85 on touch** (`Theme.Scale.MinTouch`). Don't use one plain linear scale: a 1080p design shrinks to about a third on a phone.
- Design at 1080p sizes from Theme: buttons at least `ButtonHeight.Small` (52) and text at least `TextSize.Caption`. At the touch floor that still gives 44-point tap targets and readable text.
- A landscape phone gives a canvas of only about **990 × 460 design px**. Size big containers with Scale plus a `UISizeConstraint`, scroll long content, and check the phone view (step 8).
- **Safe areas:** the kit's layers use `CoreUISafeInsets` (Modals use none so the dim covers everything; windows stay centered). Never hardcode the top bar height.
- **Phone:** bottom-left (thumbstick) and bottom-right (jump) are reserved. Place action buttons relative to the jump button, about 8 px apart.
- **Gamepad:** every control is `Selectable`, the kit draws a clear selected state, and opening a modal selects its first button. Fix bad automatic navigation with `NextSelection*`.
- **Prompts:** branch on `UserInputService.PreferredInput` and listen for changes. Show the right key or button glyph, and never "Click" on touch.

## 5. Layout rules
- **Hierarchy:** one focal point and one primary action per screen. Show importance with size, then weight, then contrast. Color is for meaning, not variety.
- **HUD:** keep the center ~60% clear during play. Persistent stats go in the corners, and context actions appear only when relevant (ProximityPrompt). The HUD hides while a modal is open (`Behavior` does this).
- **Spacing:** only `Theme.Space` values, via `UIPadding` and `UIListLayout.Padding`. Spacing inside a group is smaller than between groups. Nothing touches a panel's edge.
- **Alignment:** left-align text and lists. Center only titles, modals and single calls to action.
- **Text:** fixed `TextSize` from Theme (no bare `TextScaled`), sentence case, short. Text over the 3D world sits on a panel or gets an outline.
- **Contrast:** at least 4.5:1 for text, 3:1 for large text and icons.
- **Organization:** one ScreenGui per layer, `ZIndexBehavior = Sibling`, every instance named.

## 6. Icons and art
**Never generate icons or UI art with an image model, and never use emoji, text symbols or random Creator Store decals as icons.** That's the most visible "AI-made" tell. Use one real icon set:
1. **Default: game-icons.net** (4,000+ consistent game icons, CC BY 3.0). Find names in the repo list: `curl -sL "https://api.github.com/repos/game-icons/icons/git/trees/master?recursive=1"`, then grep the paths (`author/name.svg`) for your word.
2. Its PNG, white on transparent, 512 px, is at `https://game-icons.net/icons/ffffff/transparent/1x1/<author>/<name>.png`. Download it into `References/images/icons/` and **look at it** before using it.
3. Upload the chosen icons with `upload_image` (it takes the URLs directly). Ask the user first: it creates assets on their account. Put the returned IDs in `Theme.Icons` and tint them with `ImageColor3`. Never bake color into an icon.
4. **Credit** the icon authors ("Icons by Lorc, Delapouite and others, game-icons.net, CC BY 3.0") in the game description or a credits screen, and note it under "UI style" in the Style Guide. `/publish-help` checks for it.
5. Mix authors only when they look alike at the size used. Same fill style, same visual weight, same padding inside the square.
- Item art (pets, swords, food) isn't an icon. Use renders of the game's own 3D models (a ViewportFrame or a captured thumbnail), not generated pictures.
- Bevelled or textured panels need 9-slice images (`ScaleType = Slice`). Only use them if the user supplies the art. Otherwise the kit's Frame styling is the panel.

## 7. States and motion (the kit does this; keep custom UI to the same numbers)
- Hover: scale ~1.04. Press: scale 0.95, lip moves down. Disabled: muted face, 50% text, not interactable. Gamepad selected: accent outline.
- Hover and press 80–150 ms, panel open 200–300 ms, close 150 ms, a reward pop 400–600 ms. Out to enter, In to leave, Back for playful pops, never Linear.
- At most **one** looping attention animation per screen, on the main call to action.
- Rewards: the counter ticks up and pops (`CurrencyPill`), with a sound. Each sound in `Theme.Sound` is picked with `quality-audio`.

## 8. Slop tells (any one means it isn't done)
Default gray frames with black borders • legacy fonts • everything centered and covering gameplay • rainbow buttons or random gradients • emoji, text-symbol, AI-generated or mixed-style icons • a subtitle, badge or icon on everything • values not in Theme • elements touching panel edges • TextScaled size mismatches • clipped or overflowing text • layouts that break on a phone • tiny tap targets, or buttons under the thumbstick, jump button or top bar • no hover, press or disabled states • instant pop-in or Linear slides • 3+ fonts • walls of text • low-contrast text over the world • fake drop shadows from offset black frames • stretched or blurry images • everything bobbing or pulsing • not usable with a gamepad.

## 9. Verify (you must look)
1. **Audit first.** Run `audit.luau` (in this skill folder) with `execute_luau`, with `TARGET_PATH` set to the screen. Fix everything it reports, or say why a finding is intended.
2. **Screenshots.** `screen_capture` shows UI in **StarterGui** (not CoreGui). Capture the 1080p view, then preview the phone scale with `Screen.preview(0.85)`, capture again, and **set it back with `Screen.preview(1)`**. For a new screen, also check the device simulator (load the `rbx-device-simulator-lua` Roblox skill): a small landscape phone, a notched phone, a tablet and a 10-foot console view. For a small change, the 1080p and phone captures are enough ("Check in proportion to the change" in `CLAUDE.md`).
3. **Fresh-eyes critique.** For a new screen, if you can start subagents, give one the screenshot paths, the reference image paths, the Style Guide and section 8 (not your opinion of it). Have it return pass/fail per slop tell plus its three biggest problems. Otherwise critique it yourself against section 8 and write down at least three concrete improvements.
4. **Remove one thing.** Ask what could go without the screen losing anything: a label, a divider, a color, an icon. Remove it. AI-made UI is almost always too busy, not too sparse.
5. Fix, then capture fresh and look again.
6. **States:** check that every button has hover, press, disabled and gamepad selection (the kit's Button does), and that every control can be reached with a gamepad.

Report what you checked, the audit result, the screenshot paths, and anything you couldn't check (for example hover and motion need play mode; list them in the "how to try it" steps).
