# World and level style references

Polished environments and level layouts grouped by art style and by genre layout. Many are Roblox builds (marked **Roblox:**), which proves the look works in Studio. Claude uses these before building any map (see the `quality-world` skill). **Learn the principles. Never copy another game's layout, art or branding.**

## How Claude uses this file
1. Pick the art style and layout that fit `My Game/Game Idea.md`, or match what's already built.
2. Download 2–3 images from each into `References/images/world/<style>/`. That folder is gitignored: the images belong to their creators and stay on this computer.
   ```
   curl -L -A "Mozilla/5.0" --create-dirs -o "References/images/world/<style>/<name>.<ext>" "<image URL>"
   ```
3. Look at them with Read. Write down what you're taking: shapes, palette, lighting, density, composition and how the space guides the player.
4. When the build is done, compare your screenshots with the references honestly.

If a link has died, open its credit page and pick the image from there. **Level Design Book** images are listed by page only (their image links expire): open the page and look at its diagrams. **Roblox game galleries** are listed by universe ID; get current images from `https://thumbnails.roblox.com/v1/games/multiget/thumbnails?universeIds=<id>&countPerUniverse=12&size=768x432&format=Png`.

---

# A. Art styles

## 1. Stylized low-poly / chunky
**Look:**
- Faceted or flat-shaded shapes with big readable silhouettes, and limited saturated palettes (2–3 greens, warm earth, one accent).
- Vegetation in clumps; terrain shaped into plateaus and cliffs, never flat.
- Soft sun and a strong sky gradient.

| Reference | Image | Take from it |
|---|---|---|
| Low-poly stylised environment | https://cdna.artstation.com/p/assets/covers/images/039/823/102/large/rafal-urbanski-rafal-urbanski-artstation.jpg | Faceted cliffs as a backdrop wall, stepped grass ledges, tree clumps |
| Temple islands | https://cdnb.artstation.com/p/assets/images/images/015/529/861/large/anssi-kolmonen-f992e543-b342-48a4-bd7e-b14f4da07d4b-scaled.jpg | Island cluster with one hero landmark, stilt docks |
| Hidden valley | https://cdnb.artstation.com/p/assets/covers/images/009/837/689/large/madalin-croitoru-daylight-11.jpg | Foreground, midground and background layers; a path leads to the focal house |
| **Roblox:** Tropical lobby | https://cdnb.artstation.com/p/assets/covers/images/078/027/533/large/guilherme-goncalves-riesc-guilherme-goncalves-riesc-thmb.jpg | Circular plaza, looping sand paths, props pushed to the edges |
| **Roblox:** Floating island map | https://cdna.artstation.com/p/assets/images/images/090/475/864/large/jvmm-stylized-map.jpg | Thick cliff "skirts" under islands, terrain tiered on several levels |
| **Roblox:** Tropical hut | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/f/2/1/2/f21213326292409faeaa2fac9d37f58850febc18.jpeg | Sculpted dunes, bold palms, strong sky |

Credits: artstation.com/artwork/D5eXOy, /dOaxyX, /nkgx6, /bl6JZk, /XJvV5w; devforum.roblox.com/t/5003454

## 2. Detailed micro-voxel / blocky (not basic Minecraft)
**Look:**
- Small voxels, so curves become stepped but rich.
- Many small details per facade (signs, AC units, vines, cables).
- Warm light and dense vertical layering.

| Reference | Image | Take from it |
|---|---|---|
| Onsen street, day | https://cdna.artstation.com/p/assets/images/images/034/203/344/large/adrien-cantone-sd1-4.jpg | **The best example.** 30+ details per facade and a rhythm of street furniture |
| Onsen street, night | https://cdna.artstation.com/p/assets/images/images/034/272/708/large/adrien-cantone-sn1-4.jpg | The same scene lit with warm windows against cool ambient light |
| Japan neon strip | https://cdna.artstation.com/p/assets/images/images/014/041/740/large/arturo-serrano-japan01.jpg | Dense signage and a skyline of varied heights |
| Jungle ruins | https://cdnb.artstation.com/p/assets/covers/images/048/053/259/large/mohammed-safa-mohammed-safa-thumbnail.jpg | Blocky masses broken up with overgrowth, waterfalls and clouds |
| Blocky landscape | https://cdna.artstation.com/p/assets/images/images/024/823/324/large/vincent-grenfeldt-peraldon.jpg | Carved cliffs, lake basins, small structures nested in the terrain |
| Cliff tower | https://cdnb.artstation.com/p/assets/images/images/101/256/919/large/luis-rebollar-y-artiguez-renderfinalreduced.webp | One landmark with strong silhouette and vertical stacking |

Credits: artstation.com/artwork/QrwQkL, /d86zxX, /3odXk2, /vJy8D6, /vd6Qd, /P4on1Z

## 3. Semi-realistic / PBR
**Look:**
- Real proportions, PBR materials and dense layered foliage.
- Atmosphere and fog for depth, motivated light with soft shadows, and restrained natural color.

| Reference | Image | Take from it |
|---|---|---|
| **Roblox:** Paris street | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/0/9/5/0/09508505e185ce49eac6c56b1e4ac7788cf87b98.jpeg | Facade rhythm (cornices, balconies), shopfronts, believable street scale |
| **Roblox:** Siberia valley | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/a/3/4/5/a3452398d40a11210543908c29197f67c4e2a2e0.jpeg | A road carving through terrain, haze separating mountain layers |
| **Roblox:** Snow forest | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/a/f/f/5/aff539e4cabeca7f89190e1cf0a472a22796db1e.jpeg | Depth from repeated trunks plus cold fog |
| **Roblox:** Autumn forest | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/6/1/a/e/61ae0357d714a8ad45ff3b485427e6c57e693541.jpeg | Mixed species, undergrowth, mossy rocks, light shafts |
| **Roblox:** Mall interior | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/0/e/d/a/0eda2a5e071de197215ab5d7eb90a400e09ae0a4.jpeg | Fixtures as light sources, glossy floor, column grid |
| **Roblox:** Church interior | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/3/e/3/9/3e39fb31722eda0497e90de43fdbaaa1558370d9.jpeg | Warm window light raking across carved wood, a strong focal axis |
| **Roblox:** Custom terrain (official Roblox) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/7/7/1/a/771a8be6a4df9135b52bb94a89e21bd85c932bc7.jpeg | Sculpted mountains with blended materials |
| **Roblox:** Apartment interior | https://cdna.artstation.com/p/assets/images/images/101/385/040/large/kylez-robloxscreenshot20260806-081659069.webp | Furniture zoning, pendant lights |
| **Roblox:** Brick city street | https://cdnb.artstation.com/p/assets/images/images/103/750/409/large/quaternion-rg0nmklmh7i2-acfzq7lk14u8fgiaur1tftdvucs0oyikkslhtxktmnozyneop9ivakvn4zrq60qcggbou0fobf-ag29g42r1zzdfiklj5z2h-y3mo6fzfetopbpmavlqajw7kuyq-x6yzymq0w6yrb3m8pb8-rzbesela9faquztmbxv8n-g2sb9bhur9-8.jpg | Fire escapes, street-lamp rhythm, a taxi for scale |

Credits: devforum.roblox.com/t/5023061, /4984853, /4893479, /4976449, /4988059, /4950620; artstation.com/artwork/vz285x, /Baag06

## 4. Cozy / cute / pastel
**Look:**
- Rounded, exaggerated shapes (puffy roofs, chubby trees), warm pastels, soft warm light and lit windows.
- Small clutter close to paths, and intimate plazas instead of open fields.

| Reference | Image | Take from it |
|---|---|---|
| **Roblox:** Stylized village | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/5/a/9/c/5a9c82848db0f4505c9fa6f38ce8f7cf263045a9.jpeg | Fat trees, timber houses, flowers lining paths. Very achievable in Roblox |
| European village street | https://cdna.artstation.com/p/assets/covers/images/098/538/848/large/stylarts-stylarts-thumb-artstation.webp | Facade variety, shutters, hanging signs |
| Halloween village, night | https://cdna.artstation.com/p/assets/images/images/083/073/966/large/saloni-mathur-render.jpg | Cozy at night: warm lanterns against a purple sky |
| **Roblox:** Pastel sleepy world | https://cdnb.artstation.com/p/assets/images/images/091/484/391/large/maxflubber-3.webp | Soft lilac and pink, rounded props, clouds |
| **Roblox:** Cartoony café interior | https://cdnb.artstation.com/p/assets/covers/images/077/702/235/large/civan-mert-turhan-civan-mert-turhan-robloxscreenshot20240704-174402772.jpg | Detail density for a cozy interior |

Credits: devforum.roblox.com/t/4844086; artstation.com/artwork/98AkxN, /x3Zqlm, /1NQrgq, /1xKVJL

## 5. Fantasy adventure
**Look:**
- Vertical layered landmarks (towers, arches, floating rocks) with magical accent colors (cyan crystals, purple).
- Lush foliage, and paths winding toward landmarks visible in the distance.

| Reference | Image | Take from it |
|---|---|---|
| **Roblox:** Fantasy spawn hub | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/1/a/a/2/1aa2fddff7215993ac93174cd44ddec73e087da2.jpeg | **The best Roblox hub.** Rune spawn circle with labelled shops around it, ruined spires on the skyline |
| **Roblox:** Snow fort plaza | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/7/7/7/2/7772a3feddc2d27567a1fdaf252d9dee94a92427.jpeg | Banners and braziers framing a stone plaza |
| Islands of farms | https://cdna.artstation.com/p/assets/images/images/078/767/100/large/sviatoslav-gerasimchuk-farmland-3-v.jpg | Floating islands, patchwork fields, waterfalls off the edges |
| Magic forest island | https://cdnb.artstation.com/p/assets/images/images/078/773/475/large/sviatoslav-gerasimchuk-magic-forest-s.jpg | A different biome in the same style |
| Isometric floating islands | https://cdnb.artstation.com/p/assets/images/images/035/356/779/large/leila-demarchi-isoislands-final.jpg | How the islands connect |
| Floating continent (concept) | https://cdna.artstation.com/p/assets/images/images/006/602/480/large/dian-k-tjandra-3-raytoh-floating-continent.jpg | Scale and silhouette |
| Autumn countryside | https://cdnb.artstation.com/p/assets/covers/images/087/094/941/large/hui-hui-autumncountryside-logo.jpg | Orange, gold and teal palette; cottage, bridge, mountains |

Credits: devforum.roblox.com/t/4844086; artstation.com/artwork/8Bl1Yw, /3EoLrB, /5XqBzz, /DybAO, /1N3r9e

## 6. Sci-fi / futuristic
**Look:**
- Hard-surface panels and a clean neutral base with 1–2 glowing accents. Modules repeat, and light comes from strips and screens.
- Neon cities: stacked signs, wet ground, haze.

| Reference | Image | Take from it |
|---|---|---|
| Clean sci-fi lab | https://cdnb.artstation.com/p/assets/images/images/057/917/949/large/p_eyes-png-ready11-copy.jpg | Ceiling light patterns, glass tubes, cable runs |
| Lab corridor | https://cdnb.artstation.com/p/assets/images/images/012/778/361/large/mikhail-evstafyev-16.jpg | Modular wall panels |
| Station hub room | https://cdna.artstation.com/p/assets/images/images/050/979/778/large/sara-ashraf-highresscreenshot00032.jpg | Circular centrepiece, ring of panels |
| Stylized outpost | https://cdnb.artstation.com/p/assets/images/images/036/108/199/large/marlon-epes-scifi-clip-02-0113.jpg | Orange and teal on an alien desert |
| Neon night city | https://cdnb.artstation.com/p/assets/covers/images/078/549/425/large/thunder-cloud-studio-thunder-cloud-studio-cybernightcity-projectthmbnail.jpg | Elevated roads, sign stacks, magenta and cyan |
| **Roblox:** Sci-fi prison | https://cdnb.artstation.com/p/assets/images/images/089/174/921/large/dicly-hustle1.jpg | Orange strips on dark, multi-level catwalks |
| **Roblox:** Neon crossing | https://cdnb.artstation.com/p/assets/images/images/088/273/781/large/maxflubber-9.jpg | A neon city that works in Roblox |

Credits: artstation.com/artwork/zDaLvD, /9GYnW, /6b2Om0, /q9X6OR, /yDwL0J, /AZWz9q, /rl5bze

## 7. Horror / dark
**Look:**
- Low light with a few motivated sources (a single bulb, a lantern, a red glow).
- Fog hides distance. Desaturated or tinted palettes.
- Long, repeating corridors, and silhouettes read against fog.

| Reference | Image | Take from it |
|---|---|---|
| **Roblox:** Backrooms corridor | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/7/b/4/7/7b475d88f06fadbfbc75787b0752d57a04422639.jpeg | Liminal walls, sparse fluorescents |
| **Roblox:** Megalophobia | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/5/7/1/0/5710399a4e6b07bf61e5ce4d60a4fab11325e5f7.jpeg | Dread from scale alone, with no darkness |
| **Roblox:** Fog field | https://cdna.artstation.com/p/assets/images/images/103/785/056/large/fango-handerancarts-berkay-srmtl-studio-112967618-78347986896900-1749513448633.webp | Fog plus one distant landmark silhouette |
| **Roblox:** Red fog lobby | https://cdnb.artstation.com/p/assets/images/images/081/037/719/large/max-6.jpg | Monochrome red grade, gothic silhouettes |
| **Roblox:** Mine shaft | https://cdna.artstation.com/p/assets/images/images/103/698/822/large/miksa260522-01-shaft-station.webp | One practical light, rails leading into the dark |
| **Roblox:** Basement | https://cdna.artstation.com/p/assets/images/images/100/039/906/large/encryptzdz-screenshot-2026-06-17-130547.webp | Bare bulbs, clutter, low ceiling |
| **Roblox:** DOORS hotel (universe 2440500124) | gallery API above | Lounge lit only by a fireplace and lamps |

Credits: devforum.roblox.com/t/4999042, /4846752; artstation.com/artwork/xdOzO1, /XJanLL, /P44LR3, /yA0JR3

## 8. Anime / vibrant
**Look:**
- Saturated sky blues and greens, big cumulus clouds, clean color blocks without texture noise.
- Japanese vernacular (utility poles, tiled roofs, torii). Bright light with colored shadows.

| Reference | Image | Take from it |
|---|---|---|
| Anime suburban road | https://cdna.artstation.com/p/assets/covers/images/039/054/138/large/jaume-rovira-llorca-jaume-rovira-llorca-thumbunreal.jpg | Power lines, mirrors, signage, sky |
| Anime countryside | https://cdna.artstation.com/p/assets/covers/images/095/429/050/large/kurbanov-maxim-kurbanov-maxim-highresscreenshot00004.webp | Rice fields, a road, lush hills |
| **Roblox:** Anime battleground town | https://cdna.artstation.com/p/assets/images/images/083/460/208/large/maxflubber-4.jpg | Japanese street, pastel paving, cherry trees |
| **Roblox:** Anime kingdom | https://cdnb.artstation.com/p/assets/images/images/081/464/229/large/maxflubber-5.jpg | Lantern banners in a fantasy village |
| **Roblox:** Anime open world | https://cdna.artstation.com/p/assets/images/images/102/907/600/large/quaternion-maxflubber-5-cleanup.webp | A town nested in pines |

Credits: artstation.com/artwork/GaRPgB, /4N0Eb1, /XJbnPD, /gRwkLG, /ay0r2X

---

# B. Layouts (how spaces guide the player)

## Obby / platformer
Gaps set to the measured jump, difficulty in a rhythm (easy, medium, hard, rest), checkpoints on wide pads. The course reads as one continuous ribbon you can see ahead, with hazards colored differently from safe ground.

| Reference | Image | Take from it |
|---|---|---|
| Psychonauts 2 jump metrics level | Level Design Book: https://book.leveldesignbook.com/process/blockout/metrics | Gaps labelled by jump type and difficulty: calibrate to the jump arc |
| Mario 64 clay model | https://book.leveldesignbook.com/process/layout | A spiral path up a central mountain, goal visible from the start |
| **Roblox:** Rainbow obby, aerial | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/c/a/a/6/caa6058d697a2f1c15b12db151e8e72fa5dbc0ed.jpeg | A color-coded course snaking out from a hub |
| **Roblox:** Rainbow obby, plaza | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/c/e/4/9/ce494b9df4eea6b540a15000881996c8ce4f001b.jpeg | Central plaza visible from everywhere |
| **Roblox:** Vertical obby tower | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/f/b/b/b/fbbbc689a4a13d8f24a1c255f1e8a5e5e0cc5272.jpeg | A color theme per section; glowing platforms read against the walls |
| **Roblox:** Obby race lobby | https://cdnb.artstation.com/p/assets/images/images/083/460/261/large/maxflubber-1.jpg | Start gate as the focal point |

## Simulator / tycoon hub and spawn
A circular plaza at spawn with shops, upgrade and sell stations on its rim, each labelled and color-coded. Clear sightlines to each zone gate. Zones fan out, paths loop back, and islands are bounded by water or cliffs.

| Reference | Image | Take from it |
|---|---|---|
| **Roblox:** Fantasy hub (also in Fantasy) | https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/5X/1/a/a/2/1aa2fddff7215993ac93174cd44ddec73e087da2.jpeg | Every service visible from spawn |
| **Roblox:** Simulator island, top-down | https://cdna.artstation.com/p/assets/images/images/073/280/570/large/outmou-screenshot-2024-03-01-125939.jpg | Ring road loop, pond centrepiece, bordered edges |
| **Roblox:** Simulator, aerial | https://cdnb.artstation.com/p/assets/images/images/045/856/615/large/wigglesdev-robloxscreenshot20220115-191353398.jpg | Hub and zones bounded by forest |
| **Roblox:** Biome zones under domes | https://cdnb.artstation.com/p/assets/images/images/102/979/559/large/quaternion-johndevlp-robloxscreenshot20260927-210951720.webp | Progression you can read at a glance |
| **Roblox:** Street-axis hub | https://cdnb.artstation.com/p/assets/images/images/081/037/577/large/max-6.jpg | Welcome arch at the end, signed shops along both sides |
| **Roblox:** Carnival hub | https://cdnb.artstation.com/p/assets/images/images/091/483/837/large/maxflubber-1.webp | A ferris wheel as the landmark to orient by |
| **Roblox:** Jungle ruin lobby | https://cdnb.artstation.com/p/assets/images/images/102/952/361/large/kit-robloxscreenshot20261004-160354951.webp | Amphitheatre centre, braziers marking exits |

## Combat arena
Loops around a central obstacle or power position, symmetrical for PvP. Cover creates front lines. 2–3 lanes, with spawns separated by mass that blocks sightlines.

| Reference | Image | Take from it |
|---|---|---|
| Arena typology diagram | https://book.leveldesignbook.com/process/layout/typology | Ring circulation around a core, multiple exits |
| Combat fronts (GDC 2016) | https://book.leveldesignbook.com/process/combat | How cover placement creates front lines |
| Halo Blood Gulch | https://book.leveldesignbook.com/process/combat | Symmetrical canyon, bases at each end |
| Overwatch Busan art pass | https://cdnb.artstation.com/p/assets/covers/images/033/253/083/large/thiago-klafke-thiago-klafke-thumbnail-artstation-busancity.jpg | Readable cover silhouettes, a skyline that tells you where you are |
| **Roblox:** RIVALS (universe 6035872082) | gallery API above | Clean pale walls, high-contrast players: readability first |

## Open world with landmarks
Named areas on a bounded island, with one big landmark visible from everywhere. A road loop with spokes out to points of interest, and difficulty rising toward the edges.

| Reference | Image | Take from it |
|---|---|---|
| Disneyland hub map (1963) | https://book.leveldesignbook.com/process/blockout/wayfinding | Hub and spoke: a castle "weenie" at the hub, themed lands around it |
| Open-world pacing map | https://book.leveldesignbook.com/process/preproduction/pacing | Density and difficulty heat map |
| Warzone Caldera map | https://cdnb.artstation.com/p/assets/images/images/054/722/611/large/james-van-horn-featured-call-of-duty-warzone-pacific-caldera-full-map-and-locations.jpg | Bounded island, named points of interest, road network |
| Far Cry 6 POI paintover | https://cdna.artstation.com/p/assets/covers/images/086/785/922/large/christopher-babic-christopher-babic-01-f1-poi-10-fishingcenter-001a-2021.jpg | How a pro marks up a landmark area |

## Top-down layout vocabulary
Level Design Book pages with diagrams:
- **Lanes:** three-lane structures (Dust2 vs League of Legends): https://book.leveldesignbook.com/process/preproduction/pacing
- **Layout types:** linear, loop, branching, hub; a paper plan vs the built map; the Valve whiteboard with numbered beats: https://book.leveldesignbook.com/process/layout

---
*Find more:* artstation.com (search "roblox" plus a style; CDN image links download fine), DevForum builder portfolio threads, and The Level Design Book (book.leveldesignbook.com).
