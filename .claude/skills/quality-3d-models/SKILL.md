---
name: quality-3d-models
description: Required process and quality bar for ANY 3D model or build in Roblox - props, furniture, buildings, vehicles, weapons, tools, characters, creatures, NPCs, pets, plants, rocks, kits - whether made from Parts/Wedges, generated with generate_mesh / generate_procedural_model, inserted from the Creator Store, or imported from Blender. Load it before placing the first part or generating the first mesh, even for a "quick" prop or a small fix to an existing model.
---

# Quality 3D models

This is a shipping game, not a prototype. The default failure is "it was created without errors, so it's done". That's not done. A model is finished only when you have **looked at it from every side, written down what's wrong, fixed it, and looked again**. Plan for at least two passes. The first version is never final.

Other cheap looks to avoid: gray default bricks, sphere-on-sphere creatures, flat unbroken walls, Neon used as decoration, and free models from five different artists side by side.

Tags: *(docs)* means confirmed in Roblox docs. Other numbers are community or industry practice. Check APIs with `get_best_practices` before writing code.

## 1. Brief (write it down before any geometry)
- **What it is and where it's seen:** in the player's hand, on a table, across a field. Detail goes where the camera gets close.
- **Real size next to the player.** 1 stud ≈ 0.28 m *(docs)*. The character is about 5 studs tall (measure the real rig). Common sizes:

  | Object | Size in studs |
  |---|---|
  | Door | 7.5–8 tall, 5–6 wide |
  | Table | ~2.7 tall |
  | Chair seat | ~1.6 tall |
  | Wall | 0.5–1 thick |
  | Building storey | 12–16 tall |
  | Weapon grip | 0.3–0.5 thick |

  Check neighbouring assets in the place; don't guess.
- **Art direction:**
  - Follow "Art direction", "Palette" and "Materials" in `My Game/Style Guide.md`. Match what's already in the game; inspect a neighbouring asset first.
  - If the Style Guide is still empty, write the style in one line (e.g. "stylized, chunky, crisp edges, warm muted palette, matte materials"). Save it there and hold every asset to it.
  - Pick one style: stylized solid-color, stylized textured, or realistic PBR. **Mixing styles is the most common cheap tell.**
- **Silhouette in one sentence:** what makes it recognizable as a black shape? If you can't say it, the design isn't ready.
- **Parts list, and how each part joins** (section 3). Name parts clearly: `Lantern_Frame`, `Lantern_Glass`.
- **Palette:**
  - 1 dominant hue family, 1–2 secondary, 1 small accent (about 60/30/10).
  - Plan value contrast: dark base, mid body, light accent.
  - Use muted colors, not default saturated BrickColors.
- **Budget** (triangles, for meshes):

  | Asset | Triangles |
  |---|---|
  | Small prop | 100–500 |
  | Medium prop | 500–2k |
  | Weapon or tool | ≤1–2k |
  | Hero vehicle or creature | 3k–10k |

  The hard cap is 20k per mesh *(docs)*. For part builds, once a prop passes about 30–50 parts, consider a mesh.

## 2. Pick the right way to make it
**Reuse first.** Check "Asset kits" in `My Game/Style Guide.md`. If a kit or existing model fits, clone and vary it instead of building new. In a big game, anything that will appear more than a few times (walls, floors, fences, lamps, trees, rocks, crates) should become a **kit**: modular pieces on a shared grid with shared pivots, built once to this bar, stored under `ServerStorage/Assets/Kits/<Kit>` (or where `My Game/Architecture.md` says), and listed in the Style Guide. Use the palette's exact RGB values, never eyeballed colors.

| Method | Use for | Avoid for |
|---|---|---|
| **Parts / Wedges / CornerWedges** | architecture, modular kits, furniture, anything that needs exact dimensions | organic shapes (they end up looking like primitives) |
| **`generate_mesh`** (Cube 3D) | single organic props, rocks, simple creatures, stylized objects | architecture, exact dimensions, hero characters, functional mechanisms, multi-part objects |
| **`generate_procedural_model`** | parametric things (stairs, fences, shelves) in many sizes | one-off hero pieces |
| **Creator Store** (`search_asset` / `insert_asset`) | only when it matches the art direction exactly | mixing authors and styles; never keep its scripts |
| **Blender** (if the user has it) | hero assets, creatures, vehicles, anything custom and curved | — |

**Generated meshes** need care:
- Prompt one simple object as color + object + distinguishing features + style words from the brief, e.g. "low-poly stylized wooden lantern, warm brass frame, flat colors, no baked lighting".
- Always give a size or bounding box and a triangle cap suited to the object. Lower the cap for a faceted look.
- Generate once, then duplicate it; never regenerate per placement.
- After generating:
  - Scale it to the player and set the pivot.
  - Set CollisionFidelity to Box or Hull, and anchor it.
  - Recolor or re-material it to the palette, or strip the generated texture and use a MaterialVariant.
- Inspect it up close for melted details, fused limbs, baked shadows and blurry textures. If it looks like a near-copy of a famous item or character, don't use it.

## 3. Construction rules
### Everything joins: no gaps, no hovering
- Every part physically meets another part or the ground. **Overlap** slightly:
  - legs go *into* the tabletop, handles *into* the body, hinges wrap the door edge, brackets go into the wall;
  - buildings sink 0.2–0.5 studs into the ground or sit on a foundation, and rocks sink 10–30% into terrain.
- Two parts that "touch" by placement math are often a hair apart and show a dark seam. Embed them instead.
- **Z-fighting:** never put two coplanar faces on top of each other. Inset or outset details by at least 0.02 studs, or truly intersect them.
- Only things meant to float (sparkles, magic orbs) may float, and you must say so.
- Where a joint should look built, show how: a collar, a peg, a bracket, a band.

### Crisp, not playdough, not default
- **No raw default boxes.** Every box gets at least one of:
  - a chamfer (wedges or corner wedges on its edges);
  - a trim strip (a thin part 0.1–0.2 thick, inset or proud);
  - a base or cap course;
  - a material change.
- **Break up flat walls** with pillars, baseboards, window frames with sills, beams, panels or vents. Give each detail a purpose ("what does this pipe do?").
- **Buildings:**
  - Show wall thickness at doors and windows.
  - Add trim at floor lines and a roof overhang. Interiors have ceilings.
- **Build in layers:** large forms carry the silhouette, then medium (frames, pillars), then small (bolts, trims). Small detail gathers at edges and focal points, not spread evenly.
- **Bevels:** small relative to the part (about 3–8% of its smallest dimension) on hard surfaces. Big soft bevels make things look inflated.
- **Repeated elements** (planks, bricks, tiles) sit on an even rhythm with deliberate variation (a chipped corner, an offset board), never a random rotation of everything.
- **Unions:** only for small one-off cut-outs. Never on walkable areas (bad collision). Set their CollisionFidelity deliberately.

### Primitives are a starting block, not the model
- An untouched sphere, cylinder or box is a placeholder. Use a raw primitive only for things that really are that shape (a coin, a barrel band).
- **Taper and asymmetry give life.** Trunks are thick at the base and thin at the top, and few real things have parallel sides. Organic things get rotation and ±10–20% scale variation; mechanical and architectural things stay symmetric and true.
- **Creatures and characters:**
  - Build along a spine with a changing cross-section (wider chest, pinched waist, tapered tail).
  - Limbs are tapered and segmented at joints, not sausages. Heads have planes: brow, cheek, muzzle, jaw.
  - Eyes, ears and horns sit in sockets or blend out of the surface.
  - Give it a pose with gesture, never a stiff symmetric block. **Sphere-on-sphere bodies are the clearest sign of a lazy model.**
  - For anything that animates, use a mesh with real limbs.
- **Proportion:** exaggerate the defining feature (chunky tires, big hands, oversized eyes). Size ratios between big, medium and small parts are roughly 3:2:1, never all the same size.
- **Flat pieces** (fins, wings, leaves, blades) need thickness, taper and a curved edge.
- **Vehicles:**
  - Wheels have enough segments to read as round, and arches wrap the wheels.
  - Ground clearance and wheelbase look plausible. Glass gets the Glass material or ~0.3–0.5 transparency.
- **Weapons and tools:** a readable silhouette with material contrast (metal blade, wrapped grip), and the handle lines up with the grip attachment.

### Color and material
- **Materials:**
  - Match the material to the real surface: Wood or WoodPlanks, Slate, Cobblestone or Brick for masonry, Concrete, Metal or DiamondPlate.
  - A stylized solid-color game may use SmoothPlastic, but deliberately, and everywhere.
  - Reflectance stays 0 on non-metals.
- **Never use default gray** (163,162,165) or raw saturated BrickColors.
- **Variation:**
  - 2–4 shades per material (±5–10% value, a slight hue shift), never one flat color across hundreds of parts.
  - Darker toward the ground and in crevices, lighter on top faces and edges. Add wear where it makes sense (grime at the base, moss, edge highlights).
- **Neon** only on real light sources (lamps, screens, signs), as thin strips.
- **MaterialVariant** (MaterialService) for custom tiling PBR materials. Set `StudsPerTile` to the object's scale, and use organic tiling on natural surfaces.
- **SurfaceAppearance** on MeshParts:
  - Albedo with no baked lighting, an OpenGL normal map, roughness and metalness (metalness is 0 or 1).
  - One grayscale texture tinted several ways saves memory.
- **Texture size:** most textures at 512 or less, minor props 256 *(docs)*. Keep texel density consistent: no 4K barrel next to flat walls.

### Technical
- **Anchor** static models.
- **Collision:** decorative parts get `CanCollide`, `CanTouch` and `CanQuery` off. Meshes get `CollisionFidelity` Box or Hull; never PreciseConvexDecomposition on decor.
- **Render and shadows:** `RenderFidelity` Automatic. `CastShadow` off on small details.
- **Pivots:** floor props pivot at the bottom, wall props at the back. Modular pieces share pivots and a grid.
- **Reuse:** import a mesh once and duplicate it. Identical mesh and material batch together, which is cheap.
- **Blender imports:**
  - Apply transforms, merge by distance and recalculate normals outward before export. Flipped normals make faces invisible.
  - Meshes must have real thickness, with no single-sided planes.

## 4. Inspect: you must look
1. **Run the audit.** Read `audit.luau` in this skill's folder, set `TARGET_PATH`, and run it with `execute_luau`. It changes nothing.
   - **FLOAT and GAP must be zero**, except for parts you name as floating on purpose.
   - DUPLICATE must be zero.
   - Fix default gray, stray Neon, Precise collision on decor, and decor that collides.
2. **Screenshots** with `screen_capture`. This full set is for new or hero assets; for small edits capture only the views that changed ("Check in proportion to the change" in `CLAUDE.md`, which also covers handing this loop to a subagent):
   - front 3/4, back 3/4, side and top;
   - a close-up of a joint at about 5 studs;
   - the model next to a 5-stud character for scale;
   - one far view (250+ studs) for silhouette.

   Lower graphics quality if a capture is too large. **Open and look at every image.**
3. **Write a critique** view by view: joints, edges, proportions, silhouette, scale, colors and values, and how it matches the brief and its neighbours. Name **at least three concrete things to improve**. "Looks good" is not a critique.
4. **Squint test:** does the silhouette read? Does the palette look cohesive? Does the focal part stand out by value?
5. **Fix, re-run the audit, re-capture.** Repeat until the critique only has nitpicks.

## 5. In context
Check it where it will be used: in the real spot in the map, at the real camera distance, under the real lighting (day and night if the game has both), next to its neighbours. Check its scale against the player, its ground contact and the art direction. Fix what shows up. If you can't check in context, say so plainly.

## 6. Slop tells (any one means it isn't done)
Default gray Plastic or untouched BrickColors • mixed art styles or toolbox models from different authors • Neon as decoration • flat walls with no trim, thickness or overhang • primitive-only creatures or trees • floating parts, seams, z-fighting • wrong scale (tiny doors, giant chairs) • identical copies with no variation • AI meshes with baked shadows, melted details or fused limbs • 50k-triangle crates or Precise collision on decor • 4K textures next to flat parts • clutter spread evenly with no focal point.

## Done means
- [ ] Brief written (size, silhouette sentence, parts and joins, palette, budget) and matches the art direction
- [ ] Audit: 0 FLOAT, 0 GAP, 0 DUPLICATE (or each listed as intentional); no default gray; Neon only on lights
- [ ] Screenshots from every side looked at; written critique; at least one improvement pass made because of it
- [ ] No untouched primitive bodies on organic shapes; hard edges crisp; flat walls broken up
- [ ] Collision, anchoring and fidelity settings correct
- [ ] Checked in context (or clearly said why not)

When reporting, give the screenshot paths and list what you'd still improve. Don't call it finished on the strength of the code.
