---
name: quality-world
description: Required process and quality bar for any Roblox map, level, world, area, lobby, hub, obby course, arena, building interior, terrain, biome, vegetation, sky or lighting work. Load it before placing the first part or terrain voxel, including "quick" blockouts, spawn areas and edits to an existing map.
---

# Quality world and level design

This is a shipping game, not a prototype. The default failure is a flat baseplate with evenly scattered free-model trees, default lighting, no landmark, and props floating above the ground. A good map is **planned before it's built**: a reason for every space, a landmark that pulls the player, three scales of detail, deliberate light, and everything grounded.

Tags: *(docs)* means confirmed in Roblox docs. Other numbers are community or industry practice. Check APIs with `get_best_practices` before writing code; lighting and terrain APIs changed in 2025–2026.

## 1. Ask, then plan (before any geometry)
1. **Purpose:** what the player does here (collect, fight, explore, hang out, pass through), and whether it's a hub, a route, an arena or a destination.
2. **Feel and style:**
   - Read `My Game/Style Guide.md` first. If its "World style" covers this kind of area, follow it and skip the reference download.
   - Otherwise match `My Game/Game Idea.md` and anything already built, and pick a style from `References/World Styles.md`. Download 2–3 matching images into `References/images/world/` and **look at them**.
   - Write down what you're taking from them: shapes, palette, lighting, density. Take principles, never another game's layout or art. Save it under "World style" in `My Game/Style Guide.md`.
3. **Metrics:** measure the actual character and movement settings in the place (below).
   - For a big area whose layout isn't settled, you may **greybox** it first (plain blocks at the real metrics) and walk it before adding art. Follow the greybox rules in `CLAUDE.md`: a `Greybox` folder or `GB_` prefix, tracked in the notes, never published.
   - Build repeated structures from the asset kits in `My Game/Style Guide.md` (see `quality-3d-models`).
4. **Write a plan and show it to the user if it's bigger than one room:**
   - a top-down ASCII map with the spawn, critical path (`*`), landmarks (`!`), points of interest, loops and heights;
   - a list of areas, each with a reason to exist. Cut or merge any space without one.

## 2. Metrics (default rig; measure the real one)
- **Player:** 1 stud ≈ 0.28 m *(docs)*. The character is about 5 studs tall. WalkSpeed 16, JumpHeight 7.2, gravity 196.2 *(docs)*.
- **Jumps:** max horizontal jump ≈ 8.7 studs at default settings.
  - Easy gaps are 3–6 studs and hard gaps 7–8. **9+ is impossible.**
  - Reliable ledge climbs are 6 studs or less.
  - Recompute if WalkSpeed or JumpHeight changes: max distance = WalkSpeed × 2 × √(2·g·JumpHeight) / g.
- **Interiors:**
  - Doors and hallways at least 10 studs wide *(docs greybox)*. Doors 7–8 studs tall.
  - Ceilings 12–16 studs, so the third-person camera fits. Walls at least 10 studs tall.
- **Cover** is anything 3 studs or taller. Use one snap grid (e.g. 1 or 5 studs) and no odd offsets.
- **Scale:** exaggerate for game feel if you like, but **consistently** across the whole map.
- **Map size and spacing:**
  - About 200×200 studs per 16 players for combat; a lobby or hangout is 80–120 studs across.
  - Points of interest about 40 s of walking apart (~640 studs) in open worlds. Hub interactables within about 10 s of spawn.
  - Smaller and dense beats big and empty.

## 3. Layout rules
- **Spawn:**
  - Safe and enclosed, facing the goal.
  - Within about 5 seconds the player sees the main landmark and 2–3 things to interact with.
  - Never spawn players into combat.
- **Landmarks:**
  - Every area gets a tall, distinct silhouette (tower, statue, giant tree) the player can steer by.
  - Hide and re-reveal it from new angles as they progress.
- **Guide without arrows:**
  - Leading lines (roads, fences, cables, ridges) point at goals.
  - Openings and lit doorways pull players; arches and trees frame the goal; coins or lights act as breadcrumbs.
  - Pinch shapes funnel movement.
- **Critical path and loops:**
  - The main path is clear: wide entrance, lighting, a distinct floor material.
  - Optional content gets curved or partly hidden entrances. Shortcuts loop back.
  - Connect points of interest in **triangles, not chains**. No dead end without a reward.
- **Pacing:**
  - Alternate tight and open, high and low, busy and quiet.
  - Empty space is a deliberate rest or view, not filler.
- **Genre patterns:**

  | Genre | Pattern |
  |---|---|
  | Obby | Checkpoint every 3–5 obstacles with a safe pad; easy first stages; consistent jump vocabulary; distinct theme per stage; finish visible early |
  | Simulator | Central hub with a landmark; sell/shop/upgrade/eggs in a ring, all visible from spawn; zones behind priced gates, each a new biome; height tiers ≥30 studs apart |
  | Tycoon | Identical plots (~100×100) around a shared plaza; the build flow reads left to right; upgrades never overlap neighbours |
  | Horror | Darkness with motivated light pools (never fully black); lamps as breadcrumbs; tight corridors and blind corners; Realistic lighting style so light doesn't leak through walls |
  | Arena | 3 lanes plus cross lanes; spawns at opposite ends with 2 exits each; combat pockets with at most 3 entrances; elevation and flank routes against long sightlines |
  | Hangout | A central feature (fountain, stage) with seating clusters close together |

## 4. Build in three scales, in order
1. **Macro:** terrain forms, cliffs, big landmarks, the overall composition. Screenshots must read at this level first.
2. **Meso:** buildings, tree clusters, rock groups, routes.
3. **Micro:** props, trim, small plants, decals. These gather at edges, bases and focal points, with calm areas between.

Never fix an empty-looking map by scattering hundreds of small props. Never call one big structure in empty space finished.

- **Terrain:**
  - Sculpt real elevation, never flat plains. Paint the unplayable border first (water, cliffs), then the ground, then the paths.
  - Blend 3–4 materials per biome (e.g. rock on slopes over ~35°, mud on paths).
  - Custom terrain materials: `Terrain:SetMaterialSlot` on free slots 23–63 for per-biome looks *(docs)*. Check `get_best_practices`. Build terrain thick.
- **Vegetation:**
  - Clusters of 3–7 with ±20–30% scale and random rotation, 2–3 species per biome, undergrowth at the bases, clearings between clusters.
  - **Never** an even grid or uniform scatter.
- **Props:**
  - Group props into small scenes that tell a story (a campfire with logs, a tent and a crate).
  - Sink rocks 10–30% into the ground. Everything rests on something, and hanging things show what holds them.
- **Structure:** walls meet at corners with no gaps or flickering overlaps. Every door leads somewhere. Roofs cover their building.
- **Consistency:**
  - One art style and material set per area. Never mix realistic free models with stylized builds.
  - Each area has a dominant hue plus an accent. The goal or landmark gets the most contrast.
  - Models and props follow `quality-3d-models`.

## 5. Lighting and atmosphere (never leave the defaults)
- **`Lighting.Technology` is deprecated** *(docs)*. Use **`LightingStyle`** (Realistic or Soft) plus `PrioritizeLightingQuality`.
  - Scripts can't set these, so ask the user to set them in Lighting's Properties.
  - Use Realistic for interiors, horror and anything where local lights need shadows.
- **Always add and tune** `Atmosphere`, a custom `Sky`, `Clouds` (parented to Terrain) and a subtle `ColorCorrection`.
- **Ranges** *(docs)*:
  - Atmosphere Density 0–0.35, Haze 0–12.8, Glare 0–1. Glare needs Haze above 0.
  - Clouds Cover 0.65–0.8 for a nice sky.
- **Starting points (tune by screenshot):**

  | Mood | Settings |
  |---|---|
  | Bright stylized day | ClockTime 13–14, Brightness 2–3, OutdoorAmbient ≈ (120,120,130), Ambient ≈ (70,70,80), EnvironmentDiffuse/SpecularScale 1, Atmosphere Density 0.25–0.3 and Offset 0.2, ColorCorrection Saturation +0.1–0.2 and Contrast +0.05–0.1 |
  | Golden hour | ClockTime 17.2–17.8, Atmosphere Haze 1.5–2.5 and Glare 0.3–0.6, warm Decay, slightly warm tint |
  | Night | Brightness 0.5–1, ExposureCompensation −0.3 to −0.5, cool OutdoorAmbient ≈ (40,45,70), warm local lights (Range 12–20) for contrast. Night must stay readable |
  | Horror | Brightness 0–1, Ambient ≈ (20,20,25), dense Atmosphere with Haze 2–5, ColorCorrection Saturation −0.3, few shadowed lights |
- **Local lights:**
  - Every light has a visible source (lamp, window, fixture). Use `Shadows = false` on most lights.
  - Interiors are darker than outdoors.
- **Per-area lighting** that differs per player is tweened **on the client**.

## 6. Performance (players are mostly on phones)
- **Collision and shadows:**
  - Anchor all static parts.
  - Decorative parts: `CanCollide`, `CanTouch` and `CanQuery` off, and `CastShadow` off for small pieces.
  - MeshParts get Box or Hull `CollisionFidelity`. Big meshes collide through invisible box proxies.
- **Budget:** about 500 draw calls and 500k triangles in view on mobile (the official ceiling is 1,000 draw calls and 1M triangles *(docs)*). Measure with the render stats (Ctrl+Shift+F2); part count is the wrong measure.
- **Reuse:** reuse a few meshes and textures (same mesh + material batches). Textures 512² or smaller. Avoid overlapping transparent parts.
- **Large maps:**
  - `StreamingEnabled` with ModelStreamingBehavior Improved.
  - `Model.LevelOfDetail = SLIM` on distant landmarks so they stay visible *(docs)*.
- **Free models:** no free-model scripts. Inspect anything inserted and delete stray scripts, after asking the user.

## 7. Slop tells (any one means it isn't done)
Flat baseplate or untouched flat terrain • default lighting, sky or Atmosphere • trees in a grid or uniform scatter, one species, one size • no landmark from spawn, or spawn facing a wall • huge empty spaces with no path • floating or sunk props, root gaps on slopes • inconsistent scale (tiny doors, giant benches) • mixed art styles • SmoothPlastic everywhere, or a rainbow of saturated colors • lights with no source, or interiors as bright as outside • invisible walls with no visual edge • props not grouped • unanchored parts or junk free-model scripts • impossible or inconsistent jumps.

## 8. Verify (you must look)
Run the script checks (3, 4, 6) before taking screenshots. For an edit to one part of an existing map, capture only that spot plus the spawn view ("Check in proportion to the change" in `CLAUDE.md`).
1. **Spawn view:** `screen_capture` at eye height (spawn + about 4.5 studs) facing 4 directions. The landmark and 2–3 interactables are visible, and the lighting is not default.
2. **Overview:** a top-down and a 45° capture. Compare with the plan: clustered vegetation, a visible path network, no dead zones.
3. **Float and gap scan** (`execute_luau`): raycast down from the bottom of each prop's bounding box and flag hits more than 0.5 studs away (or no hit), except things that float on purpose. Flag wall gaps and overlapping faces.
4. **Scale and jump audit:** doors and halls against the metrics, props against a 5-stud rig, every gap under 9 studs and every ledge 6 studs or less.
5. **Reachability:** PathfindingService from spawn to every point of interest (edit mode). Walking it with `character_navigation` and trying to get out at every edge is playtesting: only if the user asked (see "No playtesting unless asked" in `CLAUDE.md`); otherwise put it on their "how to try it" list.
6. **Performance:** count unanchored parts, decorative parts that still collide, Precise-collision meshes, shadowed lights and unique mesh/texture IDs. Check the streaming settings.
7. **Console:** no errors (often from free-model scripts).
8. **Critique:** write a critique of the screenshots against the plan and the reference images, naming at least three concrete improvements. Fix them and capture again.

Report what you checked with numbers ("0 floating props, all 6 areas reachable"), the screenshot paths, and what you couldn't check.
