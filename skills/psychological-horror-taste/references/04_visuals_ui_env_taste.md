# Psychological horror: color, UI, and environments

30 entries. Read the index, then only the entries you need. Entries 1 to 10 cover color, 11 to 20 UI, 21 to 30 environments and light.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Reserve warm light for safe rooms](#01-reserve-warm-light-for-safe-rooms) | You are lighting the first save room and its corridor, and fixing the safety and danger colors for the whole game. |
| 02 | [Spend saturated red like ammunition](#02-spend-saturated-red-like-ammunition) | Red shows up in several places and no longer means danger, or you are picking a warning-screen color. |
| 03 | [Give every stain a physical cause](#03-give-every-stain-a-physical-cause) | You are aging a room or an abandoned building and placing rust, mold, and stains. |
| 04 | [Make the pastel world worth losing](#04-make-the-pastel-world-worth-losing) | You are building a sweet dream world that hides a trauma, and choosing the moment its colors drop. |
| 05 | [Allow one dominant neon source per frame](#05-allow-one-dominant-neon-source-per-frame) | You are lighting a parallel world or a night street with signs, or a shot starts to look like cyberpunk. |
| 06 | [Lock the retro palette to one file](#06-lock-the-retro-palette-to-one-file) | You are adopting an 8-bit or PS1 style and writing the palette file and internal resolution. |
| 07 | [Mark usable objects with value, not paint](#07-mark-usable-objects-with-value-not-paint) | Testers sweep every drawer to find the one that opens, or someone suggests yellow paint. |
| 08 | [Drain color too slowly to notice](#08-drain-color-too-slowly-to-notice) | You are writing the color table for the chapters, or chapter one looks as pale as the last. |
| 09 | [Choose a fog color for each area](#09-choose-a-fog-color-for-each-area) | You are choosing fog color and view distance for an outdoor area or a long corridor. |
| 10 | [Keep glitch flashes rare, short, and optional](#10-keep-glitch-flashes-rare-short-and-optional) | You are about to add any flash or screen glitch, or setting up the flash reduction option. |
| 11 | [Make the player hold the gauge](#11-make-the-player-hold-the-gauge) | You are turning a counter or menu into a device the hero holds (watch, radio, old screen). |
| 12 | [Show wounds through gait and heartbeat](#12-show-wounds-through-gait-and-heartbeat) | You are replacing the health bar with gait, pulse, and the screen edges. |
| 13 | [Draw the inventory as a cramped space](#13-draw-the-inventory-as-a-cramped-space) | You are drawing the inventory screen and setting grid density and selection color. |
| 14 | [Guide with light instead of waypoints](#14-guide-with-light-instead-of-waypoints) | Players get lost in a level and someone suggests an arrow or a distance marker. |
| 15 | [Let the hero write on the map](#15-let-the-hero-write-on-the-map) | You are designing the map, its locked-door marks, and the hero's comments on it. |
| 16 | [Choose fonts by who wrote the text](#16-choose-fonts-by-who-wrote-the-text) | You are choosing the game's Arabic and Latin fonts and the contrast of its reading text. |
| 17 | [Let the menu lie, never the function](#17-let-the-menu-lie-never-the-function) | You are writing a deliberate glitch in a menu, a button, or a save screen. |
| 18 | [Show the paper, then the clean text](#18-show-the-paper-then-the-clean-text) | You are displaying a letter, prescription, or diary page, especially with right-to-left Arabic text. |
| 19 | [Design menus for shaking hands](#19-design-menus-for-shaking-hands) | Players die inside a menu, or you are about to bind the healing and weapon buttons. |
| 20 | [Build the evidence board inside one mind](#20-build-the-evidence-board-inside-one-mind) | You are building an evidence board or thinking room in place of a quest log. |
| 21 | [Keep a readable edge in every dark shot](#21-keep-a-readable-edge-in-every-dark-shot) | Players complain that the game is too dark, or you are about to hand over any low-light scene. |
| 22 | [Size the building for someone else](#22-size-the-building-for-someone-else) | You are setting furniture size, ceiling height, and camera height in the gray-box stage. |
| 23 | [Give every light a source and owner](#23-give-every-light-a-source-and-owner) | You are placing any new light, or a room looks lit for no reason. |
| 24 | [Show the shadow before the body](#24-show-the-shadow-before-the-body) | You are preparing the first appearance of a monster or threatening person, and timing the visible warning. |
| 25 | [Stop the room at one exact minute](#25-stop-the-room-at-one-exact-minute) | You are furnishing a suddenly abandoned room that should tell its story without a note. |
| 26 | [Teach a space, then break one rule](#26-teach-a-space-then-break-one-rule) | You are designing a corridor or building whose length or layout changes between two visits. |
| 27 | [Take sounds away before the important moment](#27-take-sounds-away-before-the-important-moment) | You are distributing music across the map, or a sound comes before every danger. |
| 28 | [Put a real event behind the wall](#28-put-a-real-event-behind-the-wall) | You are designing sounds behind doors and walls, or a pursuer who is heard before being seen. |
| 29 | [Build dread from bass players can hear](#29-build-dread-from-bass-players-can-hear) | You are making a bass hum or a dissonant layer, or about to trust a "fear frequency" file. |
| 30 | [Hold every asset to one detail charter](#30-hold-every-asset-to-one-detail-charter) | You are buying a ready-made asset or mixing art sources in one scene. |

## 01. Reserve warm light for safe rooms

**Use when:** you are lighting the first save room and its corridor, and fixing the safety and danger colors for the whole game.

### 1. Human core
A player in a long blue corridor sees honey-colored light under a far door and speeds up, because that color means a stove and someone awake. Once the warm room has kept its promise three times, they plan around it, and only then does betrayal cost them something. Cold color makes the rest of the building belong to nobody.

### 2. In practice
- Fix one color pair for the whole game. Starting point: refuge light `#E8A95B` and its lit wood `#8A5A33`, against danger wall `#2B3A42` and deep shadow `#11181C`. Honey on the cold wall gives about 5.7:1, readable from the far end without an arrow.
- Keep warm rare: start below 10% of the frame outside the refuge and around 60% inside it. More outside erases the meaning of coming back.
- Leave 3–5 meters of transition where both lights mix, so the player walks into safety instead of crossing a drawn line.
- Keep the promise two or three times, then break it once per chapter: same lamp, same color, and a chair that has moved.

### 3. Dead vs alive
- **Dead:** an asylum under one uniform blue filter, save room included. Behind the door is a slightly lighter blue and a floppy disk icon. The player never relaxes, and leaves without fear.
- **Alive:** the guard's room has one desk lamp, a mug, and a wool blanket. The light stops exactly at the threshold, where bluish tile begins. Two hours later the lamp is on as usual, the mug is hot, and nobody else is in the building.

### 4. In real games
- *Alan Wake 2*: [Designooor's reading of the game's lighting](https://designooor.com/alan-wake-2/) sets the honey lamps and amber shopfronts of Bright Falls against another world of cold reflections, and describes the warm corner as a soft voice offering a comfortable lie. [PCWorld's review](https://www.pcworld.com/article/2131457/alan-wake-2-review-horror-psychological-thriller-as-an-art-house-masterpiece.html) sees the same divide in the pacing: ordinary conversations in a daytime diner break up horror stretches spent mostly alone.
- *Little Nightmares* (from play): Six's yellow coat and lighter flame are the warmest things in many of the ship's rooms, so warmth is something you carry and worry about.

### 5. In production
In Godot 4, take the cold from `WorldEnvironment` through a low-energy `ambient_light_color`, and take warmth only from an `OmniLight3D` with a visible body (lamp, stove). Store both colors in one resource every scene reads, because five near-identical honeys ruin it. In 2D, a cold `CanvasModulate` with a warm `PointLight2D` does the same job. Add an "Is it a refuge?" column to the asset list and ban honey from every row that answers no.

### 6. Limits
If the first warm room betrays the player, every honey light afterwards reads as a trap, and you lose both comfort and betrayal. For players who cannot tell the two colors apart, back the difference with brightness and sound: a lighter refuge with a crackling stove or a murmuring radio.

### 7. Taste test
> **Ask:** Reduce a corridor shot and a refuge shot to one average-color square each. Would someone who has never played know which one to sleep in?
>
> **Reject if:** honey appears on something that neither promises safety nor deliberately betrays it, such as a decorative sign or an ammo box.

## 02. Spend saturated red like ammunition

**Use when:** red shows up in several places and no longer means danger, or you are picking a warning-screen color.

### 1. Human core
After an hour in a dull gray world, a player opens a door on a black wall with one red spot, and their thumb stops before they understand why. That pause is the goal. If they have already seen red on barrels, signs, and the ammo counter, they walk past the same spot like a traffic light.

### 2. In practice
- Reserve one shade, say `#C4121E` (91% saturation), over black `#0B0B0D`, and ban it from every other asset. Pull other reds, such as brick and copper, below 35% saturation.
- Start with 5–8 appearances per hour, tied only to direct physical danger or a moment of psychological collapse.
- Do not set text in this shade on the black: 3.2:1 is below the 4.5:1 that comfortable reading needs. Use `#FF6B6B` (about 7.1:1) for warning text and leave crimson to large shapes.
- Repeat every meaning red carries in shape or motion, because some players see it as a dark brown that sinks into the black.

### 3. Dead vs alive
- **Dead:** a black main menu with a dripping red title, red buttons, a red health frame, and blood all over the first corridor. When the monster arrives, no color is left to announce it.
- **Alive:** forty minutes of concrete and yellowed paper. Above the safe in the manager's office is a lentil-sized light, `#C4121E`, off since the game began. The player comes back from the basement and it is on.

### 4. In real games
- *FAITH: The Unholy Trinity*: in [a Game Developer interview](https://www.gamedeveloper.com/design/faith-the-unholy-trinity), Airdorf describes trying to hold each monster to two colors at most, and says that dark red usually means a fleshy creature while dark gray means an enemy closer to a ghost. Color became a vocabulary nobody has to explain.
- *Alan Wake 2*: [Designooor's analysis](https://designooor.com/alan-wake-2/) describes a frame that lives on cold neutrals and then places a sliver of saturation with surgical precision, such as a red sign licking the edge of a window curtain.
- *Signalis* (from play): red sits in screens, warnings, and flash cuts over a muted metal world, as if the system itself were screaming.

### 5. In production
Write a short check script that reads level screenshots with `Image.get_pixel()`, computes the share of pixels near the reserved shade, and prints any scene above 1% without permission. Make crimson one shared material named `mat_reserved_red`, so a project search lists every use. To make it glow in the dark, raise its `emission_energy_multiplier` slightly instead of lighting the whole room.

### 6. Limits
Flashing saturated red is a real danger to people with photosensitive epilepsy. Keep any red pulse that fills a large part of the screen under three flashes per second, with an option to switch it off completely. Red must also keep one meaning: if it is danger in chapter one and the key door in chapter three, the player hesitates at a door they should open.

### 7. Taste test
> **Ask:** Collect every shot where the reserved crimson appears in an hour of play. Can you write a two-word dramatic reason under each one?
>
> **Reject if:** even one shot is there because "it looks better," or any small text is set in crimson on black.

## 03. Give every stain a physical cause

**Use when:** you are aging a room or an abandoned building and placing rust, mold, and stains.

### 1. Human core
Rust runs down from the screw, follows the waterline, and collects where damp stood for years. Put it in the right place and players believe the building was cared for, then neglected, and ask who stopped and why. Age sprayed on evenly tells them that an artist owned a brush.

### 2. In practice
- Build the palette from five colors only: wet black `#17130F`, clay `#3B2F26`, rust `#7A4326`, mold `#5C6650`, dirty plaster `#A59A86`. Let rust alone go above 60% saturation, and keep it under 8% of the frame.
- Place damage by material cause: a stain for each leak, a rust line under each piece of metal, mold in corners the sun does not reach. If you cannot name the source of a stain, delete it.
- Thicken debris and dirt away from the light and thin it in lit patches, so the eye has somewhere to rest.
- Leave one clean surface in every decayed room, such as a picture with wiped glass. It means somebody came by yesterday.

### 3. Dead vs alive
- **Dead:** one stock rust texture repeated at the same density on the wooden door, the tiles, and the plastic chair, with a brown filter on top.
- **Alive:** an apartment bathroom where plaster has swollen above the tub only. A brown line runs down from the tap and bends around a clean rectangle, the size of a box that stood here until recently. The medicine shelf is white and dust-free.

### 4. In real games
- *Silent Hill 2*: [Spilled's article on Masahiro Ito](https://spilled.gg/how-masahiro-ito-created-silent-hill-2s-most-iconic-monsters/) documents the influence of Horst Janssen, known for exploring death and decay, and says the spatial works of Christo and Jeanne-Claude inspired the second game's Otherworld.
- Michael Tran's abandoned corridor: in [an 80.lv breakdown](https://80.lv/articles/light-shadows-in-environments), feedback said the floor was too clean for the damage on the walls and ceiling, so debris was added in the dark areas and reduced in the lit ones.
- *Darkwood* (from play): muted earth colors bring ground, trunk, and corpse close in value, so the player stares before every step.

### 5. In production
In Blender, paint damage as a vertex color layer (Vertex Paint) over a few textures, and let the material blend clean and moldy by channel. In Godot 4, place stains with `Decal` nodes using `texture_albedo` and `modulate` (they need the Forward+ or Mobile renderer), and name each node after its source: `leak_pipe_2f`, `rust_hinge`. The name forces you to think of a cause. Before handing the room over, delete a fifth of the stains and compare shots. The cleaner one usually wins.

### 6. Limits
A fully earthy palette kills readability. A brass key on a rusty table vanishes, and the player spends ten minutes sweeping walls with the cursor. Keep a clear brightness gap between important objects and the surface under them. If every room starts moldy, nobody notices the place getting worse, so begin with a building that is only tired and let it sicken.

### 7. Taste test
> **Ask:** Pick three stains in the room at random. Can you point at the thing that caused each one?
>
> **Reject if:** two stains of identical shape share a frame, or there is rust on a material that does not rust.

## 04. Make the pastel world worth losing

**Use when:** you are building a sweet dream world that hides a trauma, and choosing the moment its colors drop.

### 1. Human core
A child draws their house in candy colors and leaves one room blank. Ask about it, and they say the crayon ran out. Pastel in this genre is a mask worn by someone who does not want to remember. The player has to enjoy it, because the blow comes from losing a place they liked and agreed to believe in.

### 2. In practice
- Mask palette: violet `#CDB8F0`, blue `#A9D6F5`, pink `#F9D3E0`, cream `#FFF3C9`. All sit above 90% brightness and below 35% saturation. Use no real black, even in shadows.
- Truth palette: white `#F5F5F5` and black `#0A0A0A` only, with no intermediate grays to soften the fall.
- Plant one element from the truth palette in the pastel world every 20–30 minutes: a black lamp, a door with no color. No character comments on it the first few times.
- Make the switch a hard cut. A slow fade gives players time to protect themselves.

### 3. Dead vs alive
- **Dead:** a pink garden full of creepy grins and black eyes from the first minute. The player never believes the cheer, so its opposite has no force.
- **Alive:** a picnic on a checkered cloth, friends arguing over the last slice of cake. The tree's shadow is violet like every other shadow, except one friend's, which is pure black. Nobody mentions it, and the camera does not move in.

### 4. In real games
- *OMORI*: [Intermittent Mechanism's analysis](https://intermittentmechanism.blog/2025/08/30/omoris-fantastical-pacing-problem/) describes an opening in a nearly empty white space, then a door to a playroom in pastels dominated by purple and blue, while the hero stays monochrome. One person does not belong in the picture, and it is you.
- *Crow Country*: Adam Vian says in [a Source Gaming interview](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/) that the theme park offered fairy-tale areas along with back rooms, staff corridors, and offices. The cheerful front and its grim back share one building, separated by a service door.

### 5. In production
Do not turn the world black and white by lowering `adjustment_saturation` in `Environment` alone, because light pastel becomes a washed-out gray with no harshness. Give the important scenes a second color version (Palette Swap) with a `ShaderMaterial` that reads pixel brightness and picks one of the two colors around a threshold you tune by hand. Start at 0.55. Check every character in both versions, since features drawn in one color over a close one disappear at the threshold.

### 6. Limits
The biggest risk is a mask that runs too long. The same *OMORI* analysis criticizes the game's pacing and argues that one extended stretch in the dream world stopped the game dead because it put nothing at stake. If the pastel goes an hour without a new question about the truth, cut it. Watch the text too: white on `#FFF3C9` is close to unreadable, so use a dark ink such as `#2A2440` for dialogue.

### 7. Taste test
> **Ask:** Show five minutes of the pastel world, with one planted element in them, to someone who does not know the genre. Do they say they would like to stay, and then notice on their own one thing that does not fit?
>
> **Reject if:** they call the game scary before the fall, or finish the five minutes having noticed nothing off.

## 05. Allow one dominant neon source per frame

**Use when:** you are lighting a parallel world or a night street with signs, or a shot starts to look like cyberpunk.

### 1. Human core
A neon sign on a crowded street is an advertisement. On an empty street the same sign feels like someone calling only you, in a city with no customers left, and the player wonders who it was lit for. Every extra sign weakens that question, until you have a pretty cyberpunk street with no fear in it.

### 2. In practice
- Allow one dominant neon source per frame, plus a second at a quarter of its intensity at most, over a cold neutral base: `#161B22` for darkness and `#2C3640` for walls.
- Use two colors for the entire parallel world: cyan `#35C4D7` for the path that moves you forward, magenta `#C23A8A` for whatever takes you back. Never explain the rule. Let repetition teach it.
- Let wet ground double the single source. A stretched reflection is calmer than a second sign, and cheaper.
- For sign text the player must read, cyan on the dark base gives 8.3:1 and magenta only 3.5:1. Keep magenta for large letters.

### 3. Dead vs alive
- **Dead:** an alley with nine pink, blue, and green signs, purple fog, and bloom that melts the edges. It makes a good phone wallpaper, and the player has no idea where to look.
- **Alive:** an underground parking lot and a single cyan hotel sign with one letter missing. Its reflection in a puddle has every letter. The player walks closer and finds that the reflected name is a different one.

### 4. In real games
- *Alan Wake 2*, the Dark Place: Sam Lake says in [a GamesBeat interview](https://gamesbeat.com/why-it-took-remedy-13-years-to-create-the-creepy-detective-tale-of-alan-wake-2-sam-lake-interview/) that the place steals from Alan's mind, and that the idea was a twisted, dirty New York in the manner of *Taxi Driver*. The neon there is one particular person's memory. [Designooor's analysis](https://designooor.com/alan-wake-2/) describes a sick magenta leaking over wet asphalt and a cold cyan swallowing brick, as part of what it calls disciplined neon.
- A plainer environment: Michael Tran says in [an 80.lv article](https://80.lv/articles/light-shadows-in-environments) that shadows in the corridor added noise until shadow casting was off on some elements. Strong neon does the same with cages and pipes.

### 5. In production
In Godot 4, build the sign from an emissive material (`emission_enabled`) for the visible shape, plus an `OmniLight3D` or `SpotLight3D` with a short range, starting at 4 meters, to light the wall. Emission alone does not light its surroundings in the default setup. Raise `glow_hdr_threshold` in `Environment` until the tubes glow and the walls do not. Turn off `shadow_enabled` on secondary signs and save the shadow for the dominant source. Review every frame with one question: which sign will I switch off?

### 6. Limits
Keep neon out of the game's real world. If a café in the normal town has a cyan sign, nobody will notice they crossed over. The common technical failure is fully saturated red and blue on OLED: on some panels small letters look fringed and tire the eye within seconds.

### 7. Taste test
> **Ask:** Switch off the dominant source in the scene. Does the place almost disappear, and the way forward with it?
>
> **Reject if:** the shot stays colorful and understandable without it. The neon is spread around as decoration, and half the sources must go.

## 06. Lock the retro palette to one file

**Use when:** you are adopting an 8-bit or PS1 style and writing the palette file and internal resolution.

### 1. Human core
Twelve gray pixels at the edge of the forest. A tree, maybe. Then they move. A player who sees a fully detailed monster starts measuring it at once. One who sees twelve pixels fills in the rest from memory, which knows better than you what scares them. The limit is a contract: you get less than you need, and what you get is exact.

### 2. In practice
- Start with eight colors for the whole game. For a dark game: `#0B0B0D`, `#4A4A52`, `#D8D8C8`, `#2F5FBF`, `#5B0F14`, and three chosen to suit the location. Keep them in one file, and do not add a ninth before deleting one.
- Cap colors per element: two for the monster, one for the hero, one for a tool. Review rejects anything above.
- Fix an internal resolution, for example `320×180`, and scale it by a whole number (×4, ×6). Fractional scaling gives uneven pixels and exposes the trick.
- Keep one color out of the first hour, then bring it in at a single moment. In a palette this tight, its first appearance is an event.

### 3. Dead vs alive
- **Dead:** a high-resolution image pushed through a "pixel" filter that leaves two hundred overlapping shades, with a smooth anti-aliased font on top. It looks neither old nor modern.
- **Alive:** a house in a single blue, surrounded by black, its window four yellow pixels. The player walks around it, comes back, and counts three. No sound plays.

### 4. In real games
- *FAITH: The Unholy Trinity*: the developer describes in [a Game Developer interview](https://www.gamedeveloper.com/design/faith-the-unholy-trinity) using the original Apple II, ZX Spectrum, and Commodore 64 palettes as a color guide and not avoiding bright colors, which clash with a disturbing story. The hero is blue, so the house is blue, correct or not.
- *Crow Country*: Adam Vian argues in [an interview with Patch magazine](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country) that the PS1 era suited horror because its low image resolution asks you to fill the gaps with your imagination.

### 5. In production
In the Godot 4 project settings, set the base window size to the small resolution, Stretch Mode to `viewport` with integer scaling, and the default texture filter to Nearest. To hold everything to the palette, put a `ColorRect` in the last `CanvasLayer` with a material that reads the screen through `hint_screen_texture` and replaces each pixel with the nearest color from an 8×1 texture. Draw Arabic text on a separate full-resolution layer, or use a bitmap font designed for Arabic at 12 pixels or taller, because the three dots on some letters merge below that.

### 6. Limits
Three potions in three close colors in an eight-color world means guessing, so tell them apart by shape or change the puzzle. The limit also fails when broken by accident: a soft shadow at 40% opacity creates shades that were never in the file, and the player stops trusting that what they see is intended.

### 7. Taste test
> **Ask:** Run a unique-color counter on a raw screenshot. Is the result equal to or lower than the number of colors in the file?
>
> **Reject if:** any shade appears that is not in the palette file, or two pixels of different sizes share a frame.

## 07. Mark usable objects with value, not paint

**Use when:** testers sweep every drawer to find the one that opens, or someone suggests yellow paint.

### 1. Human core
A player who runs the cursor over every drawer has stopped being afraid and started cleaning. The eye can pick out the important object from a small brightness difference before the player is aware of it, so the discovery stays theirs. Yellow paint says a developer came through and did not trust them. In an asylum abandoned for twenty years, nobody was there to paint the ladder.

### 2. In practice
- Make an interactive object at least 15–20 points brighter (V in HSV) than what is directly behind it, and more if progress depends on it. Example: a handle `#A8946F` on a door `#3A332B` gives 4.2:1, while the trim `#4A4035` on the same door gives 1.2:1.
- Tilt the hue slightly warm for things you can take and slightly cool for decor. A 10–15 degree shift is enough, and nobody notices it as a rule.
- Use what the place offers: shiny scratches around a lock that is opened often, dust wiped off a drawer, window light falling on the lever.
- Offer a "Highlight interactables" setting with a clear outline of at least 3:1 contrast for players who need it.

### 3. Dead vs alive
- **Dead:** an office with twenty identical drawers, one of which opens. The proposed fix is a pulsing yellow glow and a big hand icon visible from three meters.
- **Alive:** all twenty drawers are dusty. One has a slightly cleaner handle, and its top catches the lamp. The player opens it first try and feels clever, as they should.

### 4. In real games
- *Little Nightmares VR*: the Iconik team explains in [an 80.lv interview](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design) that the third-person camera of the earlier games did a lot for readability and for pointing at what matters, and that losing it in VR changed how players understand the puzzles. If you change the camera, redo the readability work.
- *SOMA*: Adrian Chmielarz complains in [an article on The Astronauts](https://www.theastronauts.com/2015/09/soma-and-the-lost-layer-of-narrative-design/) that some computers work while others that look the same do not, and that identical buttons, even blinking ones, do nothing. A quiet value difference solves this.
- Michael Tran split the corridor walls into at least two colors or materials to steer the eye, as described on [80.lv](https://80.lv/articles/light-shadows-in-environments).

### 5. In production
Put every interactive object in a group named `interactable`. Then write a tool script that captures the room, converts it to grayscale, computes the brightness gap between each object and its surroundings, and prints whatever falls below the threshold. Fix the gap with the texture first, then with a small light that has a plausible source. Giving every handle the same shiny material is yellow paint in another color.

### 6. Limits
Too quiet turns into pixel hunting, especially on a handheld in a bright room, where a 15-point difference disappears completely. Test on a cheap screen at medium brightness. And if everything light is important, players stop looking at rooms and scan them for the light thing.

### 7. Taste test
> **Ask:** Show the room to a new person for two seconds. Is the right object among their first two picks?
>
> **Reject if:** two objects look identical, one responds and the other does not, and nothing visible separates them.

## 08. Drain color too slowly to notice

**Use when:** you are writing the color table for the chapters, or chapter one looks as pale as the last.

### 1. Human core
Five hours in, a player says, "This game has started to bother me and I don't know why." You show them a shot from the first hour, and they go quiet. Nobody told them the yellow had left. People adapt to a room that dims a little at a time, and end up sitting in the dark believing it is evening. The collapsing hero does not notice either, so the player shares the blindness.

### 2. In practice
- Give each chapter three values in a table: saturation, light temperature, contamination color. Suggested saturation over five chapters: 1.0, then 0.92, 0.82, 0.70, 0.55.
- Keep the difference between two consecutive scenes under 5%, and hide bigger jumps behind a cut: a loading screen, sleep, a door.
- Start contamination in the shadows alone, shifting from `#1A1C22` to `#1E2A1C`, and let the green climb into the midtones two chapters later.
- Bring back a familiar place or ritual at three points from the same angle, so the player has a reference without being told to compare.

### 3. Dead vs alive
- **Dead:** a sanity meter drops, the screen goes gray after two minutes, and a pill brings the color back. The player has learned that color is a resource to refill.
- **Alive:** in chapter one the kitchen window lets sun onto a yellow tablecloth. In chapter three the cloth is the color of straw. In chapter five the sun is in the same place, the cloth is gray, and the hero says, "Nice day out."

### 4. In real games
- *Signalis*: [Hannan's Medium article](https://medium.com/hannans-game-corner/signalis-a-love-letter-to-silent-hill-2-77bcccc7eb3a) recounts a simple waltz in Ariane's room and its return in a secret ending, with the same room now full of rot and filth. The movement is the same and the place has sickened. The article also describes locations decaying further with each cycle.
- *Alan Wake 2*: [Designooor's analysis](https://designooor.com/alan-wake-2/) notes that the meaning of warmth shifts as characters move, so a warmth you would swear belonged to a kitchen turns on you. There the meaning changes while the color stays, a quieter version of the same technique.

### 5. In production
Turn on `adjustment_enabled` in the `Environment` resource and move `adjustment_saturation` with `create_tween().tween_property(env, "adjustment_saturation", 0.92, 600.0)` during free play (ten minutes). For the contamination color, use `adjustment_color_correction` with one gradient texture per chapter. Save the chapter number in the game state and do not tie color to elapsed run time, or the look will differ after a reload. Capture an automated reference shot from the same point in every chapter and line them up in one file.

### 6. Limits
A puzzle that depends on color, such as wires or bottles, becomes unsolvable in the last chapter. Exempt those objects or replace their color with a symbol. A common mistake is starting chapter one pale "because it's a horror game," which leaves no warmth to take away.

### 7. Taste test
> **Ask:** Put the first-chapter and last-chapter shots of the same corner side by side. Is the difference shocking, although no tester mentioned it while playing?
>
> **Reject if:** a player comments on the change as it happens, or the average saturation of chapter one is less than 1.5 times that of the last.

## 09. Choose a fog color for each area

**Use when:** you are choosing fog color and view distance for an outdoor area or a long corridor.

### 1. Human core
Fog tells you the world goes on and stops you from seeing it. A real wall is a comfort, a known end. A street whose far side you cannot see is a cell you carry with you, and the color decides what kind: light gray is forgetting, stagnant green is unbreathable air, black is something moving toward you. Keep the default color and tune only the density, and you get a curtain over missing assets.

### 2. In practice
- Pick a color per area with a written meaning. Starting points: forgetting `#9BA1A0`, stagnation `#5E6A54`, threat `#0C0E10`.
- Set two distances: where things begin to fade (about 4 meters) and where they vanish (12–18 meters in a street, 6–8 indoors). Put your doubtful shapes in the space between.
- Show a threatening object as a silhouette, darker or lighter than the fog, for at least two seconds before its features clear.
- Match horizon and sky to the fog color within 5%, or a line gives away the map's size.

### 3. Dead vs alive
- **Dead:** thick, uniform white fog over a night forest, hiding that the trees end after fifty meters. Every direction looks alike, so the player opens the map every ten seconds.
- **Alive:** a town street in fog the color of wet ash. At the edge of sight stands the outline of a phone booth. You walk up, and it is one. At the next edge is a shape of the same height. You take two steps closer. It takes two back.

### 4. In real games
- *Silent Hill 2*: [this Medium article](https://medium.com/@lifeisagame.business/why-the-original-silent-hill-2-still-defines-psychological-horror-2dbcfeeaaf4f) reads the game's psychological structure starting from the long, gloomy walk through the woods, before any encounter. From play: the road begins in gray-white, and you cannot see the end of what you chose.
- *Crow Country*: in [Patch](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country), its director describes an enemy that is an undefined, jittering mass of pixels coming out of fog caused by short draw distance. A technical limit became the timing of an entrance.
- *Alan Wake 2*: [Designooor](https://designooor.com/alan-wake-2/) notes that its fog sits in pockets and corners instead of arriving as one blanket.

### 5. In production
For the general cover in Godot 4, turn on `fog_enabled` and set `fog_light_color` and `fog_density` in `Environment`. For pockets, use `volumetric_fog_enabled` with `FogVolume` nodes and a `FogMaterial` with its own `density` and `albedo`, placed in doorways and hollows. Volumetric fog needs the Forward+ renderer, so give weak devices a flat fallback: transparent planes with a slowly moving fog texture. In 2D, noise moving over a `CanvasLayer` at two different speeds is enough.

### 6. Limits
Without a sound, a lamppost, or a continuous curb to follow, an open area becomes dull circling. Keep the distance between landmarks under twice the view range. Calibrate bright fog against the player's flashlight, because the white bounce blinds the whole screen and makes them switch off the one enjoyable tool.

### 7. Taste test
> **Ask:** Change only the fog color in the same scene to another area's shade. Does the place take on a different meaning you can name in one word?
>
> **Reject if:** a line shows between fog and sky, or a full minute of walking passes with no silhouette crossing the edge of sight.

## 10. Keep glitch flashes rare, short, and optional

**Use when:** you are about to add any flash or screen glitch, or setting up the flash reduction option.

### 1. Human core
"Did you see that?" the player asks the friend beside them, and neither is sure. A good flash leaves that question and withdraws. It resembles a memory slipping out: a face in a mirror, a room in another color for under a tenth of a second, then everything as before. The player does see it, for too short a time to inspect it.

### 2. In practice
- Flash length is 50–100 milliseconds, or 3–6 frames at 60 fps. Shorter can get lost in frame drops, and longer becomes a shot.
- Flashes come singly, at least 4 minutes apart. Suggested budget: 6 per chapter.
- Never exceed three flashes in any one second, whatever the reason, and avoid full-screen saturated red. Start with `#8A2A33` over a quarter of the frame instead of `#B3001B` over all of it.
- Tie each flash to a specific object in the room that belongs to the repressed memory. A player who goes back to the object finds a meaning.
- Provide a "Reduce flashes" setting that replaces them with a faint 400-millisecond color fade, and offer it before the first launch.

### 3. Dead vs alive
- **Dead:** a screaming face fills the screen with a loud sound every three minutes, under a stock RGB glitch. The player turns the volume down and waits for the timer.
- **Alive:** the hero passes the closed door of a child's room. For five frames the door is open and the light inside is yellow, without a sound. The player goes back and finds it closed, the handle still shaking.

### 4. In real games
- *Signalis*: [Hannan's article](https://medium.com/hannans-game-corner/signalis-a-love-letter-to-silent-hill-2-77bcccc7eb3a) describes the false ending, where multiple images flash over a gray version of Elster, and also criticizes how close it sits to a famous shot from the anime *Evangelion*. The technique is strong, and a literal borrowing pulls anyone who recognizes it out of the moment.
- *Alan Wake 2*: director Kyle Rowley says in [a GameDaily interview](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/) that they tried to vary visual and audio scares and keep them to a minimum, because players become desensitized. [Designooor](https://designooor.com/alan-wake-2/) picks out the camera flash that goes off like an accusation and leaves a bruise in the afterimage.

### 5. In production
Put a full-screen `ColorRect` in a high `CanvasLayer` with a shader material whose `strength` parameter starts at zero. Fire it with `Tween.tween_property(rect.material, "shader_parameter/strength", 1.0, 0.0)` and return it after 0.08 seconds. Route every flash through one function, `request_flash(id)`, that checks three things: the player's setting, the time of the last flash, and whether the object is in camera view. The reduce option then covers even a flash someone wrote into a side scene.

### 6. Limits
The trick breaks once the player can predict it. A flash at every door teaches them to close their eyes at doors. It also breaks in compressed video streams, where five saturated frames turn into ugly blocks, so test the scene on a medium-quality recording before approving it.

### 7. Taste test
> **Ask:** After a single flash, do two players disagree about what they saw and agree about where it was?
>
> **Reject if:** any flash bypasses the reduce option, a sequence exceeds three per second, or a loud sound is attached to one.

## 11. Make the player hold the gauge

**Use when:** you are turning a counter or menu into a device the hero holds (watch, radio, old screen).

### 1. Human core
A soldier's pocket watch sometimes lies, stops if nobody winds it, and has to be taken out to be read. Information held in the hand costs two seconds of looking down while the corridor stays open ahead, and the fear lives in those two seconds. A floating menu gives the same information for free.

### 2. In practice
- Choose a year, a technology, and a country before drawing any icon. List five devices that existed in that year and divide the interface functions among them.
- Give every device a measured cost. Start at 0.4 seconds to take out and 0.3 to put away, with walking slowed to half during both. Do not freeze the world.
- Give each device one deliberate flaw: a hand that runs slow, a screen that needs a second to warm up, a radio that picks up a station that should not be running.
- Phosphor green `#9FE8B0` on `#0C1410` gives about 13:1, and amber `#FFB454` about 10.6:1. Keep scan lines over text at 15% opacity or less.

### 3. Dead vs alive
- **Dead:** an "old screen" frame drawn around a modern menu with rounded buttons and soft shadows, and the game pauses completely when it opens. The device is wallpaper.
- **Alive:** the hero lifts a field radio to hear instructions. The flashlight in the other hand drops toward the floor, and all they can see is their boots and the doorsill. Halfway through the message, a shadow moves on the sill.

### 4. In real games
- *Amnesia: The Bunker*: creative lead Fredrik Olsson recounts in [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/) how the team found the dynamo flashlight, felt at once that it was the First World War, and built around it. One period tool combined light, effort, and noise in something you work by hand.
- *FAITH: The Unholy Trinity*: Airdorf used abandoned speech software for the game's voices and explains in [Game Developer](https://www.gamedeveloper.com/design/faith-the-unholy-trinity) that it sounds just human enough to be disturbing.
- *Signalis* (from play): tuning frequencies on the radio module solves puzzles and affects some enemies, so the menu is both a tool and an organ in the heroine's mechanical body.

### 5. In production
Build the screen content as a normal `Control` interface inside a `SubViewport`, then pass its `ViewportTexture` to the material on the 3D device. Update the `SubViewport` only when needed. In 2D, a `Sprite2D` for the hand with an attached `Label`, moved by a `Tween`, is enough. Prototype on paper first: cut the device out, hold it, and try to read three numbers from it while walking.

### 6. Limits
A physical device becomes a punishment if the player needs it forty times an hour. Ammo, and the map during a chase, need a shorter route. Someone on a distant or handheld screen will not read a watch hand thirty pixels long, so add a zoom option and a spoken or plain-text option that gives the same value.

### 7. Taste test
> **Ask:** Remove everything on screen that the hero cannot touch. Does the player still know how much fuel and time are left?
>
> **Reject if:** the device did not exist in the story's period, or a physical-looking interface stops the world whenever it opens.

## 12. Show wounds through gait and heartbeat

**Use when:** you are replacing the health bar with gait, pulse, and the screen edges.

### 1. Human core
Ask an injured person how much health they have left and they will not say 37%. They will say their leg won't hold and they hear their heart in their ears. A number turns the wound into arithmetic. Reading their own walk and breath leaves the player unsure whether they can take one more hit, and that doubt should last the whole game.

### 2. In practice
- Use only four states: healthy, hurting, in danger, on the edge. More than that cannot be read without numbers.
- Give each state two signals from two different senses. Suggestion for the third: a stumbling walk 15% slower and a heartbeat at 120 beats per minute, with loud sounds choked by a filter starting at 3500 Hz.
- Darken no more than 20% of the screen area, at the edges, and never touch the middle third.
- Make the state clear within two seconds of looking, even with the sound off. If the walk is not enough, add a hand on the hip.

### 3. Dead vs alive
- **Dead:** a shiny red bar at the top left with a beating heart icon, and every hit fills the frame with stock blood splatter that hides the door the player is running for.
- **Alive:** after the second hit, the hero leans on the wall whenever they stop, and leaves a palm print. The player comes back down the same corridor and sees five prints, each lower than the one before.

### 4. In real games
- *Amnesia: The Bunker*, the armed blind man: Olsson explains in [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/) that wearing the gas mask narrows vision and muffles hearing, so the man is harder to track, but it hides the phantoms the gas causes. The body's state arrives through sight and hearing alone.
- *Alan Wake 2*: Kyle Rowley describes in [GameDaily](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/) wanting the player on the edge of death most of the time without dying, because replaying a scene makes the surprise predictable. That only works if players can tell they are on the edge.
- *SOMA* (from play): you heal by putting your hand into a living growth on the wall. Injury shows in disturbed vision and heavy movement, with no number.

### 5. In production
Write one variable, `wound_state`, from 0 to 3, and let every system listen for its change signal. The `AnimationTree` swaps the walk, the heartbeat player changes `pitch_scale`, and an `AudioEffectLowPassFilter` on the world bus lowers `cutoff_hz` with a 0.6-second `Tween`. Add controller vibration through `Input.start_joy_vibration()` on each beat, with an off switch. The wall print is one `Decal` placed on contact, capped at thirty per scene.

### 6. Limits
This fails in fast combat, where a player hit every four seconds needs an immediate answer. For players who cannot hear the pulse or tell the walks apart, offer a "Describe condition" option that shows a written word when the bag opens. Worst is a loud heartbeat that never stops: after ten minutes of it, the player takes the headphones off.

### 7. Taste test
> **Ask:** Show four silent three-second clips of the hero walking. Can a new person order them from healthy to worst without a mistake?
>
> **Reject if:** the injury effect hides a door, an enemy, or the player's footing in any shot.

## 13. Draw the inventory as a cramped space

**Use when:** you are drawing the inventory screen and setting grid density and selection color.

### 1. Human core
A suitcase on a bed, and someone sitting on it to close the zipper. Anyone who has traveled knows the negotiation over what to leave behind. The inventory screen in survival horror is those few seconds, and the eye should feel the squeeze before it counts the slots. An elegant grid with wide gaps and floating icons says there is plenty of room.

### 2. In practice
- Fill 70–80% of the screen with the grid, and let each item nearly touch its slot's edges (margin 4% at most). Air around the icon cancels the crowding.
- Slot borders `#8E9299` on `#1A1B1E` give 5.5:1, so the bars stay visible. Do not use crimson `#C4121E` for the selection border (only 2.8:1). Try `#FF6B6B` at 6.2:1.
- Give full slots more visual weight than empty ones: an inner shadow and a color one step darker. One glance should give the count.
- When an item is refused for lack of space, shift the whole grid 2–3 pixels with a sound of straining cloth, and let the item hang for half a second before it falls.

### 3. Dead vs alive
- **Dead:** a frosted glass window with 24 rounded slots and a "Your bag is full!" dialog with a green OK button.
- **Alive:** six slots fill the frame like morgue drawers. Five are taken, and the sixth holds a key whose lock the player has not found in an hour. Holding a box of ammo, they move the cursor between key and bandage several times before deciding.

### 4. In real games
- *Signalis*: [a Game Studies paper](https://gamestudies.org/2502/articles/kalmanlehto/) describes its play as tied to a hostile environment, scarce resources, and repeated tactical decisions. From play: only six slots, drawn as coldly as a military operating system, make every item a question about another item.
- *Crow Country*: Adam Vian says in [Patch](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country) that the player should worry about running out of resources without actually running out and getting stuck. Worry is this screen's goal. Total depletion is a balance error.
- *Little Nightmares*: the team considered an inventory and quickly dropped it, Dave Mervik says in [Game Developer](https://www.gamedeveloper.com/design/crafting-the-bizarre-off-kilter-gameworld-of-i-little-nightmares-i-), because it complicated a tactile core built on grabbing things. Ask first whether your game needs this screen.

### 5. In production
Use a `GridContainer` inside a `PanelContainer`, reduce `h_separation` and `v_separation` to 2, and draw slots with a `StyleBoxFlat` whose corners are zero. Render icons from the game's own models with a single side light, so the weapon looks heavy. Keep colors and borders in one `Theme`. For the refusal shake, move the container's `position` with a `Tween` and return it, with an option to turn shaking off.

### 6. Limits
Visual tightness plus many steps makes players hate the interface. If discarding an item takes four presses, they are tense about you instead of the place. It also fails when the storage box is always one room away: the screen is suffocating and the decision weighs nothing.

### 7. Taste test
> **Ask:** Look at a screenshot for one second. Do you know how many slots are left, and does it feel as if nothing more will fit?
>
> **Reject if:** the empty space around icons is larger than the icons, or the selection border cannot be seen on a dim screen.

## 14. Guide with light instead of waypoints

**Use when:** players get lost in a level and someone suggests an arrow or a distance marker.

### 1. Human core
Float an arrow over a door and the player watches it all the way and never sees the walls. Fear needs someone who is looking. Without the arrow, they read the place as a lost person would: where the light is, which door is open, where the air comes from. That reading lets doubt in, because a place that leads you may have a reason.

### 2. In practice
- At every entrance, check what the eye sees first. It must be the goal or the way to it. Test by blurring the shot heavily and finding the brightest spot.
- Build each stop like a small stage: a quiet background, floor lines or pipes that point, and one light about twice as strong as its surroundings.
- After the dramatic lighting, do a second, gentle pass whose only job is to connect the stops, with weak lights that show on the floor while their source goes unnoticed.
- Place a confirmation every 20–30 seconds of walking: a generator getting louder, a sign, a door of a kind they have already passed. If a tester is lost for more than 90 seconds, change the place and do not add an arrow.

### 3. Dead vs alive
- **Dead:** a yellow circle over the door marked "34 m," visible through walls. The player runs in a straight line through three rooms that took a month to design.
- **Alive:** a dark reception hall. The waiting chairs are all pushed in one direction, as if everyone had stood up at once. At that end hangs a green exit sign, half burned out. The player walks to it to find out what they saw.

### 4. In real games
- *SOMA*: Thomas Grip writes in [the game's design pillars](https://frictionalgames.com/2013-12-the-five-foundational-design-pillars-of-soma/) that a game constantly flashing objectives and arrows keeps the player from engaging with the world on a deeper level, and that some effort in making progress forces them to map the place in their mind.
- *Little Nightmares VR*: having lost control of the camera, the Iconik team designed points of interest as small stages, then added a second lighting pass that quietly connects them, as it explains on [80.lv](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design).

### 5. In production
Log each tester's position every half second to a file and draw the paths over the level map. Dense knots show where people got lost. To review composition in the editor, place a fixed `Camera3D` at each entrance, named like `entry_view_01`, and capture a picture from it after every lighting change. Offer optional help inside the world: a button that makes the hero glance in the right direction.

### 6. Limits
On maps the player revisits, the light that led them the first time lies the second time if it has not changed. Update the scene after every objective: a lamp goes off, a curtain opens. With five equally strong light sources, the player chooses at random and thinks it was a decision.

### 7. Taste test
> **Ask:** Pause at the entrance of each main room and blur the image. Does the brightest spot or clearest line lead to the required route?
>
> **Reject if:** in any room on the main path, three of five players cannot pick the exit within a minute and a half without help.

## 15. Let the hero write on the map

**Use when:** you are designing the map, its locked-door marks, and the hero's comments on it.

### 1. Human core
"Locked from inside." Three hurried words beside a door on a paper map. Someone stood at that door and heard something behind it. Hours later the player opens the map and reads their own day: here I ran, here I forgot the bandage. In psychological horror, that hand can start writing things that did not happen.

### 2. In practice
- Use only five fixed marks: a zigzag for a locked door, a circle for a puzzle, an arrow for a one-way passage, a question mark for a sound, a strike-through for what is finished.
- Draw each mark in front of the player the first time, with 0.6 seconds of pen movement and a scratching sound, then keep it silent.
- Add one written comment per area, four words at most, in the character's voice: "Smells like gas." "Don't come back here."
- Change the handwriting with their state: slanted and controlled in chapter one, pressed and broken in the last. Alter three properties at most: slant, pressure, letter size.
- Ink `#1B1A17` on dark paper `#A8946F` gives 5.9:1, enough for lettering of at least 24 pixels at 1080p.

### 3. Dead vs alive
- **Dead:** a round minimap that turns with the player and shows enemies as red dots, under an old-paper texture.
- **Alive:** a folded sheet with a coffee stain over half the second floor. The hero has written, "Stairs here, I think." In chapter four, beside a room the player has not entered yet, is "Opened it. Closed it." in the hero's handwriting.

### 4. In real games
- *Crow Country*: Adam Vian says in [Source Gaming](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/) that the map separates puzzles you must solve from optional secrets, which respects the player's time without solving anything for them. Vian adds in [Patch](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country) that the puzzles exist to push the character back and forth between rooms, which makes a map that remembers necessary.
- *Silent Hill 2* (from play): James marks the map in red pen at doors that will not open and at blocked roads. After a whole building of them, the town seems to refuse you one door at a time.

### 5. In production
The map is a `TextureRect` holding the paper, with one node per mark on top, shown according to world state variables. Draw marks gradually by adding points to a `Line2D` in sequence, or by moving a mask over the image. Save an ID and a writing time for each mark, so you can later add one the player did not write. Use scanned real handwriting for the comments. Handwriting fonts repeat identical letters, and readers spot it at once (in Arabic, in alif and lam).

### 6. Limits
Use the unreliable comment once or twice. If the map lies about navigation the player needs, they pay half an hour for a joke. Put the lies in psychological comments and keep door states always honest. Avoid piles of old marks: erase what is finished or fade it to 30% opacity.

### 7. Taste test
> **Ask:** Open a player's map after three hours. Can you tell from the marks alone where they went and where they were afraid?
>
> **Reject if:** two different players have identical maps after the same time, or any comment needs zooming to be read.

## 16. Choose fonts by who wrote the text

**Use when:** you are choosing the game's Arabic and Latin fonts and the contrast of its reading text.

### 1. Human core
The most frightening paper in a government office is set in a very ordinary font. It says your request is denied and no appeal is possible. A font in psychological horror is the voice of whoever wrote the text: an institution that does not know your name, a machine, a person whose hand shakes. Letters dripping blood have no voice, because nobody in the story wrote them.

### 2. In practice
- Three fonts at most: the institution's, the human's (hand or typewriter), and a neutral interface font. Beside each, write who in the story uses it.
- Set reading text in `#E6E1D6` on `#121314`, at 14.3:1. Pure white on pure black makes a tiring halo in a dark room.
- Arabic needs at least 26 pixels at 1080p and a line height of 1.5, because its dots and vowel marks take more room than Latin.
- Never add letter spacing to Arabic. It breaks the joins between letters. For coldness, choose a geometric font such as IBM Plex Sans Arabic, or a monospaced one such as Kawkab Mono.
- Distort titles only, one word at a time, for less than a second.

### 3. Dead vs alive
- **Dead:** a title in an eroded "horror" font, with notes, menus, and subtitles set in it too. Small marks have vanished (in Arabic, the hamza), and the player guesses half the words in an important scene.
- **Alive:** a white form in a cold geometric font: "Reason for absence: ______." Someone has filled it in with small handwriting: "I wasn't absent. I'm here." Below it, a red stamp: Accepted.

### 4. In real games
- *Signalis*: [Hannan's article](https://medium.com/hannans-game-corner/signalis-a-love-letter-to-silent-hill-2-77bcccc7eb3a) points to the direct, almost clinical language of the forms and posters around the game, part of an authoritarianism planted in every detail of the world. Paper there is the face of the system.
- *Alan Wake 2*: [GamesBeat](https://gamesbeat.com/why-it-took-remedy-13-years-to-create-the-creepy-detective-tale-of-alan-wake-2-sam-lake-interview/) describes a dirty New York whose walls carry detailed graffiti that sends messages to Wake. The lettering addresses one person, so the wall speaks.

### 5. In production
Define the three roles in a `Theme` as type variations of `Label`, and never set a font by hand in a scene. Add a complete Arabic font to the `fallbacks` list of every Latin font so empty boxes never appear. When revealing text letter by letter, set `visible_characters_behavior` to reveal after shaping. Otherwise Arabic letters change form on screen as each new one arrives. Before buying a font, test it with a line containing «ڤ لإ ئـ ـة ١٢٣» (a rare letter, a ligature with a mark, joined forms, and Arabic digits).

### 6. Limits
Beautiful handwriting becomes an obstacle after the fifth line. If a document runs past forty words, show it in the reading font with the original behind it. A common trap is localizing a game with a typewriter font into Arabic with a default Naskh (book-style) font, which erases the institution's whole personality.

### 7. Taste test
> **Ask:** Replace the content of three documents with random text. Can you still tell from the font alone which the institution wrote and which a person wrote?
>
> **Reject if:** reading text falls below 4.5:1, or a hamza or dot disappears on a 1080p screen at normal sitting distance.

## 17. Let the menu lie, never the function

**Use when:** you are writing a deliberate glitch in a menu, a button, or a save screen.

### 1. Human core
The menu is where the player goes to breathe, because the monster cannot reach them there. Breaking that unwritten agreement once shakes them in a way no monster can. The same agreement protects their save, their settings, and their time, so breaking it carelessly costs real trust in the software, outside the story.

### 2. In practice
- Two or three incidents in the whole game, each at a scripted moment of collapse in the story.
- Change words before visuals. One altered word on a familiar button is stronger than a shattering screen. Example: "Quit" becomes "Still here?" the one time the menu opens, then changes back.
- Keep a no-go zone for function: saving, settings, actually quitting, purchases, and accessibility options always work normally. If the quit button's label changes, what it does stays the same.
- Do not imitate a real fault such as a blue screen or a "corrupted file" message. The player will close the game and file a report.

### 3. Dead vs alive
- **Dead:** the menu trembles from the first screen, letters scramble at random, and "I see you" pops up every fifteen minutes. The player looks for the option to disable it.
- **Alive:** an ordinary load menu with three slots for ten hours. After the sister's death a fourth appears, dated tomorrow, location "Home." It cannot be selected, the other three work as always, and it is gone the next time the menu opens.

### 4. In real games
- *Signalis*: the author of [the article on Hannan's Game Corner](https://medium.com/hannans-game-corner/signalis-a-love-letter-to-silent-hill-2-77bcccc7eb3a) took the false ending for the real one until they looked closely at the main menu and saw that New Game had become Begin. One word, no noise, and real information: the game was not over.
- *Alan Wake 2*: narrative designer Molly Maloney says in [GameDaily](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/) that players learn the mechanics and build an expectation, and that you can then work with that behavior and turn it around.
- *FAITH*: its creator describes the effect of cutscenes impossible on old hardware as a cursed-media mood, wanted without sliding into breaking the fourth wall, according to [Game Developer](https://www.gamedeveloper.com/design/faith-the-unholy-trinity).

### 5. In production
Create a resource named `ui_lies` that holds, for each incident, an ID, a story condition, the replacement text, and how many times it appears. The menu queries it on opening and shows the text, while the button's `pressed` signal stays connected to its original function. Store a "shown" flag in the save file so the incident does not repeat. Write a small automated test that opens the menu in every story state and confirms that saving and quitting work.

### 6. Limits
A player using a screen reader or a second language may take the lie literally, so put the correct text in the element's description. The most common failure is a deliberate glitch that coincides with a real one. Nobody reports the bug, because they think it is part of the story.

### 7. Taste test
> **Ask:** After seeing the incident, did the tester say something about the story or the hero, without asking whether the game was broken?
>
> **Reject if:** any incident delays saving or quitting or changes their result, or repeats with the same text twice.

## 18. Show the paper, then the clean text

**Use when:** you are displaying a letter, prescription, or diary page, especially with right-to-left Arabic text.

### 1. Human core
A letter turns up in a coat pocket. The player wants to see where it was folded and where it got wet, and also to read it before the thing walking upstairs arrives. Teams often sacrifice one. Use two layers: the paper says who wrote it and in what state, and the clean text says what they wrote.

### 2. In practice
- Order: the paper appears first for a full 0.8 seconds with no text over it. Then the "Read" button becomes available and opens the clean layer in 0.15 seconds.
- Reading layer: text `#EDE6D8` on `#14130F` at 92% opacity, about 15:1. Or ink `#1B1A17` on light paper `#EFE7D6`, about 14:1.
- For Arabic, one column 45–60 characters wide, aligned right and not justified, because justification opens gaps between words.
- Leave something in the original that the clean layer does not carry, such as a crossed-out word or a torn page. Mark its place in the text as [line crossed out], so the player goes back to the paper.
- Allow free zoom and rotation on the original, and adjustable font size on the layer.

### 3. Dead vs alive
- **Dead:** a low-resolution image of paper with Arabic text running in the wrong direction, its letters disconnected, and no zoom. The player closes it and opens the game's wiki.
- **Alive:** a stained prescription. The clean layer says: "One pill before bed. [number crossed out] Two pills." The player returns to the paper, turns it under the light, and sees that the crossing-out is in a different ink from the doctor's.

### 4. In real games
- *SOMA*: Adrian Chmielarz admires the game, then writes on [The Astronauts](https://www.theastronauts.com/2015/09/soma-and-the-lost-layer-of-narrative-design/) that it is annoying to have no zoom button in a game where you find pictures, handwritten notes, and screens, analyze them, and sometimes use them.
- *Alan Wake* series: Sam Lake mentions in [GamesBeat](https://gamesbeat.com/why-it-took-remedy-13-years-to-create-the-creepy-detective-tale-of-alan-wake-2-sam-lake-interview/) that the first game left the player pages about detective Alex Casey, and that they brought in James McCaffrey to read them aloud. A spoken reading is a third layer, and it helps anyone who struggles with text.
- A warning from Steam reviews: [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) recommends that the main plot be understandable without collectibles.

### 5. In production
The paper is a `TextureRect`, or a model in a `SubViewport` if it rotates. The layer is a `RichTextLabel` inside a `ScrollContainer`. Set `text_direction` to RTL explicitly for Arabic documents, and do not rely on automatic detection when the text starts with a number or an English word. Keep the text in one translation file, with nothing burned into the image except the signature. In 3D, add one side light on the paper so the folds show.

### 6. Limits
Past four documents in a room, all this beauty becomes library work. The treatment is also wasted when nothing about the paper's form matters: an ordinary letter with no fold or crossing-out needs only the text layer.

### 7. Taste test
> **Ask:** Is there at least one piece of information you learn from looking at the paper that the clean text does not say?
>
> **Reject if:** a document required for progress cannot be read in full within two clicks, or Arabic text shows disconnected letters or reversed direction.

## 19. Design menus for shaking hands

**Use when:** players die inside a menu, or you are about to bind the healing and weapon buttons.

### 1. Human core
Try putting a key in a lock while someone runs up behind you. Fingers thicken, vision narrows, and you forget which pocket. Horror players reach your menu in that state. If they die because the monster was faster, they respect the game. If they die because the cursor jumped back to the first slot, they write a negative review.

### 2. In practice
- Healing, weapon, and flashlight: two presses at most from play to action.
- Always open the menu on the last item used, in the same position. No automatic sorting that moves items behind the player's back.
- A selection frame of `#F2C14E`, 3 pixels thick, on `#17181A` gives 10.6:1. Enlarge the item by 5% as well, so the selection reads without color vision.
- Use a different sound for each action: a short dry tick for moving, a lower note for confirm, a double sound for refusal. Within an hour the player learns to heal without looking.
- Buffer an early press for 150 milliseconds instead of ignoring it.

### 3. Dead vs alive
- **Dead:** a radial menu with eight similar segments, a submenu inside it, and "Are you sure you want to use the bandage?" with the monster two meters away.
- **Alive:** one button plus up wraps the bandage. The action takes 1.8 seconds and cannot be rushed. The player decided in an instant and now watches their own hands work, helpless.

### 4. In real games
- From Steam reviews: [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) puts controls and unfair stealth, together with unclear objectives, in a category for great ideas with broken systems, and cites a complaint about the controls in *Observation*.
- *Crow Country*: Adam Vian believes, in [Patch](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country), that slow tank movement and a fixed camera add tension. That friction sits in the character's body, unlike a menu that resists. The team also added an exploration mode without attacks for people who like the world and do not want combat, as noted in [Source Gaming](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/).

### 5. In production
Set the navigation path by hand with `focus_neighbor_top` and its siblings, and do not let Godot guess the nearest item in irregular grids. Save the last item and call `grab_focus()` on it when the menu opens. Make every action in the `InputMap` rebindable. Then run a panic test: put a player in front of a monster and measure on the recording the time from deciding to heal to the start of the action. Aim first for 1.2 seconds by the third time.

### 6. Limits
Instant healing with no animation removes the price and turns this into an action game. Put the cost in the world, such as the time and sound of wrapping, and keep the menu fast. Pausing time when the menu opens is a full design decision. If you choose it, do not compensate with harder navigation. If you do not, offer it as an option for anyone who needs longer to move or read.

### 7. Taste test
> **Ask:** Play back five deaths from testing. Can each be traced to a decision or a threat, with none caused by a wrong press in a menu?
>
> **Reject if:** even one death comes from a cursor that returned to the start, or a confirmation message appeared during a chase.

## 20. Build the evidence board inside one mind

**Use when:** you are building an evidence board or thinking room in place of a quest log.

### 1. Human core
A detective stands before a wall of photos, takes one down, puts it beside another, and steps back. The whole moment is in that step. A quest log lists what to do. The wall shows how this one person thinks, where they get stuck, and what they avoid looking at. If the room is inside the hero's head, somebody still had to hang the photo that the player did not.

### 2. In practice
- Reach it with one button from anywhere in under half a second, and leave with the same button. Nobody visits a beautiful room that takes three seconds to load.
- Keep 7–9 active items per case at most. Finished ones move to a side shelf at a smaller size.
- Every correct placement changes something: a line from the hero, a door that opens, a new arrangement of evidence. A wrong one returns the photo with a comment that helps, such as "No. He didn't know her back then."
- Change the room with its owner's state every chapter: a darker window, an extra chair. One change at a time.
- Leave one question without evidence until the chapter ends. The empty slot stays in the player's head while they explore.

### 3. Dead vs alive
- **Dead:** a stock cork board with red string for decoration. You press "Connect," and the game arranges the evidence by itself and names the killer.
- **Alive:** the player puts the father's photo under "Who was in the house?" The heroine's hand refuses it, and she says, "Not now." An hour later the photo is there on its own, held by two pins.

### 4. In real games
- *Alan Wake 2*, Saga's side: Sam Lake explains in [GamesBeat](https://gamesbeat.com/why-it-took-remedy-13-years-to-create-the-creepy-detective-tale-of-alan-wake-2-sam-lake-interview/) that detective work became play: you find evidence, place it on the board, build character profiles, and open what comes next. [PCWorld](https://www.pcworld.com/article/2131457/alan-wake-2-review-horror-psychological-thriller-as-an-art-house-masterpiece.html) points out that this wooden wall exists only in her head.
- *Alan Wake 2*, Alan's side: in the same interview, Alan picks an idea for a previously opened scene on the board, and reality changes around him. The first board interprets the world and the second writes it.

### 5. In production
For a small team, one 2D room drawn once is enough. Evidence items are `Control` nodes using `_get_drag_data()`, `_can_drop_data()`, and `_drop_data()`, and strings are `Line2D` between two points. Add a complete alternative without dragging (pick the evidence, then the slot), because dragging with a controller is tiring. Keep cases in data files that hold the evidence, the question, and the reply to a mistake, so your writer can write comments without opening the editor.

### 6. Limits
If the game blocks progress until the player pins something they have known for half an hour, the room is a rubber stamp. Let the story advance with an incomplete board, and fill in the obvious automatically. The room also loses its standing as a refuge if the player is attacked there early, so hold that blow until after the game's midpoint.

### 7. Taste test
> **Ask:** If you gave the same board to another character in your game, would its arrangement and comments differ?
>
> **Reject if:** the room could be replaced by a text list without losing any information about its owner.

## 21. Keep a readable edge in every dark shot

**Use when:** players complain that the game is too dark, or you are about to hand over any low-light scene.

### 1. Human core
Faced with a black screen, the player raises the brightness in the settings, and from then on sees a different game from the one you made. Total black shows nothing to suspect. Fear sits one step above it: the shoulder of a chair, the edge of a half-open door, and between them a mass that does not match the room's furniture.

### 2. In practice
- Divide a dark scene into four brightness levels on the 0–255 scale. Start with floor 8–12, dark shapes 18–35, readable area 80–130, and highlights at 200 and above.
- Leave no more than 35% of the frame at the floor. The rest must carry an edge or a shape.
- Give every door the player uses at least one visible edge, separated from the wall by 10 brightness steps or more.
- Add a thin rim light to the edges of important objects instead of raising the general lighting.
- Show a calibration screen at first launch with two symbols: one barely visible at value 20, and one that must vanish at 6.

### 3. Dead vs alive
- **Dead:** a basement with zero ambient light. The flashlight circle is a burnt-out white disk, and outside it is flat `#000000`. The player bumps into walls and thinks the door is a bug.
- **Alive:** the same basement, with a high vent letting in weak blue. The shelves' edges show, and what is on them does not. One shelf's edge is shorter than the others, as if something were standing in front of it.

### 4. In real games
- *Alan Wake 2*: [Designooor's analysis](https://designooor.com/alan-wake-2/) praises its confidence in holding the black level in place while the image breathes. Its blacks keep their shape, and the viewer follows without being coddled. It adds that the industry spent years confusing the absence of light with the presence of mood.
- Michael Tran says on [80.lv](https://80.lv/articles/light-shadows-in-environments) that the first light bake of an abandoned corridor came out too dark. The fix was weak fill lights, raised gradually after each bake.
- A counterexample: [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) reports a final chase in *Scratch Creek* in the dark, with invisible walls and one correct path, where one player was stuck for about forty minutes.

### 5. In production
Set `ambient_light_source` to a fixed color and `ambient_light_energy` to a small value, starting at 0.05, then build on top. Check with numbers: capture the screen with `get_viewport().get_texture().get_image()`, convert it with `convert(Image.FORMAT_L8)`, and compute the share of pixels below 12. Above 35%, stop the handover. In Blender, use the False Color view in color management to see the whole exposure spread at once.

### 6. Limits
Overdone, this turns night into a fully lit blue stage, a common overreaction to complaints about darkness. If the player can cross the room without the flashlight, the flashlight has lost its job. Test on a cheap LCD and on OLED, because value 10 is gray on the first and full black on the second.

### 7. Taste test
> **Ask:** From a shot with the flashlight off, could you draw the room's outline and the exit with a pen on paper?
>
> **Reject if:** more than 35% of the pixels are below 12, or a necessary door shows no edge.

## 22. Size the building for someone else

**Use when:** you are setting furniture size, ceiling height, and camera height in the gray-box stage.

### 1. Human core
The door handle is above your head. Before any monster or music, your body has understood that this house was not made for you. Scale returns adults to an age when grown-ups decided when the door opened. It works the other way too: a ceiling that makes you stoop says its builder did not expect you to leave.

### 2. In practice
- Choose one multiplier for furniture and stick to it. For a small hero, start at 2.5 times normal size for chairs and tables, and 3 times for doors.
- Vary the rhythm: a very high hall, a long narrow corridor, then a hall again. Constant hugeness becomes normal after ten minutes.
- Place a human reference of known size every two rooms: a cup, a shoe, a light switch. Without it, the player cannot tell that things are big.
- For squeezing: a 1.9-meter ceiling, 0.9 meters of width, and pipes at eye level. Measure with the collision capsule, not by eye.
- Lean long walls 2–4 degrees inward at the top. Players feel it, and most cannot name the cause.

### 3. Dead vs alive
- **Dead:** a huge cathedral with copied columns and a small hero in the middle. Nothing can be grabbed or climbed, so the size is scenery.
- **Alive:** a perfectly ordinary kitchen, except that the table is above your head. You need the salt, so you pull out a drawer to use as a step, and find small fingerprints along its edge, many of them, all old.

### 4. In real games
- *Little Nightmares*: Dave Mervik says in [Game Developer](https://www.gamedeveloper.com/design/crafting-the-bizarre-off-kilter-gameworld-of-i-little-nightmares-i-) that the world has to feel so other that you sense in your bones it was built for someone else and you do not belong. The exaggerated shapes reflect how children see the world, and they grow further in the retelling.
- *Little Nightmares VR*: the Iconik team tested different player heights and object sizes in preproduction, alternated towering spaces with long corridors, and curved some walls slightly to strengthen the crushing feeling, according to [80.lv](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design).
- *Little Nightmares II*: Andreas Johnsson, in [an Unreal Engine interview](https://www.unrealengine.com/developer-interviews/how-little-nightmares-ii-plumbs-the-depths-of-adolescent-angst), links the dollhouse perspective to the idea that you are a child and everything is literally bigger than you.

### 5. In production
Build the level gray first (blockout) and walk through it before making any texture. Change the multiplier in one place: a parent `Node3D` for the room's furniture sets `scale` while you experiment. Then apply the final scale in Blender so collision shapes stay sound. Set `Camera3D.fov` to 60–70 with a low camera near the hero's eye level, because a very wide angle shrinks the room you worked to enlarge.

### 6. Limits
A hall at three times the size takes three times as long to cross, and by the fifth crossing helplessness is boredom. Shorten repeated routes with holes and tunnels. And if a child hops over a giant chair in one move, the size is decor.

### 7. Taste test
> **Ask:** Hide the hero from the shot. Can a new person still tell that this place was built for a body bigger or smaller than their own?
>
> **Reject if:** a huge room has no familiar object to measure against, or two different furniture multipliers share a room.

## 23. Give every light a source and owner

**Use when:** you are placing any new light, or a room looks lit for no reason.

### 1. Human core
A desk lamp burning in an abandoned building means a person, a timer, or a lie. A light without a source means nothing, and players feel it. A single spotlight works as it does in theater. It says whatever happens will happen here, then leaves the chair empty for longer than is comfortable.

### 2. In practice
- Write a three-part card for every light: its source, its owner, how long it has been on. Delete any light without a card, or drop it below 10% of the main source's intensity.
- One main source per room, and one secondary that differs from it in temperature. A third needs permission.
- For a theatrical spot: a cone of 25–35 degrees, a soft edge, and the object in the third farthest from the player, so they have to enter the light.
- For a swinging light: a cycle of 2.5 to 4 seconds with slight decay. Anything faster looks like a toy.
- For fluorescent flicker, dim irregularly between 60% and 100%, and stay under three full blackouts per second.

### 3. Dead vs alive
- **Dead:** ten lights spread evenly over the ceiling with no visible lamps. Every corner is clear, and there is no reason to look anywhere.
- **Alive:** a TV with no signal lights an armchair. The white flickers on the cushion, which has a dent the size of a head. The rest of the room is shapes. The player goes to switch the set off, and will have to stand between the TV and the chair.

### 4. In real games
- *Alan Wake 2*: [Designooor](https://designooor.com/alan-wake-2/) finds a clear rule: every light on screen has a place in the story world, and whatever breaks the rule arrives as a visitor and does not read as a mistake.
- *Little Nightmares VR*: placing lights behind the camera or off frame was a usual trick in the earlier games. In VR the team worked hard to hide sources while keeping the lighting logical, and kept its few live lights for things like matches and eye cones, according to [80.lv](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design).
- *Darkwood* (from play): the hideout's generator and lamps mean every lit patch at night was paid for in fuel by day.

### 5. In production
Make the lamp a single scene that holds the model, the glowing material, the `SpotLight3D`, and the hum player, so no light can be placed without its body and sound. For swinging, move the parent node and let the light follow. A TV or fire pattern is a texture assigned to `light_projector`, which is cheaper than a simulation. For flicker, draw the curve in a `Curve` and read it over time, so the sound designer can edit it to match the bulb's buzz.

### 6. Limits
Sticking literally to the source can leave a character's face black during important dialogue. Allow a weak hidden fill light as long as its direction matches the visible source. And a whole building of flickering bulbs only means a bad electrician.

### 7. Taste test
> **Ask:** Point to the three brightest areas in the shot. Can you see the source, or place it with confidence?
>
> **Reject if:** the level designer cannot say who turned on a lit area, unless that is the supernatural event itself.

## 24. Show the shadow before the body

**Use when:** you are preparing the first appearance of a monster or threatening person, and timing the visible warning.

### 1. Human core
A mother stands in front of the bedside lamp and her shadow covers the ceiling. The child knows who it is and still pulls up the blanket. A monster that enters the frame whole gives the player information. Its shadow gives them three seconds of knowing something is coming, without knowing what it is or whether it has seen them.

### 2. In practice
- Put the light behind the creature and low, 0.3–0.6 meters high, so the shadow swells as it nears the light and shrinks as it nears the wall.
- Give the player 2.5–4 seconds between the shadow's first appearance and the body's entrance, and a passage or hiding place within half that time.
- Make the shadow readable by one mark: a longer arm, a tilted head, a dragged tool. Three marks amount to none.
- Of every five shadows, make two innocent (a coat on a hanger, a fan), so the player doubts their guess.
- Turn off shadow casting on small objects in that room to keep the wall clean.

### 3. Dead vs alive
- **Dead:** a monster's shadow painted on the wall, ignoring the light, and then the monster jumps out screaming from the opposite side.
- **Alive:** a parked car's headlights shine through the open door and throw a woman's shadow on the wall, slowly combing her hair. You turn to the door, and nobody is there. When you turn back, the shadow has stopped combing and is facing you.

### 4. In real games
- *Alan Wake 2*: the editor at [GamesBeat](https://gamesbeat.com/why-it-took-remedy-13-years-to-create-the-creepy-detective-tale-of-alan-wake-2-sam-lake-interview/) noticed that some shadows in the dark New York attack you and some do not, and began to distrust every shadow. The ratio of innocent to deadly is the design work.
- *Amnesia: The Bunker*: the flickering light around the monster does two jobs, Olsson explains in [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/). It warns of the approach while the generator is running, and it hides the monster so the player never gets a clear view.
- *Little Nightmares*: one of its strongest moments is a pair of arms reaching into a gap between walls in search of Six, and not seeing their owner makes it more frightening, according to [Game Developer](https://www.gamedeveloper.com/design/crafting-the-bizarre-off-kilter-gameworld-of-i-little-nightmares-i-).

### 5. In production
To separate shadow from body, set `cast_shadow` (in `GeometryInstance3D`) to Shadows Only on a copy of the model. Move it along a `PathFollow3D` between a `SpotLight3D` with `shadow_enabled` and the wall, and raise the shadow atlas resolution if edges look jagged. In 2D, `PointLight2D` with `LightOccluder2D` gives a long shadow cheaply. Make each shadow a separate scene with a name and duration, so they are easy to count.

### 6. Limits
A shadow that always precedes the monster becomes a comfortable alarm bell. Break it once with a shadow and no monster, then once with a monster and no shadow, and repeat neither. Fix the player's entry angle first, or the shadow falls on a wall nobody saw.

### 7. Taste test
> **Ask:** In the test recording, did the player change speed or direction, or switch off the flashlight, before the body entered the frame?
>
> **Reject if:** the shadow's direction does not match the visible light source, or the warning is shorter than the time needed to reach the nearest hiding place.

## 25. Stop the room at one exact minute

**Use when:** you are furnishing a suddenly abandoned room that should tell its story without a note.

### 1. Human core
A cup of tea, half full, with a thin film on top. The chair is pushed back at the angle of someone who got up fast. The scene hurts because that person meant to come back. A corpse says somebody died. Homework stopped at question four says somebody was going to finish it after dinner.

### 2. In practice
- Write a time and a cause for the room before placing anything: "7:20 p.m., a knock at the door." Everything must agree with that minute.
- Use three layers of objects: daily habit (5–8 things), interruption (two or three things moved in a hurry), and one absence (the place of something taken).
- Do not write a note that explains the scene. If the room needs one, the objects have failed.
- Put the strongest detail where the player is forced to stand: beside the key, or behind the door they close.
- Let one object contradict the clock, such as a candle still burning. That is the new problem they carry into the next room.

### 3. Dead vs alive
- **Dead:** a children's room with a headless doll, a rocking chair moving by itself, and "HELP ME" in blood on the wall. Every object is scary, and none belongs to a particular child.
- **Alive:** two identical beds. The first is made, with folded pajamas on it. The second has no sheet, and under its foot is a school bag packed for tomorrow. Inside the door are two columns of pencil height marks, one ending a year before the other.

### 4. In real games
- *SOMA*: in [the pillars article](https://frictionalgames.com/2013-12-the-five-foundational-design-pillars-of-soma/), Thomas Grip describes how one level began with scratches on the walls, until the team realized the character had a whiteboard marker and changed the drawings. Grip adds that an audio log's placement alone should tell you something of the story.
- *Little Nightmares*: the team wanted you to feel you could reach into the rooms and touch things, and perhaps wonder whether you should, an idea that grew out of a dollhouse tech demo, according to [Game Developer](https://www.gamedeveloper.com/design/crafting-the-bizarre-off-kilter-gameworld-of-i-little-nightmares-i-). From play: heaps of shoes deep in the ship show how many have passed through.

### 5. In production
Make a sheet for each room: the time, who was here, what they were doing, what they took. See whether a colleague can rewrite it from the screenshot alone. In Blender, prepare everyday objects in two versions, used and abandoned: a clean cup and one with a lip mark. In the editor, group the interruption objects under a node named `interruption` and hide it to see the room before the event. If both rooms look alike, those objects are weak.

### 6. Limits
The eye goes numb after five tragic rooms in a row. Put ordinary rooms with no story between them, so the player stops to look again. When a room deals with suicide or harm, show the absence and its effect on those left behind. Never show the means or arrange it as decor.

### 7. Taste test
> **Ask:** Can a player say what the person would have done a minute later if nothing had interrupted them?
>
> **Reject if:** understanding the room requires written text, or two objects belong to contradictory times by accident.

## 26. Teach a space, then break one rule

**Use when:** you are designing a corridor or building whose length or layout changes between two visits.

### 1. Human core
You count your steps down the hallway at home, half asleep, and reach the door after nine. Tonight it took fourteen. There is no monster and no sound, and you still will not sleep. Our bodies learn a place's lengths without consulting us, and impossible architecture works by striking that quiet memory. Open distortion, such as staircases hanging in the sky, dazzles players and reassures them that this is a dream.

### 2. In practice
- Teach the measurement first. Have the player cross the space at its correct length at least three times, then change it.
- Start with one deviation, at 1.4–1.6 of the original length. Below 1.2 it goes unnoticed, and above double it becomes a spectacle.
- Keep everything except the broken rule completely ordinary: same paint, same bulb, same footstep sound.
- Move the player from one version to the other while their back is to the change, or behind a closing door.
- The hero must not comment before the player does. Leave at least 10 seconds, then one small line such as "It was shorter."

### 3. Dead vs alive
- **Dead:** endless yellow corridors copied from the internet, repeating for twenty minutes with no difference between them. The strangeness was used up before the player arrived.
- **Alive:** an apartment with three windows on the street. From outside, the player counted four. On the fourth visit the hallway closet is slightly deeper, with a curtain at the back and daylight behind it.

### 4. In real games
- *Signalis* and *Silent Hill 2*: [Hannan's article](https://medium.com/hannans-game-corner/signalis-a-love-letter-to-silent-hill-2-77bcccc7eb3a) describes the heroine jumping into hole after hole, like James Sunderland, and sees Silent Hill as closer to a closed box than a physical place, taking a shape that belongs to whoever opens it.
- *SOMA*: Thomas Grip tells [Game Developer](https://www.gamedeveloper.com/design/the-tricky-design-problem-of-i-soma-i-s-memorable-monsters) about a level inspired by a game that is nothing but walking down stairs, where anticipation kept building because nothing happened. In testing, players split almost evenly: the best part of the game, or the most hated.
- *P.T.*: [the Wayline blog](https://www.wayline.io/blog/silence-is-scary-sound-design-horror-games) singles out its endlessly looping corridor, broken by moments of complete silence.

### 5. In production
You do not need complex portals. Build two identical copies of the corridor and put an `Area3D` where the player can see neither end. Then move their position by the same offset, preserving speed and camera direction. Use a `VisibleOnScreenNotifier3D` to confirm that changing objects are out of frame before you swap them. Match the baked lighting between copies, because a small color difference exposes the move faster than a difference in geometry.

### 6. Limits
If the player has a navigation task, such as returning a key to a distant room, a place that changes becomes a punishment. Keep the impossible in sections that do not require remembering the route. An empty section is a real risk, as the *SOMA* test shows, so make your first version shorter than three minutes and measure.

### 7. Taste test
> **Ask:** Did the tester turn back at least once to check the place, without being told to?
>
> **Reject if:** the designer cannot write the broken rule in one sentence, or two rules break together in the same room.

## 27. Take sounds away before the important moment

**Use when:** you are distributing music across the map, or a sound comes before every danger.

### 1. Human core
The kitchen fridge stops, and you realize it had been running. Silence in a horror game does the same: it reveals that something was keeping you from hearing the house. Constant threatening music is a blanket. After fifteen minutes nobody hears it, and when it rises it tells players when to be afraid. Take it away and they start listening to themselves: a footstep, the cloth of a jacket, then a third sound that is not theirs.

### 2. In practice
- Designed silence carries a very faint room tone, around −50 dBFS. Digital zero sounds like broken headphones.
- Start with music in no more than 20–25% of exploration time, always with a reason to enter and to leave.
- Before the important moment, remove the place's layers one at a time over 6–10 seconds: wind, then pipes, then the bulb's buzz. Leave 3–5 seconds with nothing but the player.
- Let half of these withdrawals end in nothing. If every silence leads to a scare, you have made new warning music.
- Keep sudden peaks no more than about 10–12 dB above the usual play level.

### 3. Dead vs alive
- **Dead:** a two-minute "Dark Ambient" track that loops from the title screen to the end, plus drums that rise whenever an enemy comes within ten meters.
- **Alive:** a laundry room with three washers running. The first finishes its cycle, then the second. When the third stops, the player hears the tap dripping, and hears that someone in the next room was also waiting for it to stop.

### 4. In real games
- *Amnesia: The Dark Descent*: [the Wayline blog](https://www.wayline.io/blog/silence-is-scary-sound-design-horror-games) presents it as an example of sparse music and sounds from inside the world (creaking doors, dripping, rats) with measured silence. The same article warns about the other extreme: a completely silent environment feels sterile and may lower tension.
- From Steam complaints: [Steam Page Analyzer](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) lists painfully loud sound as a complaint in its own right in one game, and advises comparing scare peaks with the normal play level on headphones.
- *Darkwood* (from play): siege nights leave you with creaking wood and footsteps, so you turn the character's head toward every crack.

### 5. In production
Split the Godot buses into `Music`, `RoomTone`, `Ambience`, `Player`, and `Threat`. Write a `drop_to_silence(seconds)` function that lowers `Ambience` gradually with `AudioServer.set_bus_volume_db()` inside `tween_method`, and raises `Player` by 2–3 dB at the same time. Put a peak limiter on the master bus. To review the map's sound, record ten minutes of play and open the file as a waveform. If it looks like one rectangle, there is no silence.

### 6. Limits
Silence exposes the quality of your recordings. One repeated footstep sounds like a machine once nothing covers it, so prepare five samples per surface before removing the music. TV speakers in a room full of people lose the room tone, so never hang necessary information on a faint sound alone.

### 7. Taste test
> **Ask:** Does every ten minutes of play contain a stretch of at least 20 seconds without music, where the hero's footsteps are clearly heard?
>
> **Reject if:** one track loops without a break across more than one area, or a sudden sound exceeds the usual level by more than 12 dB.

## 28. Put a real event behind the wall

**Use when:** you are designing sounds behind doors and walls, or a pursuer who is heard before being seen.

### 1. Human core
The neighbors are moving furniture at two in the morning. You can tell it is heavy and that it is being dragged in stages, and you cannot tell why. Within a minute your head has written the worst explanation. A muffled sound through a wall gives direction and weight and withholds the meaning. Any 3D model you build for that thing will be smaller than what the player imagined.

### 2. In practice
- Treat the wall as a filter: 8–14 dB quieter, with frequencies above 700–1200 Hz cut. When the door opens, the full spectrum returns within 0.2 seconds.
- Write the sound a three-stage story the player can follow: something is dragged, it stops, then it is heard closer. Without stages it becomes decor.
- Give every off-screen sound a real place on the map. A player who goes there should find a trace: a line on the floor, an overturned chair.
- Space sounds irregularly, 25 to 90 seconds apart, and never play the same sample twice in a row.
- Caption nonverbal sounds with a direction: [heavy dragging, above you].

### 3. Dead vs alive
- **Dead:** a stock stereo file of whispers and distant screams that plays in every room. It comes from both sides at once, so no side is worth fearing.
- **Alive:** at a locked door, the player hears a muffled voice counting: "Seven... eight..." They search for the key for ten minutes. When they return, the count has reached four hundred and twelve. They turn the key, and it goes quiet.

### 4. In real games
- *SOMA*: Thomas Grip says in [Game Developer](https://www.gamedeveloper.com/design/the-tricky-design-problem-of-i-soma-i-s-memorable-monsters) that the team relied heavily on getting play out of nothing: you hear the noise and stand in a room wondering where the monster might come from. Grip admits that some longtime players got bored of it.
- *Alien: Isolation*: in [Wayline's reading](https://www.wayline.io/blog/silence-is-scary-sound-design-horror-games), the skill lies in the ambiguity between a bursting pipe and the creature coming closer.
- *Little Nightmares VR*: the team developed nonlinear sound propagation that lets certain sounds through vents and small gaps, according to [80.lv](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design).

### 5. In production
Start with an `AudioStreamPlayer3D` and set `unit_size` and `max_distance` for each sound by its weight. For muffling, cast a ray between listener and source five times a second. If it hits a wall, switch the `bus` property to a bus named `Occluded` with an `AudioEffectLowPassFilter`, and lower `volume_db` with a short `Tween`. Get variation from `AudioStreamRandomizer`. For room echo, use an `Area3D` with its reverb bus enabled. Test with eyes closed: can a colleague point to where the sound is?

### 6. Limits
Mystery and bad information are close neighbors. [The same analysis of Steam reviews](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) reports a complaint that sound in *Remothered* does not tell you whether the pursuer is beside you or upstairs. When a threat is active and can kill, its direction must be honest. Keep ambiguity for the kind of sound, and for times without real danger.

### 7. Taste test
> **Ask:** Can the tester describe what is behind the door in one sentence, and point to it, before seeing it?
>
> **Reject if:** a threatening sound has no position on the map, or players misjudge which floor an actual pursuer is on.

## 29. Build dread from bass players can hear

**Use when:** you are making a bass hum or a dissonant layer, or about to trust a "fear frequency" file.

### 1. Human core
Horror articles repeat the idea that a wave below 20 Hz plants fear directly in the body. The evidence conflicts, listener expectation may explain part of the effect, and most players' headphones do not reproduce those frequencies. What works is simpler: a barely audible bass like a distant truck, and two close notes that never resolve.

### 2. In practice
- Put the weight between 40 and 90 Hz. Start with 55 Hz against 57 Hz, which beats twice a second like a ripple.
- Add the layer's harmonics (110, 165, 220 Hz and up) with light saturation, 8–12 dB lower. Small speakers cannot play 55, but the ear tends to infer the fundamental from its harmonics.
- For dissonance, play an adjacent semitone: 110 Hz with 116.5. Repeat it two octaves higher (440 with 466) at a lower level so the roughness reaches a phone speaker.
- Bring the layer in over 20–40 seconds, then stop it suddenly. The cut is what gets heard.
- Remove everything below 25–30 Hz with a high-pass filter. It eats headroom and reaches nobody.

### 3. Dead vs alive
- **Dead:** a file named "Infrasound 18Hz Fear Frequency" running for the whole game. Laptop speakers play silence, and a subwoofer rattles the neighbors' windows.
- **Alive:** an archive room hums as if the building's air conditioning were ill. When the player pulls one particular file, one of the tones slides up about a quarter tone. They put the file back, not knowing what changed, and leave faster than they came in.

### 4. In real games
- *Amnesia: The Bunker*: Fredrik Olsson reveals in [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/) that a Shepard tone, an auditory illusion that seems to descend without end, runs in the background with the generator. Barely audible unless you know about it, it suggests the fuel is running out, and it vanishes when the generator dies.
- Horror trailer design: Alessandro Romeo describes in [A Sound Effect](https://www.asoundeffect.com/horror-sound-design-techniques/) combining two adjacent semitones such as C and C# for beating and instability, and recommends layers an octave or two apart for weight. The article does not discuss infrasound: a professional gets the effect with audible tools.

### 5. In production
Generate the tones in any free audio program and export 30–60 second loops with a clean loop point. Play the two tones from separate players on a `Dread` bus, and move one player's `pitch_scale` between 1.0 and 1.03 with the event. Add an `AudioEffectHighPassFilter` with `cutoff_hz` at 30, then an `AudioEffectSpectrumAnalyzer` during development to confirm the energy is where you think it is. Do the final check on headphones, a TV, and a phone.

### 6. Limits
Continuous bass tires some players and makes them turn everything down, so cap it at three unbroken minutes and give it its own volume slider. It also swallows dialogue, especially deep male voices, so duck it 4–6 dB under speech. Never claim on your store page that the game's frequencies affect the brain.

### 7. Taste test
> **Ask:** Play the clip on a phone speaker, then stop the layer suddenly. Does the listener notice that something is gone?
>
> **Reject if:** nothing audible remains of the layer on a small speaker, or you promise in writing a physical effect you have no evidence for.

## 30. Hold every asset to one detail charter

**Use when:** you are buying a ready-made asset or mixing art sources in one scene.

### 1. Human core
One beautiful chair ruins the room. It was on sale in an asset store, its scratches are 4K photographs, and the furniture around it has three hundred polygons. The player's eye goes to it on every entrance. On learning it is only a chair, they notice that everything else is made up. A nightmare stays believable while it has one law of detail, however poor.

### 2. In practice
- Write a charter of five values before the first model: texture density (for example 64 pixels per meter), polygon cap for a small prop (300), animation frames per second (12), character texture size (128×128), and shading type.
- Work on one reference object until it is good enough, then accept nothing below or above it.
- Run every purchased asset through one fixed treatment: fewer polygons, a texture from your palette, unified shading. Whatever fails it stays out.
- Allow one exception with higher detail, for a reason in the story. That is where you spend the shock.
- Apply the charter to interface, effects, and sound. Smooth modern smoke over a polygonal world breaks it like the chair.

### 3. Dead vs alive
- **Dead:** a PS1-style street with a realistic car showing live reflections, a character with generated hair, and three different fonts. It looks as if four projects met by accident.
- **Alive:** everything is rough and square for two hours, even the faces in the family pictures. Then the player opens a drawer on a real photograph of a woman who looks like nobody in the game.

### 4. In real games
- *FAITH: The Unholy Trinity*: Airdorf admits in [Game Developer](https://www.gamedeveloper.com/design/faith-the-unholy-trinity) that resisting overproduction took surprising effort, and that monsters were often redrawn to be less detailed and more mysterious. The rotoscoped scenes are a calculated exception, something that should not be possible.
- *Crow Country*: Adam Vian drew on the blocky characters of *Final Fantasy VII* over more detailed backgrounds, and on interiors floating in a black void, according to [Patch](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country). The gap between the two levels stays constant, so it became a law.
- Michael Tran took the first floor texture that was good enough as the minimum standard for the others, and used trim textures to help unify density and quality, according to [80.lv](https://80.lv/articles/light-shadows-in-environments).

### 5. In production
Keep the charter in a file inside the project, and write a Blender script that prints each model's polygon count, texture density, and anything over the limit. In the engine, use the same `texture_filter` in all materials, and derive them from one parent material. Before each merge, open a scene called "The Shelf" with every asset lined up under the same light. The stranger shows in two seconds.

### 6. Limits
The charter does not cover reading. Subtitles, documents, and control icons stay sharp at full resolution even in a pixel world. Restraint can also become an excuse. A room left empty because time ran out fools nobody. Deliberate poverty needs more careful composition and lighting than richness.

### 7. Taste test
> **Ask:** Line up twenty random assets in one picture. Can a colleague pick out a piece bought or made by another hand?
>
> **Reject if:** an asset breaks two or more charter values and has no written reason in the story.
