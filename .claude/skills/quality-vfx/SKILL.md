---
name: quality-vfx
description: Required process and quality bar for any visual effect or game-feel work in Roblox - particles, beams, trails, hit effects, abilities, explosions, pickups, auras, highlights, screen flashes, camera shake, hit-stop, damage numbers, impact lights, post-processing pulses. Load it before creating the first ParticleEmitter or effect script, even for a "quick sparkle".
---

# Quality VFX and game feel

This is a shipping game, not a prototype. The default failure is a Neon ball that fades out, or the default sparkle texture with constant size. Every effect must read clearly, match the art style, have timing, and be paired with a sound.

Numbers marked *(docs)* come from Roblox Creator Docs. The rest are industry rules of thumb, so tune them by eye. Check exact property names with `get_best_practices` or the API reference if anything errors.

## 1. Brief (before building)
- **What gameplay moment is this?** A basic hit, a big ability, a pickup, a telegraph? The effect's size and brightness must match how important the moment is. A basic hit never looks like an ultimate.
- **Art style.** Match the game: hard-edged, stepped shapes for stylized or low-poly; soft smoke for realistic. Never put photo textures in a stylized game.
- **One dominant hue** chosen for meaning (heal green, frost blue, fire orange-red). Add a small, desaturated accent if needed. Stay within the game's palette.
- **One clear primary shape:** a ring, slash arc, burst star or cone.

## 2. Timing: three beats, unevenly spaced
| Beat | Duration |
|---|---|
| Anticipation / telegraph | 0.1–0.4 s (up to ~1 s for boss telegraphs) |
| Impact flash | 0.05–0.15 s, reaching peak brightness in the first 25% of the effect |
| Dissipation | 0.3–1.0 s, a smooth fade |

Most combat effects are gone within about 1.5 s. Nothing lingers past 2 s.

## 3. Layers (each with its own timing)
1. **Core flash:** very short, additive (`LightEmission = 1`).
2. **Glow:** a soft sprite and/or a short-lived PointLight.
3. **Main shape:** slash arc, shockwave ring or Beam.
4. **Sparks / debris:** fast, with drag and gravity, stretched into streaks.
5. **Smoke / dust:** slow, `LightEmission = 0`, lingers longest but fades.
6. Optional ground decal or scorch mark.

Telegraphs for enemy attacks show the **exact** danger area (a ground ring that fills up), not generic sparkles. Effects must never hide the target, hitboxes or UI.

## 4. Particle craft
- **Never use the default texture.** Make purpose-built textures with `generate_texture`: grayscale on black or with alpha, so `Color` can tint them.
- **Flipbooks** for fire, explosions and smoke:
  - Set `FlipbookLayout` (Grid2x2/4x4/8x8) and `FlipbookMode`. `OneShot` plays across each particle's life, which suits impacts.
  - The texture size must divide evenly by the grid *(docs)*. Leave padding around each frame.
  - Phones with little memory switch flipbooks off *(docs)*, so the effect must still read without them.
- **Curves, not constants.**
  - Size, for a puff that grows: `(0, 0.3), (0.15, 1), (1, 1.4)`. For a spark that shrinks: `(0, 1), (1, 0)`.
  - Transparency: fade in over the first ~5–10% and fade out over the last 30–50%, e.g. `(0,1), (0.05,0), (0.6,0.3), (1,1)`. It must end at 1.
- **Ranges, not single values:**
  - Lifetime, e.g. 0.3–0.6.
  - Rotation −180 to 180, RotSpeed −90 to 90.
  - Sparks: Speed 30–60 with `Drag` 3–6 (drag is a speed half-life *(docs)*), so they shoot out and then hang.
  - Debris: `Acceleration` (0, −30, 0). Smoke: a gentle rise, (0, 2, 0).
- **Blending and lighting:**
  - Additive (`LightEmission = 1`) for fire, energy and flashes. Use 0 for smoke and dust.
  - **Always set `LightInfluence` explicitly.** It defaults to 0 with `Instance.new` and to 1 when inserted in Studio *(docs)*. Use 0 for glowing effects and about 1 for smoke and dust.
- **Sparks are streaks:** `Orientation = VelocityParallel` plus `Squash` (check the sign in the docs).
- **`ZOffset`** (studs toward the camera) keeps the core in front of the smoke.
- **Bursts:** for one-off hits, keep `Enabled = false` and call `:Emit(n)`. Use `Rate` only for ongoing effects (auras, fire, rain). A single emitter is limited to 400/s, or 100/s on mobile *(docs)*.
- **Ring shockwaves:** `Shape = Disc`, `ShapeStyle = Surface`.
- **Attachments:** parent emitters to Attachments. Store each effect as a template in ReplicatedStorage and clone it to the hit point.
- **Beams** (lasers, lightning, tethers):
  - Taper `Width0`/`Width1`, curve with `CurveSize0`/`CurveSize1`.
  - Use `TextureSpeed` for flowing energy, fade both ends with Transparency, and set `FaceCamera`.
- **Trails** (sword swings, projectiles): Lifetime 0.1–0.3 s and Transparency 0 → 1 along the trail. Enable them only during the active swing frames.
- **Highlight:**
  - Use it for a hit flash: FillTransparency 0.3 → 1 over about 0.15 s.
  - Toggle the properties; don't create and destroy Highlights. The limit is 255 at once *(docs)*.

## 5. Game feel (juice)
- **Hit-stop:**
  - ~30 ms for a light hit, 50–120 ms for a normal hit, up to 200 ms for a finisher.
  - Freeze only the attacker and target (`AnimationTrack:AdjustSpeed(0)`, emitter `TimeScale = 0`), never the whole game.
- **Camera shake:**
  - 0.1–0.5 studs or 0.5–2°, decaying exponentially over 0.15–0.4 s.
  - Use one "trauma" value that hits add to, scaled by impact and distance. A kick away from the source beats random shake.
- **Tweens:**
  - `Quad`/`Quint`/`Exponential` with `Out` for pop-ins, `Back` with `Out` for overshoot, `In` for exits.
  - 0.08–0.25 s for UI, 0.3–0.6 s for world objects.
  - Never use Linear on anything visible.
- **Squash and stretch** on hits and pickups: (1.2, 0.8, 1.2), then back with `Back`/`Out` over about 0.2 s.
- **Damage numbers:**
  - Use a BillboardGui. Scale 0 → 1.2 → 1 in about 0.15 s, rise 2–3 studs, fade over 0.5–0.8 s, then destroy.
  - Add random horizontal jitter. Crits get bigger text in a different color.
- **Screen flash:** for big moments only. Peak transparency about 0.6–0.8, lasting 50–100 ms.
- **Sound:** every visual beat gets a sound, played on the impact frame (within about 50 ms), with pitch varied ±5–10%. See `quality-audio`.

## 6. Lighting and post-processing
- **Impact light:** a PointLight with Range 8–16, Brightness 2–5, in the core's color, `Shadows = false`. Tween it to 0 over 0.1–0.3 s, then destroy it. It looks best with `Lighting.LightingStyle = Realistic`. `Lighting.Technology` is deprecated, and scripts can't set LightingStyle, so ask the user to set it in Properties.
- **Bloom:** Threshold high (~0.9–1), Intensity ~0.3–1, Size ~20–30. A low threshold that makes the whole scene glow is slop.
- **ColorCorrection pulses** (red at low health, desaturate on hit): put them on the **camera, client-side**, so only that player sees them. Then tween back.
- **Blur** is for menus only. Keep DepthOfField and SunRays subtle.

## 7. Performance and networking
- **The server decides, clients draw.**
  - The server confirms the hit and fires a RemoteEvent (UnreliableRemoteEvent is fine for cosmetics) with an effect id and position. Clients clone the template.
  - The attacking client may play its own effect immediately.
  - Never let a client trigger effects for other players directly.
- **Budget:** a hit burst of about 5–30 particles in total. A few large, well-textured particles beat hundreds of tiny ones, because overdraw is the main GPU cost.
- **Cleanup:**
  - Every spawned effect is destroyed with `Debris:AddItem(fx, maxLifetime + 0.1)`.
  - For continuous emitters, disable them first and destroy them after their longest Lifetime.
- **Limits:** skip effects beyond about 150–200 studs. Cap how many can stack when a player spams an action.

## 8. Slop tells (any one means it isn't done)
Default sparkle or white-square texture • Neon spheres as "energy" • constant size or transparency (popping) • identical lifetime and speed on every particle • whole-scene bloom • additive smoke • off-palette rainbow colors • no anticipation, no peak • lingering effects or emitters never destroyed • `Rate` used for one-off hits • constant or long camera shake • a screen flash on every hit • linear tweens • no sound, or sound on the wrong frame • effects covering the target • effects built on the server that lag behind the action.

## 9. Verify (you must look)
1. **Property audit** with `execute_luau` over all emitters, beams and trails. Flag:
   - the default texture;
   - single-keypoint Size or Transparency, or Transparency that doesn't end at 1;
   - Lifetime with Min equal to Max, or over 2 s for combat effects;
   - Rate over 100;
   - additive smoke, or LightInfluence not set;
   - Neon parts used as effects.
Steps 2-4 and 6 need play mode, so do them only if the user asked you to playtest (see "No playtesting unless asked" in `CLAUDE.md`). Otherwise trigger the effect from an edit-mode `execute_luau` call for step 2 where possible, and give the user the rest as things to watch for.
2. **Frame by frame:** trigger the effect and `screen_capture` at about 0, 0.05, 0.15, 0.3, 0.6, 1.0 and 2.0 s (or use `video_capture`). For a tweak to an existing effect, the peak and 2 s frames are enough ("Check in proportion to the change" in `CLAUDE.md`). Look for a visible wind-up, a peak in the first quarter, a clean fade, and nothing left at 2 s. Write a short critique and improve at least once.
3. **Leak check:** count `workspace` descendants before triggering 20 times and 5 s after. The counts must match.
4. **Spam test:** trigger 10 times per second for 5 s. FPS stays stable and stacking is capped.
5. **Readability:** check against bright and dark backgrounds, with Bloom on and off. The target stays visible.
6. **Mobile:** use the device simulator at low graphics quality. The effect still reads.

Report what you checked, with the image paths, and anything you couldn't check.
