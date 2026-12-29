# Action roguelite with story: color, UI, and environments

30 entries. Read the index, then only the entries you need. Entries 1 to 10 cover color, 11 to 20 UI, 21 to 30 environments and light.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Reserve top saturation and brightness for threats](#01-reserve-top-saturation-and-brightness-for-threats) | You are setting colors for backgrounds, platforms, and enemies in any combat arena. |
| 02 | [Break a calm palette with one hazard color](#02-break-a-calm-palette-with-one-hazard-color) | You are designing a new region's palette and choosing the color of its traps and interactions. |
| 03 | [Give each region its own color signature](#03-give-each-region-its-own-color-signature) | You are planning the regions of a connected world or the stages of a roguelite. |
| 04 | [Color your shadows instead of graying them](#04-color-your-shadows-instead-of-graying-them) | You are building a gothic or dark world and it is sliding toward gray and brown. |
| 05 | [Lock one color to each combat verb](#05-lock-one-color-to-each-combat-verb) | You are defining colors for parryable attacks, unparryable attacks, energy, and poison. |
| 06 | [Make the hero readable in every biome](#06-make-the-hero-readable-in-every-biome) | You are choosing the hero's colors and testing them in the game's brightest and darkest regions. |
| 07 | [Set neon against a mostly dark frame](#07-set-neon-against-a-mostly-dark-frame) | You are designing one-hit-kill action or fast scenes of psychological disturbance. |
| 08 | [Draw enemy projectiles above player effects](#08-draw-enemy-projectiles-above-player-effects) | You are programming effects for spell builds and particles in crowded fights. |
| 09 | [Change the palette when the story turns](#09-change-the-palette-when-the-story-turns) | You are designing a story act change, a spreading corruption, or a return to an old region. |
| 10 | [Shift hue as you shade pixel art](#10-shift-hue-as-you-shade-pixel-art) | You are drawing pixel art sprites or tiles, or reviewing their shading. |
| 11 | [Carve the health bar from the world](#11-carve-the-health-bar-from-the-world) | You are designing health, energy, and currency displays that should belong to the game's world. |
| 12 | [Keep the HUD out of the fight](#12-keep-the-hud-out-of-the-fight) | You are arranging HUD elements and checking how much of the screen they cover. |
| 13 | [Make the manual an object to puzzle over](#13-make-the-manual-an-object-to-puzzle-over) | You are designing a map, notebook, inventory, or booklet of secrets that exists inside the world. |
| 14 | [Let icons say when, bodies say what](#14-let-icons-say-when-bodies-say-what) | You are backing up enemy animations with quick warning marks. |
| 15 | [Make boon cards readable in three seconds](#15-make-boon-cards-readable-in-three-seconds) | You are designing upgrade, weapon, or boon selection screens in a roguelite. |
| 16 | [Show dash readiness on the hero's body](#16-show-dash-readiness-on-the-heros-body) | You are showing dash, charge, or danger state without pulling the player's eye away. |
| 17 | [Leave visible gaps on the map](#17-leave-visible-gaps-on-the-map) | You are building a metroidvania map with pins and blocked passages. |
| 18 | [Give every menu press some weight](#18-give-every-menu-press-some-weight) | You are polishing menu transitions, card selection, and interaction sounds. |
| 19 | [Let the portrait carry the tone](#19-let-the-portrait-carry-the-tone) | You are designing a dialogue window, portrait placement, fonts, and reading rhythm. |
| 20 | [Treat comfort settings as combat fairness](#20-treat-comfort-settings-as-combat-fairness) | You are building the settings menu for accessibility, visual comfort, and color blindness. |
| 21 | [Lead with light, hide secrets in its gaps](#21-lead-with-light-hide-secrets-in-its-gaps) | You are lighting exploration rooms to guide the main path or hint at a secret. |
| 22 | [Lower contrast as parallax layers recede](#22-lower-contrast-as-parallax-layers-recede) | You are building background layers, fog, and architectural depth in 2D scenes. |
| 23 | [Make isometric shadows tell the truth](#23-make-isometric-shadows-tell-the-truth) | You are designing levels for an isometric or tilted top-down camera and hiding secrets in them. |
| 24 | [Let the sword light up the wall](#24-let-the-sword-light-up-the-wall) | You are combining normal maps with fire and sword effects over 2D art. |
| 25 | [Give darkness a rule players can learn](#25-give-darkness-a-rule-players-can-learn) | You are designing a horror region or dark depths that make the player feel fragile. |
| 26 | [Give every region a landmark players can name](#26-give-every-region-a-landmark-players-can-name) | You are placing visual anchors in a large map or a branching region. |
| 27 | [Make the room answer the hero's steps](#27-make-the-room-answer-the-heros-steps) | You are bringing rooms to life with grass, dust, and chains that react to movement and combat. |
| 28 | [Put two forces in conflict in every room](#28-put-two-forces-in-conflict-in-every-room) | You are defining the architecture and culture of the game's world before drawing assets. |
| 29 | [Earn the vista and leave players in control](#29-earn-the-vista-and-leave-players-in-control) | You are building reveals and balconies after a stretch of tense combat or exploration. |
| 30 | [Use four edge shapes for the whole game](#30-use-four-edge-shapes-for-the-whole-game) | You are drawing tiles, platforms, and spikes, or checking that collision matches the art. |

## 01. Reserve top saturation and brightness for threats

**Use when:** you are setting colors for backgrounds, platforms, and enemies in any combat arena.

### 1. Human core
With four projectiles in the air and two enemies charging, the eye goes to the strongest contrast first. If the masonry behind the fight is as sharp and saturated as the enemy's blade, players blame screen noise for the death instead of their own hands.

### 2. In practice
- **Background:** lock saturation to `15%–35%`, compress values to `15%–45%`, and soften the edges. It should be felt as mood, never read as detail.
- **Walkable terrain:** medium saturation, `35%–55%`. Keep sharp contrast only on the top standing edge and climbable corners. The inside of the tile mass stays dark and quiet.
- **Entities and hazards:** they alone get saturation of `75%–100%` and brightness of `75%–95%`, with clear edges or a local glow, so they catch the eye in under `100ms`.
- **Grayscale squint test:** make a screenshot of a crowded fight black and white and apply a 4px Gaussian blur. If you cannot pick out the hero, enemies, projectiles, and floor at once, the hierarchy has failed.

### 3. Dead vs alive
- **Dead:** a castle hall equally sharp in every pixel. The back windows glow gold and purple, the columns are as bright as the floor, and an enemy in ornate gray armor dissolves into the stonework when it moves.
- **Alive:** cold, hazy indigo catacombs. The stone floor has one faint highlight along its top edge. The hero's scarf glows, and the enemy's crimson blade stands off the wall.

### 4. In real games
- Motion Twin explains that *Dead Cells* reads in three steps: background colors that melt together and contrast with collision surfaces, then ladders and platforms, then enemies, projectiles, and spells at the highest saturation, contrast, and brightness ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).
- Jen Zee's hand-painted backgrounds in *Hades* and *Hades II* are ornate but compressed in value. The hero, boon effects, and attack markers take the top of the saturation scale, so rooms full of explosions stay readable ([Hades II Art Direction — ArtStation](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)).

### 5. In production
In Godot 4, enforce the layers in the scene structure. Give the backgrounds (`Parallax2D`) one shared `ShaderMaterial` that lowers saturation and washes in the region's color at `20%–35%`. If a tint is enough, put them in their own `CanvasLayer` with a `CanvasModulate`, because that node tints everything on its canvas. Keep the play layer (`TileMapLayer`) in its own value range. Put characters and projectiles on a higher `z_index`, and set the `WorldEnvironment` glow threshold above 1.0 so no background glows by accident. Check every room through a grayscale preview filter before approval.

### 6. Limits
Mute the background into plain gray fog and the world becomes a plastic stage set. Brighten everything in front equally (hero, enemies, interactive props, loot) and the chaos returns. The order is always lethal threat, then hero, then loot.

### 7. Taste test
> **Ask:** In a blurred, black and white freeze-frame of the room's worst fight, can you point to the hero and every live threat within one second?
>
> **Reject if:** any non-colliding background element matches the brightness or saturation of an enemy projectile or the hero, or the player has to stare to tell a standable wall from decoration.

## 02. Break a calm palette with one hazard color

**Use when:** you are designing a new region's palette and choosing the color of its traps and interactions.

### 1. Human core
Neighboring hues on the color wheel make a forest or temple read as one natural place. That calm is what makes a single outsider color useful. If it appears only at danger or a key interaction, players learn to react to it without a warning sign or tutorial text.

### 2. In practice
- **Split the room 70 / 20 / 10.** Give `70%` of the area to quiet neighboring hues (moss green, dark turquoise, forest blue), `20%` to depth and warm or cool natural light, and at most `10%` to the hazard color.
- **Pick the hazard hue `150°–180°` away** from the region's dominant hue: fuchsia or bright crimson in blue-green, electric cyan in crimson-orange lava.
- **Never leak it into decoration.** No flowers, carpets, or static ornaments in that region may use it. The first harmless object in that color ends the player's trust.
- **Back it up with shape and motion.** Always pair the color with slight movement (pulse, sparks, ripple) and a sharp shape (triangles, spikes), so colorblind players read it equally well.

### 3. Dead vs alive
- **Dead:** an enchanted forest with pink mushrooms, orange flowers, red butterflies, and glowing green grass in every corner. The designer adds lethal purple spikes, and the player jumps onto them thinking they are more scenery.
- **Alive:** a forest in misty emerald blue and indigo, split by one glowing fuchsia poison pool. The player catches it from the edge of the screen.

### 4. In real games
- The article *Where Colour Meets Design* describes the neighboring greens and blues of *Ori and the Blind Forest* broken by an outside pink, which separates safe from dangerous and helps the player decide fast with no written explanation ([Where Colour Meets Design — Game Developer](https://www.gamedeveloper.com/design/where-colour-meets-design-colour-palettes-and-game-design)).
- *Hollow Knight* keeps Greenpath in calm greens and moss, and gives the Infection and its exploding enemies a sickly glowing orange. One of the developers describes their color standard as mostly that things look good and are not hard to make out ([Breakdown: Hollow Knight's Art Style — 80.lv](https://80.lv/articles/breakdown-hollow-knights-art-style)).

### 5. In production
Create a `BiomePalette.tres` file (a custom `Resource` in Godot) with four locked colors: `dominant_analogous`, `secondary_analogous`, `lighting_tint`, and `forbidden_hazard_accent`. Make every trap, projectile, and damage zone take its shader parameter or `Modulate` from `forbidden_hazard_accent` automatically. Add a review rule that caps the saturation of any decorative TileSet whose hue comes near the hazard color, so the palette survives a second artist or separately generated assets.

### 6. Limits
The `10%` is your budget and `15%` is the failure line. Past that (a room full of lava, red crystal on every wall) the color stops warning and tires the eye. Changing the hazard color between adjacent rooms with no environmental transition makes players hesitate at the worst moment.

### 7. Taste test
> **Ask:** Does any harmless decoration in the room share the hue and saturation of the traps or lethal attacks?
>
> **Reject if:** non-interactive flowers, crystals, or background signs use the hazard color, or hazard colors cover more than `15%` of the frame.

## 03. Give each region its own color signature

**Use when:** you are planning the regions of a connected world or the stages of a roguelite.

### 1. Human core
Players cross the same rooms dozens of times, and they remember places by color before names or arrows. Walk out of damp moss green into gloomy rain blue and you know within half a second that the rules and dangers have changed. Without that signal, players get lost.

### 2. In practice
- **Lay out every region first.** Before drawing any asset, make a strip with one color square per region (5 to 10 squares). Each holds its own slice of the color wheel and differs in temperature from its direct neighbors.
- **Build hybrid transition rooms.** Never hard-cut between two regions. Design two rooms where the new color creeps in through the floor or light, such as blue raindrops falling on the edges of fungal rock.
- **Color the air as well as the walls.** Tie the signature to floating particles (green pollen, orange ash, silver spray) and to the distance fog gradient.
- **Run the thumbnail test.** Shrink a screenshot of each region to `120px` wide. A tester must name it from the color alone.

### 3. Dead vs alive
- **Dead:** Dark Cave, Forgotten Catacombs, Castle Ruins, The Depths, Shattered Tower, all in the same rock gray and yellow torchlight. Ten hours in, the player cannot remember which one had the locked door.
- **Alive:** wet indigo gloom and slanting rain in the City of Tears, warm honey gold in the Hive, hard crystal pink in Crystal Peak. One frame of each brings back its name, its enemies, and its music.

### 4. In real games
- *Hollow Knight* gives each region its own color and climate: steel blue for the Forgotten Crossroads, damp green for Greenpath, acid yellow for the Fungal Wastes, rainy navy for the City of Tears. One developer says color mostly had to look good and not be hard to make out ([Breakdown: Hollow Knight's Art Style — 80.lv](https://80.lv/articles/breakdown-hollow-knights-art-style)).
- *Dead Cells* gives each path a loud signature: violet and blue in Prisoners' Quarters, emerald in Toxic Sewers, purple in Promenade of the Condemned, dark red and gold in High Peak Castle. The team says it changed the Promenade's palette because it was too close to the neighboring Ramparts ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).

### 5. In production
In pre-production, put a `ColorScript` for the whole game on one sheet. For each region, create a `ColorGrading LUT` file or an `EnvironmentProfile` resource in Godot that controls `CanvasModulate`, fog color, and ambient particle color. At a transition gate, blend the values with a smooth `Tween` over `0.8s–1.4s` instead of cutting.

### 6. Limits
Clashing palettes inside one region look like asset packs bought from different stores. If two adjacent regions share mood and color, crossing between them no longer feels like a discovery.

### 7. Taste test
> **Ask:** In a strip of 6 thumbnails (`120px`) from different regions, can everyone tell adjacent regions apart by color and mood without reading a name?
>
> **Reject if:** two consecutive main regions share similar hue and temperature, or any region lacks light and particles that set it apart from the rest of the world.

## 04. Color your shadows instead of graying them

**Use when:** you are building a gothic or dark world and it is sliding toward gray and brown.

### 1. Human core
Many teams assume that dark and serious means drained of color. Players tire of muddy gray quickly and stop noticing both beauty and danger in it. Darkness comes from low value and deep shadow. Keep violet, indigo, or emerald in those shadows, and swords, fire, and blood have something to burn against.

### 2. In practice
- **Ban neutral black and gray.** Replace pure black (`#000000`) and neutral gray in shadows with chromatic darks such as deep indigo (`#0D1026`), navy violet (`#1A0F2E`), or dim emerald (`#0B1E1B`). Aim for roughly `25%–50%` saturation (HSL).
- **Oppose the temperatures.** Build shadows from cool hues (blue, violet) and make light sources, sparks, gold, and fire warm and saturated (amber, crimson), with glowing turquoise as the odd exception. Reverse the relationship only on purpose, in volcanic regions.
- **Let light sources go bold.** Give the blade, the fire spell, or the stained glass the peak of color over dark material, like Baroque chiaroscuro.
- **Check shadow color.** Sample the three deepest shadow areas in the room. If saturation is `0%–8%`, recolor the shadow right away.

### 3. Dead vs alive
- **Dead:** cement-gray walls, a muddy brown floor, pale gray fog, and beige skeletons. After two minutes nobody wants to see the next room.
- **Alive:** ritual catacombs whose shadows sink into lapis blue and deep violet, cut by amber candles, crimson bloodstains, and copper ornaments oxidized to green.

### 4. In real games
- For *Dead Cells*, Motion Twin stated its art motto openly: "Giving Back Colors to Cryptic Worlds." In place of brown dungeons, the castle is soaked in deep turquoise and violet shadow with orange and crimson torches, lively and easy to read ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).
- The Game Kitchen built *Blasphemous* as a harsh religious nightmare with Baroque color inspired by Seville: brick and blood red, altar gold, gray skies leaning to oxidized blue, violet snowy mountains. Its gloom looks rich and ancient ([Blasphemous Interview — DarkRPGs](https://darkrpgs.home.blog/2019/09/20/interview-with-the-game-kitchen-the-spanish-team-behind-the-dark-metroidvania-blasphemous/)).

### 5. In production
In Godot 4, Aseprite, or Blender, build a nonlinear palette ramp whose shadows move toward blue or violet. Do not darken by multiplying colors with neutral gray. Use `WorldEnvironment` with an `Adjustment / Color Correction LUT` curve that adds a rich tint to the shadows (indigo or a light wine) instead of flattening the blacks. Then test the shot on an ordinary monitor in a daylit room to make sure detail does not collapse into mud.

### 6. Limits
Bright, chalky colors in every corner take away the dread and turn dark fantasy into a lightweight children's cartoon. Keep value low and deep in the shadows while hue stays alive. Do not raise the brightness of the whole scene.

### 7. Taste test
> **Ask:** Use the eyedropper on the five deepest shadows in your dark scene. Do you find a chosen hue that serves the mood, or dead gray and brown?
>
> **Reject if:** more than `60%` of the shot is low-saturation gray or muddy brown in the name of "dark atmosphere," dulling both the combat and the environment.

## 05. Lock one color to each combat verb

**Use when:** you are defining colors for parryable attacks, unparryable attacks, energy, and poison.

### 1. Human core
In combat built on parry, dash, and dodge, players have no time to guess whether steel will stop an attack. If crimson always means a normal parry fails and white-gold always means parry now, the hand can answer the color directly. Break that law one time and every flash is a guess again.

### 2. In practice
- **Write a global color law.** Give at most `4–5` core combat meanings a fixed color across every region and boss. Example: white-gold = parryable, glowing crimson = unparryable (dodge or special parry), cyan = energy or spell charge, acid green = poison or damage over time.
- **Separate the normal attack from the exception.** Never give parryable and unparryable attacks close colors such as yellow and orange. Keep at least `90°` of hue between saturated flashes, or a clear saturation gap when one is near-white. They must also differ in sound and shape.
- **Fix the flash timing.** The flash leads the parry window or the damage by a consistent `180ms–260ms`, so players trust the rhythm even against a new boss.
- **Check the boss's own color.** If the boss is red or the arena burns, put a dark contrast halo behind the crimson flash or add a distinct shape (an X, an expanding ring).

### 3. Dead vs alive
- **Dead:** the first boss has a red attack you cannot parry. The third has a red attack you can, because he is the fire boss. In stage four the unparryable attack is purple.
- **Alive:** on every boss, a crimson flash with a low metallic note means a normal parry will fail, and a white-gold flash means the parry window is open. Players learn this in ten minutes and use it until the final boss.

### 4. In real games
- *Nine Sols* separates parryable attacks from the Crimson Attack, which calls for an Unbounded Counter or a dash. One review praises its precise, always readable visual feedback ([Nine Sols Review — IndieGamesDevel](https://indiegamesdevel.com/nine-sols-review-a-no-compromise-action-platformer-of-art-and-discipline/)).
- *Hades* and *Hades II* keep a consistent color language for boons and danger: magenta for Aphrodite, gold for Athena's deflect, blue for Poseidon's knockback, and a sharp red-pink for enemy blast zones ([Hades II Art Direction — ArtStation](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)).

### 5. In production
Store combat colors in one constant `Autoload` (`CombatPalette.gd` or `ShaderGlobals`) that every enemy, projectile, and VFX scene reads. Block designers from typing hex values into individual enemies. Tie each color to a particle shape and a sound, so colorblind support is in the combat from the start.

### 6. Limits
Grow the list to `10` colors (bleed, burn, grab, shock, weakness, slow) and combat becomes a memorization exam. Spend the loud colors only on verbs that change what the hand does right now: parry, dodge, jump, strike.

### 7. Taste test
> **Ask:** Can a player meeting a new boss in the last third of the game tell parryable from unparryable in the first second, using the colors learned at the start?
>
> **Reject if:** one combat color is broken to suit a boss theme, or there are more than 5 overlapping combat colors that blur together in motion.

## 06. Make the hero readable in every biome

**Use when:** you are choosing the hero's colors and testing them in the game's brightest and darkest regions.

### 1. Human core
Losing your own character for a fraction of a second is the fastest route to a humiliating death. Every distance, jump angle, and timing is judged from the hero's position, so the design needs to survive black caves and bright peaks.

### 2. In practice
- **Build contrast into the design.** Pair a very bright part (white head, luminous crimson scarf, glowing weapon) with a solid dark part (navy or black cloak). One reads on dark backgrounds, the other on bright ones.
- **Add a soft light in very dark places.** Use a subtle rim light or `PointLight2D` with a radius of `1.5x–2.5x` the hero's height. It shows the hero and the floor directly below without looking like a car headlight.
- **Give the movement a tail.** A bright scarf, robe, or tail that trails each move and dash draws the hero's path and helps the eye catch up after a sudden leap.
- **Run the ten-biome strip.** Place the unmodified sprite over a screenshot of each region, including the darkest, brightest, busiest, and most saturated. If it vanishes in one, fix the hero or adjust that region's `Value`.

### 3. Dead vs alive
- **Dead:** a hero in dull silver armor and a dark brown cloak, in a game half made of gray castles and muddy forests. They roll between two enemies, vanish for a full second, and land in the pit.
- **Alive:** the knight of *Hollow Knight* wears a white mask over a dark blue-gray cloak. In black tunnels the mask is a beacon. Against a white flash, the cloak keeps the silhouette sharp.

### 4. In real games
- Most of *Hollow Knight* leans to middle and dark values with cool shadows, so the white mask on a dark body stays the clearest thing on screen. It fits a standard one developer mentions: things should not be hard to make out ([Breakdown: Hollow Knight's Art Style — 80.lv](https://80.lv/articles/breakdown-hollow-knights-art-style)).
- In *Hades*, red and black clothing, a glowing laurel, and burning feet keep Zagreus at the visual center. *Hades II* does the same for Melinoë with glowing spell green, silver, and a saffron outfit ([Hades II Art Direction — ArtStation](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)).

### 5. In production
During the vertical slice, build a test scene in Godot (`HeroContrastGrid.tscn`) that shows the hero idle, dashing, and attacking over backgrounds from every region, with a toggle between full light and combat flash. If peak chaos still needs help, add a thin outline shader (`1px`, dark, in bright environments) or a light `Rim Highlight` in the dark, strengthened gently during the dash only.

### 6. Limits
A thick neon halo or solid white outline that never turns off cuts the hero out of the world's lighting. Contrast comes first from the character's colors, values, and silhouette.

### 7. Taste test
> **Ask:** Can you read the hero's position and direction in under `150ms` in the darkest region, the brightest, and the most crowded fight, with no arrow overhead?
>
> **Reject if:** the hero melts into any background or a swarm of similarly colored enemies, or needs a permanent circle or marker underfoot to make up for weak contrast.

## 07. Set neon against a mostly dark frame

**Use when:** you are designing one-hit-kill action or fast scenes of psychological disturbance.

### 1. Human core
One-hit kills, time manipulation, and hallucination want the player tense before the next door opens. Saturated fuchsia against electric cyan does that, and it suits fast music. What separates it from an eyesore is the darkness left around the light.

### 2. In practice
- **Anchor the frame in darkness.** Keep `70%–80%` of the frame in very dark navy or violet, so the fuchsia and cyan lines shine like gas tubes and never look like painted walls.
- **Use two neon colors per scene.** Pick an opposing pair (fuchsia `#FF2A85` + cyan `#00F0FF`, or electric purple + acid yellow) and give each a side: hero against opponent, or normal time against slow motion.
- **Spike only at the peak.** Keep neon fairly quiet while the player walks and plans. On a kill or a deflected bullet, fire a sharp bloom spike with slight chromatic aberration for 60 to 90ms.
- **Protect the play layer.** Walkable floors and walls keep dark values and clear borders, so decorative neon lines never cross the line of a lethal bullet.

### 3. Dead vs alive
- **Dead:** a "neon cyberpunk" street where every pixel glows purple, pink, or blue and heavy bloom washes the screen in bright haze. The player has a headache in five minutes and never sees the lethal laser among the signs.
- **Alive:** a hotel corridor at night in indigo shadow and cold rain, with one pink sign and its cyan answer on the wet floor. When the hero lunges with the katana, a hard pink flash and its trail break the stillness for an instant.

### 4. In real games
- *Hyper Light Drifter* sets glowing fuchsia and sharp cyan over dark, cold ruins to convey the hero's illness and the poisoned technology of dead giants, with no line of dialogue. The illness echoes creator Alx Preston's own health struggles ([Visual Storytelling of Hyper Light Drifter — Medium](https://medium.com/@channelthecuz/the-visual-storytelling-of-hyper-light-drifter-c29570c4be4a)).
- In *Katana ZERO*, Justin Stander combines hard neon noir with VHS tape and visual glitches, tying the pace of the killing to the hero's breakdown under the drug Chronos ([Katana ZERO Developer Interview — Red Bull](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)).

### 5. In production
In Godot 4, turn on HDR 2D (`rendering/viewport/hdr_2d = true`) and set the `Glow` in `WorldEnvironment` carefully: `hdr_threshold = 1.1`, `intensity = 0.35–0.55`, `blend_mode = Screen/Softlight`. Only materials whose `raw color` you push above `1.2` should glow: the blade, the bullet, the laser marker. Drive chromatic aberration with a short `Tween` that peaks on the hit and returns to zero within `0.08s`.

### 6. Limits
Constant neon with no quiet rooms, especially in a 20-hour exploration game, tires the eye and takes the shock out of combat. Save the strongest charge for frantic fights and hallucinations. Give rest areas and dialogue calmer, rain-washed tones.

### 7. Taste test
> **Ask:** After 20 straight minutes in this neon region, are the tester's eyes still comfortable and able to catch a fast bullet from its first frame?
>
> **Reject if:** bloom and loud neon flood the background to the point of eye strain, or decorative lights swallow bullet paths and kill markers.

## 08. Draw enemy projectiles above player effects

**Use when:** you are programming effects for spell builds and particles in crowded fights.

### 1. Human core
A player finally assembles a build that fills the screen with lightning and fire, then dies because that fire hid one small shot from an ordinary enemy. The build grew stronger, and the player was punished for it.

### 2. In practice
- **Cap player effect opacity.** Keep the wide bodies of player clouds, flames, and explosions at `25%–55%` alpha. Allow high brightness only in the first spark (`40ms–80ms`), then decay fast.
- **Give enemy projectiles a solid core.** Each has a white or bright core at `100% Alpha`, a ring of the hazard color, and a thin dark outline that isolates it over the player's brightest explosion.
- **Never break the draw order.** Enemy projectiles and telegraphs always draw above every player particle and friendly explosion (`Hostile_Z > Friendly_VFX_Z`).
- **Cap density at runtime.** When stacked upgrades produce 40 explosions per second, automatically cut the opacity and size of repeated friendly effects by `30%–50%`. Keep the sound and a light hit-stop so the player still feels powerful.

### 3. Dead vs alive
- **Dead:** the hero stacks lightning, poison, and fire upgrades until the screen is one white mass of additive blending covering enemies and floor spikes. The best build of the run ends with a hit nobody saw.
- **Alive:** the hero's lightning storm draws thin lines that fade fast behind the hazard layer. The boss's crimson shots cut through it, each with a bright white core and a hard edge, and nothing ever covers them.

### 4. In real games
- In *Hades* and *Hades II*, Supergiant uses fast-fading geometric shapes and measured transparency for player effects. Zeus and Poseidon boons can light up the whole room without burying the sharp crimson circles and the bright-cored enemy projectiles ([Hades II Art Direction — ArtStation](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)).
- In *Dead Cells*, bombs, turrets, and spells are saturated, clean, and quick to fade. The artist says enemies, their projectiles, and their spells get the highest saturation, contrast, and brightness so immediate danger is recognized fast ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).

### 5. In production
In Godot 4, set strict `Z-Layer` constants for the project: `FRIENDLY_VFX = 20`, `PLAYER_AND_ENEMIES = 30`, `HOSTILE_TELEGRAPHS = 40`, `HOSTILE_PROJECTILES = 50`. Avoid `CanvasItemMaterial (Blend Mode: Add)` over large areas of player effects, because stacking burns the screen to white. Use `Mix` with controlled alpha and a fast decay curve. Build a stress scene where the hero fires the strongest possible build among 20 hostile projectiles, and judge readability by eye.

### 6. Limits
Mute player effects into pale, glowless threads and you steal the sense of power a roguelite player chases all run. Keep a short peak (`50ms`), sharp motion, and big sounds for the hero's effects. Clear out only the lingering smoke and glow that block the view.

### 7. Taste test
> **Ask:** In the strongest, busiest random build at the end of a run, is `100%` of hostile projectiles and telegraphs clear and above the player's effects?
>
> **Reject if:** any fire, lightning, or explosion from the player can hide an enemy projectile, or stacked additive blending can white out the screen.

## 09. Change the palette when the story turns

**Use when:** you are designing a story act change, a spreading corruption, or a return to an old region.

### 1. Human core
A player who returns to a familiar region at the midpoint and finds its quiet air replaced by a choking, diseased glow believes something happened there. Color can record what the story did to a place.

### 2. In practice
- **Drive color from story state.** Make at least two color versions of one pivotal region or the hub, with light and fog that switch with the act: calm blue ignorance to polluted orange disaster, or warm dusk for hope to cold dawn for loss.
- **Match the hero's state of mind.** Anger, impulse, and rebellion lean to fiery crimson and gold. Sorcery, mystery, and mourning lean to silver, emerald, and night indigo.
- **Recheck readability after the switch.** Test the saturation hierarchy, hero contrast, and hazards again (entries 01, 02, and 06). Orange fog or total darkness must not make rooms the player has mastered unplayable.
- **Change more than color.** Add at least two concrete details, such as new floating particles, parasites or flowers growing, or an altered music layer. Otherwise it reads as a passing filter.

### 3. Dead vs alive
- **Dead:** catastrophe strikes in act two and every character shouts that the world is dying. The player walks back into the same blue sky, cheerful light, and quiet flowers.
- **Alive:** after the seals break, you return to the quiet crossroads from the first hour. Swollen orange spores have invaded the blue fog, and nobody has to tell you that something woke up.

### 4. In real games
- In *Hollow Knight*, the calm, sad blue of the Forgotten Crossroads becomes the Infected Crossroads, covered in blisters and pulsing orange fog. It applies the idea that the dominant color changes how a whole scene feels ([Where Colour Meets Design — Game Developer](https://www.gamedeveloper.com/design/where-colour-meets-design-colour-palettes-and-game-design)).
- *Hades II* moved from the fiery crimson and gold of Zagreus to emerald, lunar violet, and silver, reflecting the witch Melinoë and the themes of witchcraft, time, and night ([Hades II Art Direction — ArtStation](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)).

### 5. In production
Do not redraw hundreds of assets. In Godot 4, build a `WorldMoodState` system that swaps `GradientTexture1D` files (for color mapping, or a `ColorGrading LUT`), swaps the ambient `GPUParticles2D` nodes, and reveals an extra `TileMapLayer` of scars or fungal growth over the base layer. This can transform a whole world for under `15%` of the cost of extra drawing.

### 6. Limits
Changing world colors for every side event erodes the player's sense of place and weakens the big moment. Flooding the whole world with a tiring color in the last act, such as solid bright red, punishes players in the hours they want to spend on secrets and side quests.

### 7. Taste test
> **Ask:** With shots of the same room before and after the big event side by side, can a viewer read the change of mood and the tragedy in one second without dialogue?
>
> **Reject if:** the world's light and palette stay frozen through disasters or radical story changes, or the color shift hurts the clarity of enemies and platforms.

## 10. Shift hue as you shade pixel art

**Use when:** you are drawing pixel art sprites or tiles, or reviewing their shading.

### 1. Human core
Pixel art works in a very small space, so the relationship between neighboring colors carries most of the form. Mixing one color with black for shadow and white for light gives dusty, plastic objects. Moving the hue as the value changes gives each cluster mass and texture.

### 2. In practice
- **Shift the hue along the ramp.** In every ramp of `4–5` steps, move the hue by `10°–25°` per step: toward blue or violet going down into shadow, toward yellow or gold going up into light. In cold moonlight, flip it, with light toward blue and shadow toward dark purple.
- **Avoid pillow shading and stacked gradients.** Fix one light direction for all assets, usually from the upper right or upper left at `45°`. Equal dark borders on every side make a sprite look like a puffed cushion.
- **Restrict the palette.** Limit each hero or enemy sprite to `8–16` chosen colors with clear value steps. Any extra color with no job becomes pixel noise and blurs the silhouette in motion.
- **Keep one pixel size.** Characters, tiles, and projectiles share the same pixel grid. Rotating sprites to arbitrary angles or mixing pixel sizes (mixels) breaks the look immediately.

### 3. Dead vs alive
- **Dead:** a generated sprite, or one shrunk from a high-resolution image, with dozens of dirty grays, banding, and orphan pixels. The shadows are dead black, and the sword's pixels are half the size of the hero's.
- **Alive:** a warrior drawn in 12 chosen colors. The red robe falls into deep purple in shadow and catches golden orange along its edge, and the silhouette reads in every combat frame.

### 4. In real games
- *Blasphemous* uses blue-violet shadows in stone and armor with warm gold highlights, which gives walls and bosses a weight close to classical Sevillian painting. The team names Goya and the religious art of southern Spain among its influences ([Blasphemous Interview — DarkRPGs](https://darkrpgs.home.blog/2019/09/20/interview-with-the-game-kitchen-the-spanish-team-behind-the-dark-metroidvania-blasphemous/)).
- In *Dead Cells*, Motion Twin used saturated colors in pixel art supported by hand-painted normal maps (for environments, see entry 24), which made volumes easier to bring out ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).

### 5. In production
Create a locked master palette (`MasterPalette.gpl` in Aseprite) with ready hue-shifted ramps for stone, metal, leather, plants, and fire, and require every drawing to use it. In Godot 4, set `Canvas Textures -> Default Texture Filter = Nearest` and turn on `Snap 2D Transforms to Pixel` when needed. Review every sprite at `100%` zoom (its real size on screen), never at `800%` alone.

### 6. Limits
Shifting too far (`60°+` between two steps) turns shading into disconnected rainbow patches, and the material loses its identity: metal looks like colored candy. Too much texture stippling in background tiles shimmers and hurts the eye when the camera moves fast.

### 7. Taste test
> **Ask:** Are all your pixel art assets free of pure black or white shading and of mixed pixel sizes, with clean silhouettes in fast motion?
>
> **Reject if:** you see scattered pixel noise with no job, dead gray shading, or a clear mismatch in pixel resolution between characters, background, and effects.

## 11. Carve the health bar from the world

**Use when:** you are designing health, energy, and currency displays that should belong to the game's world.

### 1. Human core
The health display is the one drawing a player sees from the first minute to the final boss. A glossy red rectangle reminds them that they are running software. If it is something an inhabitant of this world could hold, losing a unit means breaking an object they know.

### 2. In practice
- **Name the maker first.** Write one line: who in this world made this display, and from what? Example: "five salt lamps the hermit carries on his belt." No line, no design yet.
- **Use the same workshop.** Pick two or three materials from the first region's tiles, eyedrop their colors from the assets, and match line thickness to the hero's within one pixel.
- **Let damage change shape as well as length.** Give each unit three states (whole, cracked, empty). Start with a break animation of `0.25–0.4s`, then complete stillness.
- **Function before ornament.** Decoration takes at most `20%` of the element. Health must read within half a second from a grayscale version 64 pixels wide.

### 3. Dead vs alive
A hermit fights in a monastery carved from salt and takes a hit.
- **Dead:** a red bar in a beveled gold frame, `HP 75/100`, slides down by a quarter.
- **Alive:** his health is five glowing salt lamps. The fourth goes out with a puff and a thread of smoke. When one is left its flame trembles, and the player steps back before thinking.

### 4. In real games
- Champicky traces the frames of *Hollow Knight* to Gothic ornament (timber gables, stone corners) simplified by hand, plus abstracted beetle shells, so the frame says insects and old kingdom before any word. From play: health is a row of masks that break, and soul fills a round vessel ([Hollow Knight Interface Design Analysis — Champicky](https://champicky.com/2022/03/23/hollow-knight-interface-design-analysis/)).
- A *Nine Sols* review describes statues and spiritual symbols tangled with circuits, pipes, and holographic panels. It does not cover the interface, but that list is a material dictionary to carve from ([Nine Sols Review — IndieGamesDevel](https://indiegamesdevel.com/nine-sols-review-a-no-compromise-action-platformer-of-art-and-discipline/)).
- In *Katana ZERO* (from play), slow-motion energy is a draining battery.

### 5. In production
For segmented health, fill an `HBoxContainer` with instances of `HealthLamp.tscn`, each with an `AnimationPlayer` holding `idle`, `break`, and `empty`. For continuous energy, use a `TextureProgressBar` with `texture_under`, `texture_progress`, and `texture_over` (the vessel's glass). Build frames with `StyleBoxTexture` so carved corners stretch cleanly. Draw over a real screenshot, because a white canvas hides clashes.

### 6. Limits
A carved shape fails when it lies. A narrow-necked vessel looks half full at one third, so the player meets the boss expecting two heals and has one. Add a notch at every use threshold. With six resources on screen, carve only the most important and keep the rest as quiet icons.

### 7. Taste test
> **Ask:** Cut out the health display and put it on white. Can someone name its material and who in the world made it?
>
> **Reject if:** it has a glossy gradient or generic rounded corners that would fit another genre unchanged, or its carved shape leaves the remaining amount to guesswork.

## 12. Keep the HUD out of the fight

**Use when:** you are arranging HUD elements and checking how much of the screen they cover.

### 1. Human core
Record ten deaths to one boss and check where the player was looking. Some happened during a glance at a corner number. These fights are won by reading a raised shoulder, and the eye sees only a small spot clearly at any moment. Every HUD element asks for a share of it.

### 2. In practice
- **Ask the decision question.** What decision in the next two seconds changes if I know this? If none, move the element to the pause menu.
- **Set an area budget.** Cap all permanent elements together at `6%` of the screen, in one corner. Keep the middle `60%` of the width free of text during combat.
- **Show on demand.** Currency appears for two seconds when it changes, a region name for three seconds on entry. A button hint disappears for good after three successful uses.
- **Warn the edge of vision.** At critical health, pulse the display every `1.2s` and slightly lower the music's high frequencies. A red overlay hides the opponent.

### 3. Dead vs alive
The boss draws a hammer back behind his shoulder.
- **Dead:** a minimap sits to his right, "COMBO x14" below, his name and health percentage above. The shoulder that announces the hit is behind a yellow 312.
- **Alive:** the whole shoulder shows against a quiet background, with five small health units in the corner. When he falls, the currency counter appears, ticks up, and leaves.

### 4. In real games
- *Hollow Knight* (from play) has no enemy health bars or damage numbers. A weakening boss staggers and gives you an opening. Champicky calls its design and interfaces clean, simple, and hand-drawn ([Hollow Knight Interface Design Analysis — Champicky](https://champicky.com/2022/03/23/hollow-knight-interface-design-analysis/)).
- Snouk notes that the attacks of the *Blasphemous* boss Esdras never leave the locked camera frame, so a wide bar at the bottom covers part of an attack ([Boss Design ft. Blasphemous — Snouk Design Notes](https://snoukdesignnotes.blog/2021/06/30/boss-design-ft-blasphemous/)).
- A *Nine Sols* review ties its clear animation in the busiest moments to combat built on timing and parrying ([Nine Sols Review — IndieGamesDevel](https://indiegamesdevel.com/nine-sols-review-a-no-compromise-action-platformer-of-art-and-discipline/)).

### 5. In production
Put the HUD in one `CanvasLayer` with two groups, `always` and `on_change`. The second appears on signals such as `coins_changed`, then hides with `create_tween().tween_property(panel, "modulate:a", 0.0, 0.4)`. To measure coverage, render the HUD alone in a `SubViewport` with `transparent_bg` on and count pixels with alpha above `0.1`. Measure a combat shot and an exploration shot, and store both with each build.

### 6. Limits
Minimalism hurts when it hides information behind a decision. With three cooldown abilities and no ready sign, players press, nothing happens, and they blame the controller. Hiding health until the first hit sends someone to a boss with one unit left. Show it automatically at the threshold of any encounter.

### 7. Taste test
> **Ask:** As your most dangerous boss winds up, are its body, its weapon, and the space between it and the hero free of HUD?
>
> **Reject if:** permanent elements cover more than `6%` of the screen without a written reason, text appears in the middle during combat, or nobody can name the decision an element serves.

## 13. Make the manual an object to puzzle over

**Use when:** you are designing a map, notebook, inventory, or booklet of secrets that exists inside the world.

### 1. Human core
You open a chest in *Tunic* and get a page. Half of it is letters you cannot read, and someone has circled a button. You try it, and something works that was available from the first hour. No death can take that knowledge away.

### 2. In practice
- **Start with real paper.** Fold an A6 sheet, draw two pages in pen, and photograph them. If you do not want to flip them, a screen will not help. A small game needs 8–12 pages.
- **Put three layers on each page:** something useful now, something useful later, and a detail that makes sense only beside another page.
- **Break the order on purpose.** Let the player find page 4 first, then 9, and leave the missing slots visible. A numbered gap drives searching better than a counter.
- **Make it behave like an object.** A page turn takes `0.2–0.3s` and can be interrupted. The stick zooms. One button opens it anywhere and pauses the game.
- **Test with three strangers.** If none solves the puzzle in twenty minutes, add a second trace in the world. Never add an explanation to the page.

### 3. Dead vs alive
- **Dead:** a Guide tab with fourteen lines: "Press X to roll." "Some wells contain secret passages. Look for the marks."
- **Alive:** a damp page shows a well with three scratches on the rim. In the margin, in different handwriting: "Not the well. The one under it." Two hours later the player passes a well with three scratches and stops.

### 4. In real games
- In *Tunic* (from play), scattered manual pages use an invented language with handwritten notes, and some reveal actions you had from the start.
- In *Hollow Knight* (from play), you buy a quill, and the knight maps what they walked when they sit on a bench. Champicky notes that the shop window carries the head of its owner, Iselda ([Hollow Knight Interface Design Analysis — Champicky](https://champicky.com/2022/03/23/hollow-knight-interface-design-analysis/)).
- *Hyper Light Drifter* tells events in illustrations with no text ([Hyper Light Drifter and a World Without Words — Medium](https://medium.com/@thepirakaslayer/hyper-light-drifter-and-a-world-without-words-1920ea8148d6)).

### 5. In production
Define each page as a `Resource` with a `Texture2D` drawing, a separate notes image, a page number, and a discovery state. For localization, an Arabic version needs real Arabic handwriting, with page turns and facing pages mirrored. A `TextureRect` and an `AnimationPlayer` moving the page edge are enough. For bending paper, show a subdivided Blender plane with one bend Shape Key in a `SubViewport`.

### 6. Limits
If healing is explained on a page the player may miss for three hours, you punish exploration. Teach attack, dodge, and heal through play in the first five minutes. Handwriting can smudge on a handheld, so offer a plain text view of discovered pages.

### 7. Taste test
> **Ask:** Does this interface hold at least one thing the player will understand differently when they return after progressing?
>
> **Reject if:** it is a text list in a decorated paper frame, its pages state the solution outright, or information needed to survive is locked in an optional page.

## 14. Let icons say when, bodies say what

**Use when:** you are backing up enemy animations with quick warning marks.

### 1. Human core
Nobody can watch five bodies at the same time, so the player dies to an unseen archer and calls it unfair. A small mark pulls the eye to the right body, and the decision goes back to reading movement. If the mark replaces the movement, players watch colored dots.

### 2. In practice
- **Come in after the body.** The windup starts first. The mark appears `80–120ms` later and disappears before the hit frame. Start with a total life of `250–350ms`.
- **Use one clean shape.** Height of `10–16` pixels at `640×360`, two colors at most, at a fixed distance above the head whatever the enemy's size.
- **Give it to those who need it:** the archer, the attacker from off screen, the enemy behind the hero. A swordsman in front of the player does not need one.
- **Show three marks at most.** Beyond that, the attack landing soonest gets priority and the rest rely on movement and sound.
- **Give each danger class a tone** under `120ms`, panned toward the enemy.

### 3. Dead vs alive
An archer behind the hero draws his bow.
- **Dead:** a red `DANGER` sign the size of his head bursts above him, the screen border flashes, and a red cone paints the floor. Three other enemies do the same.
- **Alive:** he raises his elbow and the string glints. A thin white mark pops above him for a quarter of a second, with a faint creak from the left. The player rolls in time.

### 4. In real games
- *Dead Cells* (from play) shows a small exclamation mark just before an enemy strikes. Sébastien Bénard's talk presents a related philosophy: the game corrects the player's position or facing in tight fights, and most players think they did everything themselves ([The Secrets of Dead Cells' Smart Constraints — Game Developer](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- A *Nine Sols* review praises its sharp, distinct parry sound, which helps players absorb the rhythm and read the result. Sound does half the mark's job ([Nine Sols Review — IndieGamesDevel](https://indiegamesdevel.com/nine-sols-review-a-no-compromise-action-platformer-of-art-and-discipline/)).

### 5. In production
In the `AnimationPlayer`, add a Call Method Track to the `windup` clip that calls `show_warning()`, so the mark follows every timing change. Put a `Marker2D` named `HeadAnchor` on every enemy and draw the mark on the telegraph layer above player effects (entry 08). For enemies outside the frame, check `VisibleOnScreenNotifier2D.is_on_screen()` and show a small arrow at the screen edge.

### 6. Limits
If every attack gets a mark, players ignore it before the first region ends. Snouk cites the red pulse in *God of War (2018)* as a signal that can appear with almost any attack and has no aesthetic link to it ([Boss Design ft. Blasphemous — Snouk Design Notes](https://snoukdesignnotes.blog/2021/06/30/boss-design-ft-blasphemous/)). On bosses, a mark that replaces learning the body kills the fun of the tenth attempt.

### 7. Taste test
> **Ask:** Hide every mark. Can you still read the type and direction of the next attack from movement alone?
>
> **Reject if:** an enemy's silhouette does not change before the strike and it relies on the icon, more than three marks appear together, or one mark serves both a parryable and an unparryable attack.

## 15. Make boon cards readable in three seconds

**Use when:** you are designing upgrade, weapon, or boon selection screens in a roguelite.

### 1. Human core
The last enemy fell a second ago, and there are three cards. The player asks which one fits what they have and what they lose by taking it. If the answer needs a paragraph, the excitement cools. If it is vague, they take the rarest color every time.

### 2. In practice
- **Fix the reading order.** The icon of the changing verb (attack, dash, throw) takes about `40%` of the card. Then one line of nine words at most with one prominent number. Then source and rarity, in the frame.
- **Do the subtraction for them.** Write "Dash damage: 20 to 34." On a replacement, show what is lost at the same size as what is gained.
- **Light the synergy.** If the card interacts with an owned ability, highlight that icon in the build bar at the bottom. Two links at most.
- **Guard against the button mash.** Ignore confirm for the first `250ms`. Put full details behind a long press.
- **Use a stopwatch.** Five players, ten screens each. Ask "What will change?" and aim for a median of three seconds.

### 3. Dead vs alive
- **Dead:** three cards in the same purple frame. One reads: "Increases dash power by 12.5% with an 8% chance to trigger chain lightning on nearby enemies for 2.4 seconds." The player picks the middle one.
- **Alive:** the same ability. A big dash icon, and under it: "Your dash leaves lightning. 25 damage." The Tide icon lights up below with two words: "Chains together."

### 4. In real games
- In *Hades* (from play), boons come in threes, with the god known by an emblem and the rarity by color. The ArtStation article describes lowering the contrast of rich backgrounds so they recede, which also suits card frames ([Hades II Art Direction — ArtStation](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)).
- In *Dead Cells* (from play), standing over a weapon shows its stats before you pick it up. A summary of the GDC talk says the team designed a very short gap between the end screen and a new run ([The Secrets of Dead Cells' Smart Constraints — Game Developer](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).

### 5. In production
Make each boon a `Resource` called `BoonData` with `slot`, `short_key`, `value`, and `synergy_ids`, and compute the from/to values from the current build, so the card stays honest after a balance change. Pause with `get_tree().paused = true`, set the screen's `process_mode` to `PROCESS_MODE_WHEN_PAUSED`, and call `grab_focus()` on the middle card after the guard delay. For Arabic, set `layout_direction` to right-to-left so reading starts from the right-hand card.

### 6. Limits
Brevity must not hide a price. If a card says "+40% damage" and leaves out that healing is disabled, the player finds out ten minutes later and quits. Every downside goes on the front. Keep the full formula on the details page for experts.

### 7. Taste test
> **Ask:** After three seconds with a card, can someone say which verb changes, by how much, and which owned ability it interacts with?
>
> **Reject if:** there are more than two numbers on the card's face, a downside appears only in the details, or cards differ only by rarity color.

## 16. Show dash readiness on the hero's body

**Use when:** you are showing dash, charge, or danger state without pulling the player's eye away.

### 1. Human core
Madeline hangs in the air between two walls of spikes and her hair has turned blue. You know the dash is spent and you need ground. In precise movement games the eye never leaves the hero, so information painted there arrives without a glance.

### 2. In practice
- **Show one or two states at most.** Pick what the player asks every two seconds: is the dash ready, is the charge full? Currency and keys belong in the HUD.
- **Make it big enough to see in motion.** The signal takes `15–20%` of the silhouette, or extends beyond it like hair or a scarf. Use at least a `30%` brightness difference between states as well as a hue difference.
- **Change instantly, return noticeably.** Depletion shows on the same frame. The return gets a short flash of `60–80ms`, because the player builds the next jump on it.
- **Pair color with motion.** For players who cannot tell the two colors apart, the scarf flutters when ready and hangs when spent.

### 3. Dead vs alive
The heroine jumps over a pit of spikes.
- **Dead:** a gray cooldown circle at the bottom right reads `0.8s`. You look at it, look back, and you have landed on the spikes.
- **Alive:** her copper scarf fades to ash and drops the moment she dashes. Her foot touches a narrow ledge, the scarf lights up with a light click, and you dash.

### 4. In real games
- In *Celeste* (from play), red hair means the dash is ready, blue means spent, and pink means two dashes. The talk page describes the platforming stages as very hard ([Video: The Level Design of Celeste — Game Developer](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-)).
- Artist Thomas Vasseur says the *Dead Cells* character is no taller than about 50 pixels in game. At that size, only a large mass of color will be seen ([Using a 3D Pipeline for 2D Animation in Dead Cells — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-using-a-3d-pipeline-for-2d-animation-in-i-dead-cells-i-)).
- In *Hollow Knight* (from play), the Fury of the Fallen charm surrounds the knight with a red aura when one mask is left.

### 5. In production
Split the hair or scarf into its own `Sprite2D` with a `ShaderMaterial` that has two parameters, `tint` and `flash`. Give the dash one signal, `dash_changed(available)`, with three listeners: the look, through `material.set_shader_parameter("tint", color)`, the sound, and the rumble. Then the scarf cannot say ready while the code refuses the dash. Watch a clip of your fastest room at a quarter of the screen. If you cannot tell the states apart, the mass is too small.

### 6. Limits
Stacking breaks this: green poison, blue shield, fire, and charge on one body leave no readable state. So do cosmetics: the player buys blue hair and loses the dash signal. Reserve the signal's colors and area, and block every outfit from touching them.

### 7. Taste test
> **Ask:** With the whole HUD hidden, can a viewer tell from one midair frame whether the dash is available?
>
> **Reject if:** the signal relies on hue alone with no difference in brightness or motion, more than two states show on the body together, or any outfit hides the signal.

## 17. Leave visible gaps on the map

**Use when:** you are building a metroidvania map with pins and blocked passages.

### 1. Human core
It is one in the morning, and the player opens the map to decide where to save. One corridor ends in an open line. They will not sleep. A "chest here" icon would turn that gap into a delivery. These players want to say "I remembered that door."

### 2. In practice
- **Give rooms three states:** unvisited (nothing on the paper), entered (outline only), and fully seen (outline and a light fill).
- **Show the open edge.** Draw every uncrossed exit as a rough gap in the line. Do not say what is behind it or what is needed to cross.
- **Let players place pins.** Four to six shapes, about thirty pins, and an optional note of twenty characters at most.
- **Keep the position approximate.** Light up the current room instead of moving an exact dot.
- **Open it fast:** under `150ms`, at the zoom and position the player left it.

### 3. Dead vs alive
- **Dead:** a map of the Cellars with 23 icons, a "Chests 3/7" counter, a dotted line to the quest, and 64% complete. The player follows the line and leaves without remembering one room.
- **Alive:** the same Cellars in faded ink, with two corridors that end in an open line. On one sits a broken-door pin the player placed two hours ago, noted "needs a heavy hit." Now they are holding a hammer.

### 4. In real games
- In *Hollow Knight* (from play), seeing your position takes a compass charm in a slot that could have held a combat ability, and pins are bought. One essay describes how having so many paths to remember made its writer more alert to danger ([Hollow Knight, Metroidvanias, and Storytelling (Mechanics of Magic)](https://mechanicsofmagic.com/2023/05/29/hollow-knight-metroidvanias-and-storytelling/)).
- On *Ori and the Will of the Wisps*, Thomas Mahler says the whole metroidvania becomes one huge puzzle, where changing one end of the world can break a spot at the other, across more than 300 levels. The map is the only screen that shows that puzzle whole, so put relationships between places before item counts ([Designing Ori and the Will of the Wisps — Game Developer](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-)).

### 5. In production
Store each room as a `Resource` with a `Rect2i` for its place on the map grid and an `exits` array holding each exit and its destination. Draw the map in one `Control` inside `_draw()` with `draw_polyline`, leave a gap at any exit with no recorded crossing, and call `queue_redraw()` only on change. Pins are a dictionary from `Vector2i` to shape and text, saved with the progress file.

### 6. Limits
Someone who returns after two weeks to a silent map feels lost and uninstalls. Give them a thread: their last pin, or the last thing a character told them. When fast travel is rare, every wrong guess costs five minutes of walking through cleared rooms.

### 7. Taste test
> **Ask:** Does the map show at least one unfinished place without saying what is there or how to reach it?
>
> **Reject if:** icons reveal the contents of unvisited rooms, a guide line to the objective is on by default, or an uncrossed exit looks like a closed wall.

## 18. Give every menu press some weight

**Use when:** you are polishing menu transitions, card selection, and interaction sounds.

### 1. Human core
Close your eyes while a teammate moves through the equipment menu. You should know from sound alone when they moved, equipped something, or were refused. Players arrive with their hands still in the fight, where every press has weight and recoil. The thumb should feel the decision to spend.

### 2. In practice
- **Keep times short.** Cursor movement `60–90ms`, confirm `100–140ms`, page change no more than `200ms`.
- **Never make input wait for animation.** On a press mid-transition, cut the animation and act now, or store the last press and run it at the end.
- **Move one element.** Shift the selected item by `4–8` pixels or scale it to `1.03`, and nothing else.
- **Make three sounds from one material:** a light move (friction), a confirm with a low end (weight settling), and a muffled refusal at a lower pitch. Keep the move about `12dB` quieter than the confirm, and record at least four versions of it.
- **Give each screen a material:** paper for the map, metal for the smithy, cloth for the bag.

### 3. Dead vs alive
The player equips a ring.
- **Dead:** the screen fades for `0.6s`, a blue frame glows, and a stock `click` plays, the same one used for cancel and for buying. A second press does nothing until the fade ends.
- **Alive:** the ring sinks two pixels into its leather slot with a low knock, and the ring beside it shivers. The cursor has reached the next slot before the sound dies.

### 4. In real games
- Justin Stander explains that in *Katana ZERO* every change in the text box's state is surrounded by a period when the game will not accept ambiguous input, with five frames of leniency for a late press. Lessons from refining the platforming input went into the interface ([How Katana ZERO Brought Action Into Cutscenes — Rock Paper Shotgun](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes)).
- Champicky traces the arrow that marks continuing dialogue and interactable objects in *Hollow Knight* to the stone finials of Gothic cathedrals. Even the smallest pointer can come from the world's architecture ([Hollow Knight Interface Design Analysis — Champicky](https://champicky.com/2022/03/23/hollow-knight-interface-design-analysis/)).

### 5. In production
Make a small `Autoload` called `UiFeel` and connect every button's `focus_entered` and `pressed` signals to it, so nobody animates each screen by hand. Kill the previous `Tween` before starting a new one, or movements pile up. Move a node inside the button instead of the button itself, because containers rearrange their direct children and ruin the offset. Use `AudioStreamRandomizer` so the same sample never plays twice in a row.

### 6. Limits
Try selling forty items. A pretty `0.4s` sale animation becomes sixteen seconds of waiting. Offer bulk selling with a long press and limit simultaneous sounds. For players on reduced motion, keep the sound and color change and stop the movement.

### 7. Taste test
> **Ask:** Can you press a direction or confirm during any menu animation and have the press carried out, never lost?
>
> **Reject if:** an animation blocks input for more than `100ms`, one sound serves both confirm and refusal, or the menu's material cannot be told apart from a phone app.

## 19. Let the portrait carry the tone

**Use when:** you are designing a dialogue window, portrait placement, fonts, and reading rhythm.

### 1. Human core
The face is read before the line. A raised eyebrow announces sarcasm, so the writer needs three words. Players reach dialogue after a death or before a fight, with patience for two lines. Without the face, the text swells to compensate and they skip.

### 2. In practice
- **Keep the box short.** Two lines is the target, three the hard limit. For Arabic, use `35–45` characters per line, starting at `32px` on a `1080p` screen with `1.4` line spacing to leave room for vowel marks. Background opacity `85–92%`.
- **Give the portrait a job.** Its height is `35–45%` of the screen, with at least five expressions for a main character and three for a minor one. The expression changes as the line starts, and the gaze points toward the text.
- **Set the typing rhythm.** Start at `40` characters per second, with `120ms` at a comma and `250ms` at a period. The first press completes the line, the second advances.
- **Mirror the layout for Arabic,** which reads right to left: speaker and name on the right, continue arrow on the left.

### 3. Dead vs alive
The hero returns to the gate, beaten.
- **Dead:** the box covers half the screen and the gatekeeper smiles as always: "Welcome back, brave warrior. I see you have been defeated once again by the guardian of the old tower. Do not despair, for every defeat brings you closer to victory."
- **Alive:** a raised eyebrow, arms folded: "You're back. Without the sword." A quarter-second pause, then a stifled laugh: "Don't tell me... same guard?"

### 4. In real games
- In *Katana ZERO*, the shape of the text carries emotion: wavy purple for the haughty or frightened, trembling red for the angry, steady red for a threat ([How Katana ZERO Brought Action Into Cutscenes — Rock Paper Shotgun](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes)).
- Lascurain's article on *Hades* points out that the first event is a boon from a god who talks about the player's situation, so they learn that listening pays ([Hades: Fast-Paced Storytelling — Game Developer](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling)).
- In *Celeste* (from play), portraits change expression between lines.

### 5. In production
Use a `RichTextLabel` and raise `visible_characters` over time. Arabic letters join and change shape with their neighbors, so set `visible_characters_behavior` to `VC_CHARS_AFTER_SHAPING`, or they visibly change form while typing. `[shake]` and `[wave]` act on single letters and break the joins, so shake the box or the whole word. Test the font early. LocalizeDirect warns that not all fonts support joined letters and vowel marks, and that the interface must be right to left ([Arabic Game Localization Guide — LocalizeDirect](https://www.localizedirect.com/posts/arabic-game-localization/)).

### 6. Limits
A big box ruins the scene when it covers the event, such as a boss kneeling for the first time. Move it away from the action or drop it. In combat, skip portraits and use one small line near the speaker that does not stop movement.

### 7. Taste test
> **Ask:** Cover the text. Can you tell the tone of the line from the portrait's expression alone?
>
> **Reject if:** a character who speaks more than five lines has one fixed expression, the box goes past three lines, Arabic letters appear disconnected or reversed, or a skip press picks an answer by accident.

## 20. Treat comfort settings as combat fairness

**Use when:** you are building the settings menu for accessibility, visual comfort, and color blindness.

### 1. Human core
A player with migraines closes the game after the third explosion, and nobody learns why. Another cannot tell red from green and dies to a poison pool on grass. These games promise that your death is your own fault. Comfort options make that true for every pair of eyes.

### 2. In practice
- **Offer sliders in place of switches.** Screen shake from `0` to `100%`, flash strength, player effect density, and text size at `100/150/200%`. Show them before the first scene and in the pause menu.
- **Cap flashing.** Start with a maximum of three flashes per second for any large area. When reduction is on, replace full white with a faint glow from the edges.
- **Give every danger a shape.** Parryable attacks are a circle, unparryable a spiked diamond, poison bubbles, fire tongues. Play your game in black and white for ten minutes.
- **Add a high contrast mode.** Darken the background by `40%` and draw two-pixel outlines around the hero, enemies, and projectiles in a color the player picks.

### 3. Dead vs alive
- **Dead:** one option deep in the menu: "Screen shake: On/Off." She turns it off. The barrel explodes with no weight at all, and the white flash is still there.
- **Alive:** shake at zero, flash reduced. The same barrel explodes, the enemy freezes for `40ms`, dust spreads in a ring, the controller rumbles, and the screen edge darkens for a moment. The hit arrived by another route.

### 4. In real games
- *Where Colour Meets Design* mentions color blindness simulators such as Color Oracle and explains the value of high-contrast pairs like blue and orange, and of avoiding red with green, citing *Portal* and *Splatoon*. Choosing pairs early is cheaper than a filter in the last month ([Where Colour Meets Design — Game Developer](https://www.gamedeveloper.com/design/where-colour-meets-design-colour-palettes-and-game-design)).
- Snouk notes that camera shake in *Blasphemous* is designed to raise the sense of impact, and that sound and dust add weight to Esdras's hits. With shake off, two channels remain ([Boss Design ft. Blasphemous — Snouk Design Notes](https://snoukdesignnotes.blog/2021/06/30/boss-design-ft-blasphemous/)).
- *Celeste* (from play) has an Assist Mode that slows the game and adjusts abilities without mocking the player.

### 5. In production
Send all shake through `Comfort.add_shake(amount)` and all flashes through `Comfort.flash(color, time)`. Both multiply the value by the player's setting, saved with `ConfigFile`. Then find any direct change to `Camera2D.offset` outside that gate and delete it. For interface size, use `Window.content_scale_factor` or `Theme.default_font_size`, and test your longest text at `200%` (Arabic included, if you ship it).

### 6. Limits
High contrast can expose secrets. An outline around a false wall kills the puzzle for someone who needs the option, so exclude secret objects and give them an audio clue instead. Calling these settings "Easy Mode" insults the people who need them and pushes them to play in pain.

### 7. Taste test
> **Ask:** With zero shake, reduced flash, and no color, can you still feel every hit and identify every type of danger?
>
> **Reject if:** a full-screen flash cannot be turned off, two dangers differ only by color, or comfort settings cannot be reached before the first fight.

## 21. Lead with light, hide secrets in its gaps

**Use when:** you are lighting exploration rooms to guide the main path or hint at a secret.

### 1. Human core
Put two equal torches at a fork and a new player stops. Make one slightly stronger and they walk to it, then tell you they chose. Later, a player who has learned to follow light notices one dead lamp in a lit row and feels they caught the designer hiding something.

### 2. In practice
- **One brightest spot.** Each room has a main light destination about `25–35%` brighter than its surroundings. Everything else sits `10–15%` lower.
- **Bread crumbs.** From each lamp the next one is visible, at a spacing of about `0.7` of the screen width.
- **Mark secrets by breaking a pattern,** never with a stronger light: a missing lamp in a row, a cold beam from a crack with no visible source, dust moving where there is no wind.
- **Ask who lit it.** Every light has a cause in the world: a window, a fungus, a furnace, a guard's forgotten lantern.

### 3. Dead vs alive
A fork in a flooded mine.
- **Dead:** a golden arrow floats over the upper tunnel, and lamps are spaced evenly in both. The player follows the arrow. The lower tunnel is wallpaper.
- **Alive:** a lantern swings in the upper tunnel and leaves orange on the wet rails, so you walk to it. The lower tunnel has four lanterns. The third is out, and the stone under it is cleaner than its neighbors.

### 4. In real games
- *Dead Cells* artist Gwenaël Massé says every decorative element has placement rules, even with procedural generation. Torches, for example, must be near an alcove or a door. In practice the light always points at meaningful architecture ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).
- Jeremy Gritton says the new art team on *Ori and the Will of the Wisps* took the first game apart to learn, among other things, how its compositions lead the player toward the goal ([Blending Art and Music With Ori — CGMagazine](https://www.cgmagonline.com/interviews/blending-art-and-music-with-ori-and-the-will-of-the-wisps/)).
- In *Hollow Knight* (from play), benches often have a lamp nearby, so a warm halo in the distance comes to mean rest.

### 5. In production
Build the room gray and untextured, with a dark `CanvasModulate` and only three `PointLight2D` nodes. Adjust `energy` and `texture_scale` until testers walk where you intend, then add materials. To check automatically, capture the room with `get_viewport().get_texture().get_image()`, shrink it to `64×36`, convert it to `Image.FORMAT_L8`, and print the position of the brightest spot.

### 6. Limits
Combat breaks guidance. A fire build fills the room with flames stronger than your lantern, so test the room after the fight, not before it. Marking every secret with the same glowing crack turns secrets into a checklist by the fourth. Vary the break from region to region.

### 7. Taste test
> **Ask:** In a small grayscale version of the room, does the brightest spot fall on the exit or the intended destination?
>
> **Reject if:** a light has no cause in the world, two paths are equally bright with no written intent, or an arrow was added because the lighting did not do its job.

## 22. Lower contrast as parallax layers recede

**Use when:** you are building background layers, fog, and architectural depth in 2D scenes.

### 1. Human core
From a train window, poles flash past, houses move slower, and the mountain barely moves. Those speed differences tell you how wide the land is. In a 2D game they are the only proof that the kingdom is larger than the corridor.

### 2. In practice
- **Use four to six layers.** Starting motion factors: sky `0.05`, far `0.2`, middle `0.45`, near `0.75`, play `1.0`, foreground `1.15–1.3`.
- **Let contrast die with distance.** Each farther layer loses `15–20%` of its contrast and moves toward the region's air color, until the last is two neighboring tones.
- **Bake the blur into the image.** Two pixels for near, four for middle, eight for far, at `1080p`.
- **Ration the foreground.** Dark, blurred masses cover at most `8%` of the screen and never pass over a spot where an enemy stands.
- **Put a real place in the distance.** The far layer holds a building the player will reach.

### 3. Dead vs alive
- **Dead:** a library hall with one sharp background, every book edged and shiny, moving as a single piece. The enemy's arm gets lost among the spines.
- **Alive:** the same hall in three depths of green fog. Near shelves are masses without titles, fainter shelves stand behind them, and one lamp at the far end moves slower than everything.

### 4. In real games
- 80.lv quotes a *Hollow Knight* team member commenting on a color analysis: the standard most of the time was that a thing looks good and is not hard to make out ([Breakdown: Hollow Knight's Art Style — 80.lv](https://80.lv/articles/breakdown-hollow-knights-art-style)).
- For *Ori and the Will of the Wisps*, Mahler describes simple polygons that define platforms, then testing and changes until the design is approved, and only then do artists dress it ([Designing Ori and the Will of the Wisps — Game Developer](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-)).
- *Dead Cells* paints parallax textures in gray and colors them with a gradient map, adding particles that thicken the air and clouds in the foreground ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).

### 5. In production
Give each layer a `Parallax2D` node with `scroll_scale` and `repeat_size`. Clouds use a very slow `autoscroll`. Paint layers in gray and apply a shader that reads one `GradientTexture1D` per region, so one file changes the region's air. Name nodes by factor (`far_020`, `mid_045`) so a misplaced layer is obvious. Finally hide the play layer. If anything left still pulls the eye, lower its contrast.

### 6. Limits
Vertical shafts expose the flaw. In a room three screens tall, the same factor vertically and horizontally makes the horizon slide and shows the image's edge, so lower or lock the vertical factor. A poetic foreground branch that covers a spike for half a second causes the death that players put in reviews.

### 7. Taste test
> **Ask:** With the play layer hidden, does the image get calmer and lower in contrast as layers recede?
>
> **Reject if:** the background is as sharp as the play layer, a foreground element passes over an enemy or trap, or an image edge shows at the top or bottom of a room.

## 23. Make isometric shadows tell the truth

**Use when:** you are designing levels for an isometric or tilted top-down camera and hiding secrets in them.

### 1. Human core
You push the stick up along a wall in *Tunic*, and the character keeps walking behind it. The fixed camera was hiding a passage. This view promises that you see everything, and the fun is finding the promise incomplete. It also hides height, so shadows must supply it. If one lies, the player falls and blames the camera.

### 2. In practice
- **One sun for the whole game.** Fix the light angle, starting from the upper left at an elevation of `45–60°`, so shadows always fall on a visible side.
- **The shadow is a ruler.** One unit of height casts a fixed length (start with `0.7` units) in every region. Flying bodies get a round blob directly below that shrinks as they rise.
- **A hidden passage has one clue.** Make it one and a half times the character's width, and show one thing: the end of a stair, trampled grass, or a gap of light in the wall's shadow.
- **No combat behind blocks.** Any spot where an enemy can stand is visible, or their silhouette shows through the wall.

### 3. Dead vs alive
- **Dead:** a temple court with soft shadows that point nowhere. One platform's height is a guess, a chest ended up behind a column by accident, and an archer shoots from out of sight.
- **Alive:** every shadow leans southeast. The platform's is longer than the wall's, so you know it is higher. The north wall's shadow holds a small rectangle of light that nothing explains. You go to look and find a door.

### 4. In real games
- *Tunic* (from play) hides many passages and shortcuts behind walls that block the fixed camera.
- The *Dead Cells* team says it adds unsettling background elements that appear suddenly to anyone paying attention ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).
- The ArtStation article on *Hades* describes keeping ornate backgrounds low in contrast so they recede. In a tilted view, column shadows must also not compete with danger circles on the same floor ([Hades II Art Direction — ArtStation](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)).

### 5. In production
In Godot, use a `Camera3D` with `PROJECTION_ORTHOGONAL` at a fixed angle and one `DirectionalLight3D` with `shadow_enabled`, and let no scene change its rotation. Write a small tool that casts a ray from every walkable tile toward the camera and lists the hidden tiles. Any tile not on your list of intended secrets is a level bug. In Blender, lock a camera at the same angle and judge every block through it.

### 6. Limits
When every wall is suspect, players hug the edges and stop looking at rooms. Keep hidden passages rare on the main path and denser in optional branches. With a moving sun, do not use a shadow gap as a clue.

### 7. Taste test
> **Ask:** From a still frame, can a player rank three platforms from lowest to highest using only their shadows?
>
> **Reject if:** two shadows in one scene have different angles, a hidden spot is not on the secrets list, or an enemy attacks from behind a block without its silhouette showing.

## 24. Let the sword light up the wall

**Use when:** you are combining normal maps with fire and sword effects over 2D art.

### 1. Human core
Move a torch past a painted wall with no normal map and a spot of color slides over paper. Add the map and the cracks flip as the light moves. When a sword strike lights half a column for a tenth of a second, the player's power has reached the room.

### 2. In practice
- **Step the light.** With pixel art, use three to five light levels, a map at the art's own resolution, and `Nearest` filtering.
- **Keep hit light short.** It lives `80–120ms`, its energy falls from `1.6` to zero, and its radius is one and a half times the character's height.
- **Set a light floor.** Ambient light keeps the room readable at `35–40%` even when every moving light is off.
- **Choose who gets a map.** Walls, platform edges, and armor first. Small plants and effects do not need one.
- **Cap the count.** Start with eight simultaneous lights around the hero. The oldest goes out first.

### 3. Dead vs alive
A burning sword strikes beside a column.
- **Dead:** a transparent orange circle covers column, enemy, and floor equally, like a colored filter on the lens.
- **Alive:** the strike comes from the left, and only the column's left grooves catch fire. A crack's shadow flips for an instant, and everything returns to blue.

### 4. In real games
- *Dead Cells* exports every character frame from a simple 3D model as an image with its normal map, then shades it with a basic toon shader. The artist says the lighting system replaced the per-frame shadows drawn by hand in an earlier prototype ([Using a 3D Pipeline for 2D Animation in Dead Cells — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-using-a-3d-pipeline-for-2d-animation-in-i-dead-cells-i-)).
- The game's environment maps were painted by hand in Photoshop, because ready-made plugins gave a flat result or an embossed look like a coin ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).
- Daniel van Leeuwen says much of the dynamic light in *Ori and the Will of the Wisps* relies on hand-painted maps, about 30,000 of them ([How Ori Blends Art and Music — Inverse](https://www.inverse.com/gaming/ori-will-of-the-wisps-interview)).

### 5. In production
Put the art and its map in a `CanvasTexture` (`diffuse_texture`, `normal_texture`) and use it in the `Sprite2D` or tile atlas. On `PointLight2D`, a low `height` gives grazing light that brings out cracks, and a high one flattens them. Exclude projectiles with `light_mask` and `range_item_cull_mask`. With no time to paint maps, build the tile as simple blocks in Blender and bake its normals at game resolution. Always test the character flipped horizontally, where light can hit the wrong side.

### 6. Limits
A fire build may spawn twenty moving lights that bury an enemy's windup flash. Keep the cap, and always keep enemy threat light above it. Measure frame time in your worst room, on weak devices.

### 7. Taste test
> **Ask:** In a still frame of the hit, with the sword covered, can you tell the light's direction from the wall alone?
>
> **Reject if:** light tints the whole surface evenly, a generated map makes stone look stamped on a coin, or the scene becomes unreadable when moving lights go out.

## 25. Give darkness a rule players can learn

**Use when:** you are designing a horror region or dark depths that make the player feel fragile.

### 1. Human core
A minute ago you saw enemies at the edge of the screen and chose when to engage. Now you see three steps, and every sound is a possibility. After ten hours of mastery, the player walks carefully again. That works only if the darkness follows a rule they can learn.

### 2. In practice
- **Define three zones:** light (safe), half-light (edges only), and black, which has a consequence after `3–5s` with a sound that climbs through the count.
- **Set a minimum range.** Never shrink the hero's vision circle below two and a half times their height. Every enemy shows an eye glint or makes a sound at least `0.4s` before attacking.
- **Keep the islands close.** One light point per `40–60s` of walking. The region takes six to ten minutes on a first pass.
- **Teach before the danger.** Show the rule in a room that cannot kill: a moth flies into the black and does not come out.
- **Open the exit.** Right after the region, give the player a wide, lit space to breathe.

### 3. Dead vs alive
A crypt under the monastery.
- **Dead:** brightness is cut to `5%`, with the same enemies and pits as anywhere else. The player turns up the monitor.
- **Alive:** the hero's candle covers a room and a half. Footsteps stop when you stop. You run to the next brazier, and when it catches, you see finger marks on the wall, heading back the way you came.

### 4. In real games
- Composer Gareth Coker describes Mouldwood Depths in *Ori and the Will of the Wisps* as the team's first experiment with a lack of light in gameplay, scored with fifty string players performing the same phrase with slight differences ([How Ori Blends Art and Music — Inverse](https://www.inverse.com/gaming/ori-will-of-the-wisps-interview)).
- Jeremy Gritton adds that the sound matches the feeling of suffocation as the darkness starts to close around Ori ([Blending Art and Music With Ori — CGMagazine](https://www.cgmagonline.com/interviews/blending-art-and-music-with-ori-and-the-will-of-the-wisps/)).
- An essay on *Hollow Knight* notes a contradiction between opening inscriptions that suggest a thriving kingdom and dark tunnels that say the opposite ([Hollow Knight, Metroidvanias, and Storytelling (Mechanics of Magic)](https://mechanicsofmagic.com/2023/05/29/hollow-knight-metroidvanias-and-storytelling/)).

### 5. In production
Use a very dark blue `CanvasModulate` instead of pure black, and a `PointLight2D` on the hero whose energy follows the region's rule through a `Tween`. Tie one `darkness` value from zero to one to three things: light radius, an `AudioEffectLowPassFilter` on the music bus, and the approach sound. Check values with the screen in grayscale, a habit Gritton mentions in the Inverse interview, because color can fake separation.

### 6. Limits
A cheap screen in a sunny room turns half-light into black, and compressed streaming turns it into blocks. Test on your worst screen and offer brightness calibration before the region. Never put an unmarked lethal pit in the dark, because that death teaches nothing. For later crossings, reward survivors with a permanent lamp.

### 7. Taste test
> **Ask:** Can a player who has left the region explain the rule of the darkness in one sentence?
>
> **Reject if:** turning up the monitor removes the tension, a lethal danger has no sound or glint before it, or the player walks more than a minute without a light point.

## 26. Give every region a landmark players can name

**Use when:** you are placing visual anchors in a large map or a branching region.

### 1. Human core
Ask a player how to reach a hidden shop and they say: "Go down at the broken statue, then left until you hear water." People learn cities by things they can see and name. In lookalike corridors, they open the map every minute.

### 2. In practice
- **One main landmark per region,** plus three smaller ones. Test each as a black silhouette 64 pixels tall, and never repeat a basic shape in two regions.
- **Show it before they reach it.** It appears in the far background of at least three earlier rooms, slightly larger each time.
- **Place it at the fork, never in a dead end,** where the layout makes the player pass two or three times.
- **Make it a witness.** It says what this place used to do, and it changes at least one time with the story: it falls, lights up, or gets covered.

### 3. Dead vs alive
A junction in an old aqueduct.
- **Dead:** four identical exits and the same ornate column as in six other rooms. The player closes the map, takes two steps, and opens it again.
- **Alive:** a huge water wheel stands still in the middle, with a child's shoe in one of its buckets. The player saw it from afar ten minutes ago. Now this place is "the Wheel," with the market above it and the prison below.

### 4. In real games
- In *Hollow Knight* (from play), the fountain statue in the City of Tears stands in the rain at the heart of the city, an anchor whenever paths split.
- *Dead Cells* got a mandatory elevator before the Ramparts and a long tunnel before the Sewers, because a sudden change would have felt illogical. The artist says these additions show players their direction and location ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).
- Van Leeuwen says ability trees looked identical in the first *Ori*. In *Ori and the Will of the Wisps* each one is unique, and its shape represents the ability it grants ([How Ori Blends Art and Music — Inverse](https://www.inverse.com/gaming/ori-will-of-the-wisps-interview)).

### 5. In production
Start in Blender with black, untextured masses and line up every region's landmarks on one sheet. If you need labels to tell them apart, redesign. Show the landmark in earlier rooms as an image in a `Parallax2D` with a different motion factor per room. Then write a short check on the room data that finds the nearest landmark through the exits and prints any room more than three away.

### 6. Limits
An unreachable tower costs some players twenty minutes of jumping at ledges. If it is decoration, make the distance say so, or give it an ending. In a generated roguelite, tie landmarks to fixed nodes (the start, the shop, the room before the boss).

### 7. Taste test
> **Ask:** Can a player describe the route between two points in the region using things they saw, with no room name or compass direction?
>
> **Reject if:** two landmarks have similar silhouettes, more than three rooms in a row hold nothing nameable, or a main landmark is visible only when you stand beside it.

## 27. Make the room answer the hero's steps

**Use when:** you are bringing rooms to life with grass, dust, and chains that react to movement and combat.

### 1. Human core
One of the first things many *Hollow Knight* players do in Greenpath is hit the grass. There is no reward. The leaves scatter, and they hit it again. If nothing in a room shakes when you land from five meters up, you are a ghost passing a painting.

### 2. In practice
- **Build three rings of effect.** Passing: grass bends `10–15°` within `80ms` and returns in `400–600ms` with a slight overshoot. Hitting: cuts, breaks, sparks. Heavy landing: everything hanging within three tiles shakes.
- **Let the material answer.** At least three materials (stone, water, wood), each with its own footstep and four to eight particles.
- **Add a small random delay** of `0–120ms` between neighbors. Chains that shake together look like a machine.
- **Stay quieter than the enemy.** No decoration moves more than half the range of the weakest enemy's smallest windup.
- **Set a budget** of 12 to 20 reactive objects per room.

### 3. Dead vs alive
An abandoned kitchen with hanging pots and flour sacks. The hero drops hard from the balcony.
- **Dead:** the pots stay still while a curtain at the back ripples in a loop that has nothing to do with the landing.
- **Alive:** the pots tremble, two collide, and a third rings late. Flour dust rises around the hero's feet. The first strike splits a sack, and a white thread runs from it until the fight ends.

### 4. In real games
- Mahler says the *Ori and the Will of the Wisps* team set up hundreds of objects to respond to Ori's movement, and credits this for Niwen feeling more alive than the first game's world ([Designing Ori and the Will of the Wisps — Game Developer](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-)). Gritton explains that footsteps follow the material: grass, stone, or wood ([Blending Art and Music With Ori — CGMagazine](https://www.cgmagonline.com/interviews/blending-art-and-music-with-ori-and-the-will-of-the-wisps/)).
- In a comment quoted by 80.lv, a *Hollow Knight* developer explains that backgrounds move through code, with some exceptions, and not through hand-drawn animation ([Breakdown: Hollow Knight's Art Style — 80.lv](https://80.lv/articles/breakdown-hollow-knights-art-style)).

### 5. In production
For grass, use one shader that offsets the top of the sprite by a `bend` parameter. An `Area2D` catches `body_entered`, reads the velocity's direction, then runs `tween_property(grass, "material:shader_parameter/bend", 0.0, 0.5)` with `TRANS_ELASTIC`. Turn on Local to Scene for the material, or all the grass in the room bends together. Chains and lamps need only a springy rotation in a ten-line script. Stop off-screen processing with `VisibleOnScreenEnabler2D`.

### 6. Limits
If jars drop coins, even a few, players will hit every jar in every room and the action turns into cleaning. Make most breakables worthless. Dense swaying grass hides small enemies and spikes, so keep it below the knee in combat rooms.

### 7. Taste test
> **Ask:** If the hero enters a room, jumps, and swings at the air one time, do at least three things move because of them?
>
> **Reject if:** all motion in the room is loops that ignore the player, neighboring objects shake at the same moment by the same amount, or decoration moves more visibly than an enemy's windup.

## 28. Put two forces in conflict in every room

**Use when:** you are defining the architecture and culture of the game's world before drawing assets.

### 1. Human core
Complete this sentence about your world: "This place was built for ..., then it became ..." If the halves match (an evil castle that became more evil), nobody will remember it. Places stay in mind when they hold two arguing facts, like a tree strangling the machine that controlled the rain.

### 2. In practice
- **Choose the pair as verbs.** "Grows" against "controls," "repents" against "adorns." Adjectives give decoration, verbs give events.
- **Let one side dominate each region.** Start with `70/30` and flip it in the last region.
- **Work the contact line.** At least five meeting details per region: a root lifting a tile, incense soot on a screen, rust coloring an old basin.
- **Give each side a shape language.** Curves for one, right angles for the other, and a different color temperature.
- **Ban the third side.** Delete any asset that belongs to neither, however beautiful.

### 3. Dead vs alive
A shrine inside a reactor.
- **Dead:** a neon dragon on a metal wall, random pipes, and red lanterns because they look "Eastern." Swap the dragon for a skull and nothing changes.
- **Alive:** the offering bowl sits under a leaking coolant pipe, its rim white with salt. Priests have tied red threads to the valve, each with a maintenance date. They pray to the machine so that it will not stop.

### 4. In real games
- An Xbox Wire interview about *Nine Sols* says themes such as nature against technology and the meaning of life and death shaped the story, and names *Akira* and *Ghost in the Shell* as art inspirations beside Taoist thought ([How We Brought a Taopunk World to Life — Xbox Wire](https://news.xbox.com/en-us/2024/09/27/nine-sols-how-we-brought-a-taopunk-world-to-life/)).
- Enrique Cabeza of *Blasphemous* says Seville is full of religious images that represent suffering and tragedy, and lists Goya and Holy Week among the influences ([Blasphemous Interview — DarkRPGs](https://darkrpgs.home.blog/2019/09/20/interview-with-the-game-kitchen-the-spanish-team-behind-the-dark-metroidvania-blasphemous/)).
- *Dead Cells* joins architecture inspired by the Isle of Skye between the tenth and thirteenth centuries with alchemy: cold, hard stone against copper, glass, and arcane symbols ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).

### 5. In production
In Blender, build one family of pieces per side and a small third set of contact pieces that join both. Give the third set your best time. Use vertex colors as a mask for moss or rust spreading from the meeting point. In Godot, add a Custom Data Layer called `family` to the tiles and count tiles per room to get the real ratio.

### 6. Limits
A line of the Quran on a floor the hero walks over, or a religious symbol used on an enemy without knowing its meaning, is a direct insult. Know the culture as its own people do (as with Seville), consult them before drawing, or invent rituals that belong to nobody.

### 7. Taste test
> **Ask:** Does every main room hold at least one piece where one side has left a mark on the other, beyond standing next to it?
>
> **Reject if:** the second side's elements could be removed without changing the place's meaning, the team cannot explain a cultural symbol it uses, or a third style appears for no reason.

## 29. Earn the vista and leave players in control

**Use when:** you are building reveals and balconies after a stretch of tense combat or exploration.

### 1. Human core
After forty minutes under low ceilings and a boss that took nine attempts, you push a door. The camera pulls back, and your hero is a dot above the city you crossed. The view shows how far you came and how much is left. The tightness before it does the work.

### 2. In practice
- **Squeeze, then open.** Two screens before the view, lower the ceiling, darken the colors, and narrow the corridor. Place the view after `8–12` minutes of tension.
- **Pull back slowly.** Widen the view by about `30%` over `1.5–2.5s`, eased at both ends, with full player control throughout. If the player walks out, the camera returns with them.
- **Keep the hero small, in the lower third.** The horizon sits in the upper third, with empty space between.
- **Silence the music too.** One or two seconds of wind alone, then the tune returns quieter.
- **Keep it rare.** One big view per region, and five in the whole game as a start.

### 3. Dead vs alive
- **Dead:** after the boss, control is taken away and the camera flies over a generic castle for twelve seconds with full orchestra and a gold title. The player looks for the skip button.
- **Alive:** after the same boss, a plain wooden door. The frame widens with your steps onto the balcony. Only wind. Below is the water wheel where you got lost, small as a coin, and on the horizon one light in a dark tower.

### 4. In real games
- Massé says the *Dead Cells* team made the contrast between inside and outside as stark as possible, and that rushing from a dim room into blinding sunlight always feels good. They use complementary palettes indoors because these suggest enclosure ([Dead Cells Art Deep Dive — Game Developer](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)).
- *Celeste* (from play) places binoculars that let you move the camera and see what is coming. The talk page mentions arranging the maps of the sprawling areas that make up the mountain ([Video: The Level Design of Celeste — Game Developer](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-)).
- In *Hollow Knight* (from play), Quirrel sits on a bench at a window over the rainy City of Tears, and you can sit there too.

### 5. In production
Put an `Area2D` at the threshold that starts a `Tween` on `Camera2D.zoom` from `Vector2(1, 1)` to `Vector2(0.75, 0.75)` with `TRANS_SINE` and `EASE_IN_OUT`. In Godot 4 a smaller value shows more. Widen `limit_top` and `limit_right` in the same area, or the camera stays locked. In pixel art, fractional zoom makes pixels shimmer, so keep zoom fixed and move `offset` and the depth layers. Save that the view was shown.

### 6. Limits
A balcony the player crosses twelve times on the way back becomes a speed bump. Run the full pullback one time, then make it fast or remove it. Never put an enemy here, because a distant camera means smaller telegraphs.

### 7. Taste test
> **Ask:** Does the view show at least one place the player has been and one they will reach, with control still in their hands?
>
> **Reject if:** no tightness comes before it, control is taken for more than two seconds, or the horizon is generic and holds nothing from the game's actual map.

## 30. Use four edge shapes for the whole game

**Use when:** you are drawing tiles, platforms, and spikes, or checking that collision matches the art.

### 1. Human core
Players choose a landing spot in midair, with less than half a second to sort every shape: stand, cling, die, or nothing. If they fall through a carefully drawn shelf onto spikes, they stop trusting the art and jump timidly.

### 2. In practice
- **Four edges only.** To stand: a light line two pixels thick on top of the block. To climb: vertical grooves. To kill: sharp points that break the ground line. Decoration: no edge at all. Colors change between regions, shapes never do.
- **Match collision to art.** The standing surface sits on the drawn line within one pixel. A spike's damage area is `15–25%` smaller than its drawing, in the player's favor.
- **Keep decoration honest.** In jumping rooms nothing decorative rises more than three pixels above the ground line, and no tile-wide horizontal shelves are drawn in the background.
- **Run the fifth-of-a-second test.** Show a frame for `0.2s` to someone who has never played and ask them to point to a safe place.

### 3. Dead vs alive
A ruined ballroom with hanging chandeliers.
- **Dead:** two chandeliers hold you, and three are painted in the background with the same shine and size. You jump to the nearest, fall through, and die.
- **Alive:** solid chandeliers have a flat copper dish on top with a shiny edge. The background ones are pale masses with no edges. Broken candles point up where they hurt.

### 4. In real games
- Ludonauta's analysis of *Hollow Knight* points to the complete absence of platforms you jump through from below. Every surface is solid and predictable, so players never stop to ask ([The Hidden Genius Behind Hollow Knight's Terrain Design](https://ludonauta.itch.io/platformer-essentials/devlog/1084669/the-hidden-genius-behind-hollow-knights-terrain-design)).
- A summary of the *Dead Cells* talk shows last-moment jumps: for a few frames after the foot leaves the edge, the jump still counts ([The Secrets of Dead Cells' Smart Constraints — Game Developer](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- In *Celeste* (from play), spikes do not hurt you while you move the way their points face, as intuition expects.

### 5. In production
Add a custom data layer called `affordance` to the `TileSet` with four values: `stand`, `climb`, `hazard`, and `decor`. Write a check that walks the cells of every `TileMapLayer` with `get_cell_tile_data()` and prints any tile that has a collision shape and is `decor`, or is `stand` with no collision. Turn on Visible Collision Shapes in the Debug menu and capture every room with it and without it. The difference is your fix list.

### 6. Limits
Too much marking gives you yellow paint, and the world looks like a training ground. Derive the edge from the place's material, such as trampled moss or metal polished by feet. A secret wall may lie if the lie favors the player and comes with a crack or a sound. Ground that looks solid and kills without warning has no defense.

### 7. Taste test
> **Ask:** In a frame without color, can you sort every visible surface into stand, climb, hazard, or decoration without trying it?
>
> **Reject if:** a background ornament has the shape of a platform, a spike's empty space hurts before its drawing does, or standing edges differ between regions without earlier teaching.
