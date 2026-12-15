---
name: quality-ui
description: Required process and quality bar for any Roblox UI - HUD, menus, shops, inventories, buttons, popups, notifications, health bars, currency counters, loading screens, BillboardGui/SurfaceGui labels, or any ScreenGui. Load it before creating the first Frame or TextLabel, even for "just a quick button" or a small change to existing UI.
---

# Quality UI

This is a shipping game, not a prototype. The default failure is the "AI-made" look: gray frames, everything centered, emoji icons, rainbow buttons, TextScaled everywhere and no hover states. Good UI is mostly **restraint and consistency**: one style, one spacing scale, one meaning per color.

## 1. Pick the style first, with references
1. **Read `My Game/Style Guide.md`.** If its "UI style" is filled in, follow it and skip to section 2. Only go back to references for a new kind of screen the guide doesn't cover.
2. If the game already has UI, **match it**. Inspect it and extract its colors, fonts, radii and strokes before adding anything.
3. If not, pick **one** style that fits `My Game/Game Idea.md` (its vibe and genre), using `References/UI Styles.md`:
   - Download 2–3 of the matching reference images into `References/images/ui/` and **look at them** with Read.
   - Write down what you're taking from them: shapes, palette, font feel, how panels and buttons are built.
   - Take the *principles*, never copy another game's art or layout outright.
   - Save the style and what you're taking from it under "UI style" in `My Game/Style Guide.md`, so later tasks reuse it.
4. The two most common good Roblox styles:
   - **Stylized "front-page"**: chunky rounded display font, thick dark outline strokes, 2-stop vertical gradients (lighter on top), a bottom "lip" or drop shadow, bright but coordinated colors, custom illustrated icons.
   - **Clean modern**: dark translucent panels, a single accent color, Builder Sans, thin 1 px strokes, generous padding.
   - Never mix the two.

## 2. Build a design system before any screen
Create `ReplicatedStorage.UI.Theme` (a ModuleScript) and take **every** color, size and font from it. Never style an instance ad hoc.
- `Color`: bg, surface, surfaceAlt, stroke, text, textMuted, accent, accentPressed, success (green), danger (red), currency (gold). Use a tinted neutral base, not pure #000 or #FFF, and keep it to about 8 colors.
- `Space` = 4, 8, 12, 16, 24, 32, 48, 64. No other values.
- `Radius`: small (~6–8) and large (~12–16). Use 1–2 values in the whole game.
- `Stroke`: thin = 1, bold = 3 (chunky styles may go thicker, but consistently).
- `Font`:
  - One display font and one body font, via `Font.new("rbxasset://fonts/families/<Name>.json", weight)`.
  - Builder Sans is Roblox's current UI font. Gotham and Arial are deprecated.
  - Never use the Legacy, Arial or SourceSans defaults.
- `TextSize`: a scale of about 1.25×, e.g. 14/16/20/24/32/40 at 1080p, with no more than 3–4 sizes per screen.
- `Motion`: fast 0.12, base 0.22, slow 0.4; Quint or Quad Out.

Components, each built once and reused:
- `Button(variant, size)`: primary, secondary, danger or ghost. It handles its own hover, press and disabled tweens, click sound and `Selectable`.
- `Panel`, `Modal`, `IconButton`, `CurrencyPill`, `ProgressBar`, `Toast`.
- A modal has a dim backdrop (transparency about 0.4–0.5), scales in, and has a close X in the top-right.

If Roblox StyleSheets (StyleSheet / StyleRule / StyleLink) are available in this Studio, you can use them for the tokens instead. Check `get_best_practices` first.

## 3. Layout rules
- **Hierarchy:** one focal point and one primary action per screen. Show importance with size, then weight, then contrast. Color is for meaning, not variety.
- **HUD:**
  - Keep the center ~60% of the screen clear during gameplay.
  - Persistent stats go in the corners. Context actions appear only when relevant (ProximityPrompt).
  - Hide the HUD while a full-screen menu is open.
- **Spacing:** use `UIPadding` and `UIListLayout.Padding`, not hand-placed positions. Spacing inside a group is smaller than spacing between groups. Nothing touches a panel's edge.
- **Alignment:**
  - Left-align text and lists. Center only titles, modals and single calls to action.
  - Snap to a few shared edges.
- **Sizing:**
  - Use Scale for containers. Set `AnchorPoint` deliberately.
  - `UIAspectRatioConstraint` on anything that must stay square. `AutomaticSize` for text-fit buttons and lists, and `AutomaticCanvasSize` on ScrollingFrames.
  - Design at 1920×1080 with one root `UIScale` driven by the viewport size.
- **Text:**
  - Avoid bare `TextScaled`: sibling labels end up different sizes. Use a fixed `TextSize` under the root UIScale.
  - If you must scale text, add a `UITextSizeConstraint`, never below 9.
  - Text over the 3D world needs a dark plate (transparency 0.2–0.4) or a 1.5–3 px UIStroke.
  - Use sentence case. No "Title Case With Exclamation Marks!!!"
- **Contrast:** text needs at least 4.5:1 against its background. Large text and icons need at least 3:1.
- **Organization:**
  - One ScreenGui per layer (HUD, Menus, Modals, Notifications), stacked with `DisplayOrder`.
  - `ZIndexBehavior = Sibling`. Name every instance.

## 4. Every device
- **Safe areas:** keep `ScreenGui.ScreenInsets = CoreUISafeInsets` for interactive UI. Never hardcode the top bar height; read `GuiService.TopbarInset`.
- **Phone:**
  - Bottom-left (thumbstick) and bottom-right (jump) are reserved. Place custom action buttons relative to the jump button.
  - Tap targets are at least 44–48 px with about 8 px between them, within thumb reach.
- **Gamepad:**
  - Every control has `Selectable = true` and a visible selection style.
  - Set `GuiService.SelectedObject` when a menu opens. Fix bad automatic navigation with `NextSelection*`.
- **Prompts:** branch on `UserInputService.PreferredInput` (KeyboardAndMouse / Gamepad / Touch) and listen for its changes. Show the right glyph, never "Click" on touch. Don't use the old TouchEnabled checks.

## 5. Art, icons and states
- **Icons:**
  - One icon set with the same stroke weight, fill style and lighting. Generate them as white on transparent and tint them with `ImageColor3`.
  - Author at 2× the display size. Never use emoji as icons.
- **Panel art:**
  - Panels and buttons with bevelled or textured borders use 9-slice (`ScaleType = Slice`, `SliceCenter`), never stretched images.
  - Generate all panel and button art in one style prompt: same light direction, outline weight and palette as the tokens.
- **Gradients:** only the style's subtle 2-stop vertical gradient. No random diagonal or rainbow gradients.
- **States:**
  - Hover (PC): brightness +8–10% or scale 1.03–1.05.
  - Press: scale ~0.95, darker, or the lip moves down 2–4 px.
  - Disabled: desaturated, ~50% opacity, no hover reaction.
  - Gamepad selected: a clear highlight.
- **Motion:**
  - Hover and press: 80–150 ms. Panel open: 200–300 ms. Close is faster: 150–200 ms. A reward pop: 400–600 ms.
  - Use Out to enter, In to leave, Back Out for playful pops. Never Linear.
  - Stagger children by 30–50 ms.
  - At most **one** looping attention animation per screen (on the main call to action).
- **Rewards:** coins fly to the counter, the counter ticks up, with a sound.
- **Sound:** a soft click on press and distinct success, error and purchase sounds, quieter than gameplay. See `quality-audio`.

## 6. Slop tells (any one means it isn't done)
Default gray frames with black 1 px borders • legacy fonts • everything centered and covering gameplay • rainbow buttons • random gradients • emoji icons or mixed icon styles • inconsistent spacing, radii or strokes • elements touching panel edges • TextScaled mismatched sizes • clipped or overflowing text • layouts that break on other screens • tiny tap targets or buttons under the thumbstick, jump button or top bar • no hover, press or disabled states • instant pop-in or Linear slides • 3+ fonts • walls of text • low-contrast text on the 3D world • fake shadows from offset black frames • blurry stretched images with white fringes • everything bobbing or pulsing • not usable with a gamepad.

## 7. Verify (you must look)
1. **Screenshots on several devices** (load the `rbx-device-simulator-lua` Roblox skill). Run the script checks below first. For a new screen: a small phone in landscape, a notched phone, a tablet, 1080p PC, ultrawide, and console/10-foot. For a small change: the small phone and 1080p PC only ("Check in proportion to the change" in `CLAUDE.md`). **Look at each one.** Write a short critique naming at least three concrete improvements, fix them, and look again.
2. **Script checks** over the visible GuiObjects:
   - `TextFits` is true.
   - Nothing sits outside its parent or the viewport by accident.
   - Buttons are at least 44 px on the phone viewport.
   - Nothing overlaps the thumbstick or jump zones or the TopbarInset.
3. **Token audit:** list every distinct color, font, radius, stroke and padding in use. Anything not in Theme gets fixed.
4. **States:** every button has hover, press, disabled and gamepad selection, and every control can be reached with a gamepad.
5. **Compare** against the reference images: is there one focal point per screen, is the center clear during play, and does it hold up next to the reference?

Report what you checked, with the screenshot paths, and anything you couldn't check.
