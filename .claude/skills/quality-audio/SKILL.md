---
name: quality-audio
description: Required process and quality bar for any sound in a Roblox game - sound effects, footsteps, hits, pickups, UI clicks, music, ambience, stingers, voice, volume settings, or adding audio assets from the Creator Store. Load it before adding the first sound, even a single click or "some background music".
---

# Quality audio

This is a shipping game, not a prototype. The default failure is one file at one pitch on every trigger, music blasting over everything, meme sounds, and silent menus and areas. Polished audio is **varied, balanced, in one style, and never silent by accident**.

Tags: *(docs)* means confirmed in Roblox docs. Other numbers are industry practice, so tune them by ear. Check APIs with `get_best_practices` (query "audio") before writing code.

## 1. Use the Audio API
Roblox recommends the **Audio API** over legacy `Sound`, `SoundGroup` and `SoundEffect` for new work:
- **2D** (music, UI, the player's own stingers): `AudioPlayer → Wire → AudioDeviceOutput`.
- **3D** (anything with a place in the world): `AudioPlayer → Wire → AudioEmitter` (parented to a part or attachment). Set `SoundService.DefaultListenerLocation`.
- **Effects** go in the chain: `AudioPlayer → AudioEqualizer / AudioReverb → AudioFader (bus) → AudioDeviceOutput`. A Wire has `SourceInstance` and `TargetInstance` *(docs)*.
- **Pitch:** use `AudioPlayer.PlaybackSpeed`, which changes pitch and speed. For pitch only, use `AudioPitchShifter`. Set the sound with `Asset` (not the deprecated `AssetId`).
- **Preloading:** `AutoLoad = true`, and wait for `IsReady` before the first play.
- **Overlapping one-shots:** use a small pool of players, or clone one per play and destroy it on `Ended`. Don't assume one player can overlap itself.
- Inserting from the Creator Store creates a legacy `Sound`. Take its asset ID and use it on an AudioPlayer.

## 2. Pick a style and a palette
- Choose **one** SFX aesthetic (cartoony, realistic, retro) and **one** music genre that fit `My Game/Game Idea.md`. If "Audio style" in `My Game/Style Guide.md` is already set, follow it; otherwise write your choice there.
- Use `search_asset` on the Creator Store. Prefer assets uploaded by **Roblox** or verified partners (APM, Monstercat, Epidemic Sound): they're licensed and won't silently fail.
- Uploaded audio is private by default. Someone else's private audio plays **nothing** in your game *(docs)*.
- Preview every asset and reject any with clipping or distortion, a long silent lead-in (it makes feedback feel laggy), watermarks or voice tags, or off-style sound.
- **No meme sounds** (bruh, vine boom, oof, airhorn) unless the game's whole identity is comedy and the user asked for it.

## 3. Sound design for game feel
- **Variants:**
  - Every frequent sound (footsteps, hits, coins, clicks, impacts) gets at least 3 variants, and 4–8 for footsteps and weapons.
  - Never play the same variant twice in a row.
- **Pitch randomization:**
  - Default ±3–6% (`PlaybackSpeed` 0.94–1.06). Footsteps and impacts can go up to ±12%. More sounds silly.
  - No random pitch on music, dialogue or UI confirm sounds.
- **Volume randomization:** small, about ×0.85–1.0.
- **Layers for important sounds** (weapon fire, explosions, big rewards, hard landings): a sharp attack (0–50 ms), a weighty body, and a tail (reverb or debris). Randomize each layer separately.
- **Limits:**
  - Cap copies of one sound playing at once: about 3–4 for impacts, 1 for a UI click.
  - Retrigger no faster than about 50–100 ms.
  - Collision sounds need a speed threshold, so resting parts don't rattle.
  - Twenty coins at once means a few staggered plays 30–60 ms apart, rising in pitch for a combo.
- **Match the visual:** small things are short and high, big things long and low. Play the sound on the impact frame (see `quality-vfx`).

## 4. Mixing
- **Buses:** route everything through category `AudioFader`s (Music, SFX, UI, Ambience, Voice) into a master with an `AudioLimiter`, then to the output. Save the player's volume settings and connect Music and SFX sliders to these faders.
- **Priority, loudest to quietest:** critical cues (damage, low health, objectives) → voice → the player's own SFX → UI → other players' and NPCs' SFX → music → ambience.
- **Starting levels** (SFX = 1.0):

  | Category | Level |
  |---|---|
  | Music | 0.2–0.4 |
  | Ambience | 0.15–0.35 |
  | UI | 0.3–0.6 |
  | Key reward or alert stingers | 0.8–1.0 |

  Roblox's own tutorial uses music at `Volume = 0.2` *(docs)*.
- **Headroom:** don't push `Volume` far above 1 to rescue a quiet asset; swap the asset instead. Roblox doesn't normalize uploads, so match levels by ear.
- **Ducking:** big moments and dialogue lower music and ambience by about 3–8 dB, going down in about 50–200 ms and back up over 0.5–1.5 s. Use a sidechain `AudioCompressor` (wire the trigger into it with `TargetName = "Sidechain"`) *(docs)* or tween the bus.
- **Phone speakers:** they play almost nothing below about 200–300 Hz. Important sounds need mid and high content, or an explosion that's all bass is silent on a phone.

## 5. Spatial audio
- **3D:** anything in the world (doors, NPCs, weapons, other players, machines, waterfalls, pickups in the world).
- **2D:** music, UI, narration, and the player's own reward stingers.
- **Fade-out distance:** every emitter fades to 0 at a finite distance, using a custom attenuation curve such as `{0:1, 20:0.8, 40:0.4, 80:0}` *(docs example)*.

  | Sound type | Fades out by |
  |---|---|
  | Small props | 30–60 studs |
  | Machines, waterfalls | 80–150 studs |
  | Explosions, gunfire | 200–400 studs |
- **Reverb:** caves, halls and interiors get more reverb than outdoors. Either:
  - `SoundService.AcousticSimulationEnabled`, which is automatic but can be costly, so check FPS; or
  - a per-area `AudioReverb` switched on the client by zone.

## 6. UI sounds
- **What gets a sound:** press, panel open and close (close softer), tab switch, purchase success, error, notification, toggle, reward or level-up, countdown ticks.
- **Hover:** desktop only, very quiet or none.
- **One palette:** same family and timbre, and clicks under 150 ms. Confirm sounds go up in pitch, cancel and error go down. Only rewards are big.
- UI sounds are 2D, quieter than gameplay, and never loop.

## 7. Music and ambience
- **Ambience beds:**
  - Every area has a quiet looping ambience bed (wind, birds, room tone, hum). Accidental silence sounds broken.
  - Add sparse random one-shots on top, e.g. a bird every 8–25 s, with random position, pitch and volume.
- **Crossfades:**
  - Never hard-cut. Music crossfades over 1–3 s and ambience over 2–4 s: start the new one, then fade the old one.
  - Music must not restart on respawn.
- **Seamless loops:** listen across the loop point twice. Use `LoopRegion` to skip an intro if needed.
- **Adaptive music:**
  - States (explore, combat, boss, victory) crossfade into each other. Victory and defeat get short stingers with the music ducked.
  - Rotate 2–4 tracks per mood. One song looping forever wears people out.
- **Silence on purpose** (before a boss, after a death) is fine. Silence by accident is not.

## 8. Slop tells (any one means it isn't done)
Same file and pitch every time • clipping, or one sound far louder than the rest • meme sounds • silent menus or areas • no footsteps or UI clicks • music hard-cuts or restarts on respawn • audible loop seams • one song forever • mixed styles (8-bit coin plus realistic gun plus orchestra) • stacked sound spam • 3D sounds heard across the whole map • world sounds played in 2D • music drowning gameplay cues • silent lead-ins • private IDs that play nothing • a bass-only mix that disappears on phones.

## 9. Verify
1. **Audit** with `execute_luau`:
   - Every AudioPlayer has an `Asset` and reaches a device output through Wires.
   - Every emitter's attenuation reaches 0.
   - Frequent sounds have variants or random pitch, plus a cap.
   - Music is 0.4 or less relative to SFX, and the master has a limiter.
   - Every button has a sound.
Steps 2-4 need play mode, so do them only if the user asked you to playtest (see "No playtesting unless asked" in `CLAUDE.md`). Otherwise add them to the "listen for" list below.
2. **Playtest:** `IsReady` becomes true, and the console shows no failed-asset errors.
3. **Spam test:** spam actions for 2 minutes and listen for clipping, stacking or machine-gun repetition.
4. **Walk every zone:** each one has an ambience bed and crossfades on entry.
5. **Phone check:** check a phone profile in the Device Simulator if you can.
6. **Asset check:** every asset is from Roblox, a partner or the user, or is permissioned for this experience.

You can't hear the result yourself. Say so, and give the user a short "listen for" list (clicks, footsteps, music level, loop seams) to check by ear.
