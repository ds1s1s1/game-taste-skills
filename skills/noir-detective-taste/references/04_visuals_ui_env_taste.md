# Noir detective: color, UI, and environments

30 entries. Read the index, then only the entries you need. Entries 1 to 10 cover color, 11 to 20 UI, 21 to 30 environments and light.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Reserve saturated color for the clue](#01-reserve-saturated-color-for-the-clue) | You are setting the palette of a crime scene or investigation shot and the player's eye keeps wandering. |
| 02 | [Build noir from decayed color instead of grayscale](#02-build-noir-from-decayed-color-instead-of-grayscale) | You are choosing the overall color identity of a noir game and a gray filter looks like the easy answer. |
| 03 | [Design for one-bit from the first day](#03-design-for-one-bit-from-the-first-day) | You are adopting a restricted color style (1-bit or old phosphor) to help the player concentrate. |
| 04 | [Check the value hierarchy in grayscale](#04-check-the-value-hierarchy-in-grayscale) | You are about to approve a shot or an investigation room and want proof that light and shadow lead somewhere. |
| 05 | [Light interactive spots warm against a cold city](#05-light-interactive-spots-warm-against-a-cold-city) | You are placing interaction points, lamps and files in night streets and corridors. |
| 06 | [Let interior palettes reveal who lives there](#06-let-interior-palettes-reveal-who-lives-there) | You are building many or procedural interiors (apartments, offices, bars) that must be told apart on entry. |
| 07 | [Use faded olive and brown for bureaucracy](#07-use-faded-olive-and-brown-for-bureaucracy) | You are designing a desk game about a totalitarian or suffocating administration. |
| 08 | [Save stamp red and green for verdicts](#08-save-stamp-red-and-green-for-verdicts) | You are designing the moment a decision, stamp or conviction lands on a document. |
| 09 | [Separate depth planes with fog and value](#09-separate-depth-planes-with-fog-and-value) | Characters and clues overlap with background architecture in a 2D or 3D scene. |
| 10 | [Color word chips by category](#10-color-word-chips-by-category) | You are building a word bank, a deduction sentence builder or evidence chips. |
| 11 | [Make the desk the whole interface](#11-make-the-desk-the-whole-interface) | You are designing the main play screen as a physical table with no floating HUD. |
| 12 | [Give each class of speaker its typeface](#12-give-each-class-of-speaker-its-typeface) | There is no voice acting, or you want documents and characters to have a tone the player can read. |
| 13 | [Lock the desk into fixed zones](#13-lock-the-desk-into-fixed-zones) | You are laying out a document-checking or interrogation screen played under time pressure. |
| 14 | [Let the notebook record facts, never conclusions](#14-let-the-notebook-record-facts-never-conclusions) | You are designing a detective's notebook or reference ledger and do not want it to solve the case. |
| 15 | [Unblur suspects as evidence comes in](#15-unblur-suspects-as-evidence-comes-in) | You are showing a long suspect list or dense family tree and want to avoid flooding the player. |
| 16 | [Let the player pin and string the board](#16-let-the-player-pin-and-string-the-board) | You are designing an open or nonlinear investigation that needs a physical mind map. |
| 17 | [Keep the open question on screen](#17-keep-the-open-question-on-screen) | You want a player returning after a break to know at once what has to be proven. |
| 18 | [Draw forgeries the naked eye can catch](#18-draw-forgeries-the-naked-eye-can-catch) | You are designing passports, documents and forgeries that are the puzzle itself. |
| 19 | [Fake the old computer, keep modern speed](#19-fake-the-old-computer-keep-modern-speed) | You are building a computer archive game, an old police database or a 1990s browser. |
| 20 | [Mirror the whole case interface for Arabic](#20-mirror-the-whole-case-interface-for-arabic) | You are localizing or designing investigation screens, evidence boards or timelines in Arabic. |
| 21 | [Keep solid areas over faces and clues](#21-keep-solid-areas-over-faces-and-clues) | You are laying post-processing, dithering or film grain over an investigation scene. |
| 22 | [Test every scene for two seconds, full screen](#22-test-every-scene-for-two-seconds-full-screen) | You are doing the final review of a crime scene or evidence board before shipping. |
| 23 | [Pick one specific prop to tell the story](#23-pick-one-specific-prop-to-tell-the-story) | You are furnishing a victim's room or suspect's office and reaching for the asset pack. |
| 24 | [Cluster props into a readable chain of events](#24-cluster-props-into-a-readable-chain-of-events) | You are arranging traces of violence, escape or betrayal in a silent crime scene. |
| 25 | [Give every night scene one bright pool](#25-give-every-night-scene-one-bright-pool) | You are lighting noir alleys and offices at night and the screen keeps going flat black. |
| 26 | [Delete every light that has no job](#26-delete-every-light-that-has-no-job) | You are cleaning up a 3D or 2D scene overloaded with cosmetic lights. |
| 27 | [Ground everything with contact shadows](#27-ground-everything-with-contact-shadows) | Characters or clues seem to float above tables and floors. |
| 28 | [Break a repeating pattern at the crime](#28-break-a-repeating-pattern-at-the-crime) | You are composing a crowded crime scene and the odd clue has to stand out at once. |
| 29 | [Light the city ordinary, then slightly wrong](#29-light-the-city-ordinary-then-slightly-wrong) | You are making contemporary psychological noir that mixes suffocating daily life with hidden unease. |
| 30 | [Show passing years in the architecture](#30-show-passing-years-in-the-architecture) | The player revisits the same place across chapters or years, and a cover-up or erased history has to show. |

## 01. Reserve saturated color for the clue

**Use when:** you are setting the palette of a crime scene or investigation shot and the player's eye keeps wandering.

### 1. Human core
A person looking over a crime scene notices the exception first. When every wall, sign and lamp is saturated there is no exception, so the player combs the screen pixel by pixel. Quiet the room and leave one saturated spot on the wound or the envelope, and the player finds it unaided.

### 2. In practice
- Budget saturation 80 / 15 / 5. Give 80% of the frame to dull neutrals (`Saturation` 5% to 22%), 15% to secondary masses (25% to 40%), and 5% to the focal point (65% to 85%).
- Do not repeat the focal hue in the background. If dried blood or a crimson envelope is the clue, pull red out of the curtains, signs and carpet in that scene.
- Keep the saturated patch small and hard-edged, 3% to 7% of the screen at most. Any larger and it reads as a background color.
- Drop the environment's saturation by another 15% and glance at the shot again. It usually looks more noir.

### 3. Dead vs alive
- **Dead:** a detective's office with pink and cyan neon outside the window, a bright red carpet, saturated blue books and a glowing green lamp. Someone then adds a sparkling ring over the clue because nobody can see it.
- **Alive:** a rainy street in slate gray, dull navy and wet brown. At the edge of the curb hangs a small yellow train ticket, the only warm, saturated thing in the shot. No floating icon.

### 4. In real games
- *Lacuna* keeps its stations and offices in steel blue and soft gray, and holds warm, saturated spots for key news displays and items worth stopping at. [80.lv's article on composing night scenes](https://80.lv/articles/working-on-lighting-and-composition-for-a-night-scene) covers the lighting principles behind this kind of shot. [VaporLens on Lacuna](https://vaporlens.app/app/1364100/lacuna_a_scifi_noir_adventure) records praise for its expressive pixel art.
- *Papers, Please* sits in muddy gray and faded olive, so a red alert, a stamp or a discrepancy mark hits like an alarm. From the first mockups, [Lucas Pope's development log](https://dukope.com/devlogs/papers-please/tig-00/) planned to limit each element or background to about three tones.

### 5. In production
In Godot 4, use a `WorldEnvironment` with `Adjustment -> Saturation` at `0.72` to `0.82` for the background, or run material colors through a restricted palette (`Palette LUT`) in Blender before baking. Exempt interactive clues with a material of slightly higher local saturation: clean `albedo`, no loud `emission`. In 2D, run the whole background layer through one desaturation node and keep clues on a separate layer.

### 6. Limits
If everything is gray and every colored object means "click here," you have rebuilt `Detective Vision` in disguise and killed the search. Always leave 1 or 2 moderately colored props that do nothing, such as a wilted rose or a distant café sign, so the player still has to tell atmosphere from evidence.

### 7. Taste test
> **Ask:** Does the highest saturation in the frame sit on the key clue or intended dramatic point, with no background decoration competing?
>
> **Reject if:** a background sign or dead piece of furniture pulls the eye before the clue in the first second, or the clue needs an interaction sparkle to be seen. Desaturate the background and redistribute.

## 02. Build noir from decayed color instead of grayscale

**Use when:** you are choosing the overall color identity of a noir game and a gray filter looks like the easy answer.

### 1. Human core
Noir color shows a world that has worn out. A black and white filter over an ordinary 3D scene reads as a surface copy of 1940s films. Rust, bruise purple, sick yellow, mold green and wet harbor fog let the player sense the damp and the poverty before reading a line.

### 2. In practice
- Build the palette from 4 decayed families: rust and burnt clay (the worn-out past), bruise purple and cloud gray (exhaustion), pale sulfur or nicotine yellow (bad indoor light), and cold coastal blue (isolation).
- Break pure grays (R=G=B). Mix a cold touch into every shadow (navy or dark moss green) and a dirty warm touch into every lit area (ocher or pale amber), so shadows look painted in oil.
- Add brushed gradients, damp stains and peeling paint to walls, with `Color Variation` of 8% to 15% on large surfaces, to kill the clean plastic look.
- Shift the palette with time and the city's mood, such as a pale snowy morning turning into a rusty evening heavy with rain. The walls then show the days of the case passing.

### 3. Dead vs alive
- **Dead:** a shader with `Desaturate = 100%`, raised `Contrast`, white raindrops and one red lamp in imitation of Sin City, laid over clean store assets with no history.
- **Alive:** the courtyard of a decaying hotel. Hospital-green paint peels off the walls under a gray-violet sky, and the mud puddles hold the sick yellow of an old kitchen window. One look tells you how this district failed.

### 4. In real games
- ZA/UM artist Kaspar Tamsalu tells [MCV/DEVELOP](https://mcvuk.com/business-news/we-knew-immediately-that-we-needed-to-make-a-game-with-a-striking-and-unique-look-to-accompany-the-writing-a-look-that-would-balance-the-mundane-with-the-unfamiliar-and-strange-the-art/) that the *Disco Elysium* team wanted a striking look that balanced the ordinary with the unfamiliar, and drew on fine-art painters. The result is an expressive, decaying oil style that fits the political and psychological wreck of Martinaise.
- *Shadows of Doubt*, with its hard voxels, also avoids black and white. Its gloomy colored palettes, wet and dusty, give each district a lived-in identity. [ColePowered devblog 14](https://colepowered.com/shadows-of-doubt-devblog-14-interior-colours/) documents how interior colors are chosen by the resident's personality.

### 5. In production
Skip `PBR Photorealism`, which eats the budget and still looks lifeless. In Blender, paint `Albedo` with broad brush strokes and give `Roughness` coarse contrast: 0.65 for flaking plaster, 0.15 for puddles and oil. In Godot 4, use `ColorCorrection` with a `GradientTexture1D` or a 3D `LUT` that pushes shadows toward navy-violet and highlights toward tired amber, instead of a raw desaturation filter.

### 6. Limits
If every surface becomes a muddy brown of similar value, you get a `Muddy Palette` where characters merge with walls and the shot goes flat. Always keep some cold, fairly clean areas to breathe (sky, wet asphalt, glass). They give the decayed colors weight and contrast.

### 7. Taste test
> **Ask:** Freeze the shot and hide the main character. Do the colors alone carry gloom and long decay, without a flat black and white filter?
>
> **Reject if:** the shot looks artificially gray from a post-process filter, or is one brown mud where edges get lost. Rebuild the palette from the materials themselves.

## 03. Design for one-bit from the first day

**Use when:** you are adopting a restricted color style (1-bit or old phosphor) to help the player concentrate.

### 1. Human core
In a pure deduction game, rich color and modern light effects invite the player to admire the view when they should be analyzing it. Two values, or the phosphor of an old monitor (IBM green, Zenith amber), put them in the posture of someone studying an archive illustration. What remains is shapes, faces, and who stands next to whom.

### 2. In practice
- Do not add `1-Bit` as a filter in the last week. From day one, build models and lighting to work in pure 8-bit gray, then convert to `1-Bit` with ordered dithering: `8x8 Bayer Matrix` for regular surfaces, `Blue Noise` for organic ones.
- Anchor the dither pattern to camera angles or a surrounding sphere (`Sphere-Mapped Dithering`), so the dots do not boil or swim when the head turns and make the player dizzy.
- Offer 3 to 6 historical color profiles in settings: cream paper Macintosh, green IBM 5151 phosphor, warm Zenith amber, low-contrast gray LCD. Pure white on pure black (`#FFFFFF` on `#000000`) tires many players' eyes after about 20 minutes.
- Draw thin black or white outlines (light `Edge Detection`) only around faces and key objects, to lift them off the dithered surfaces behind.

### 3. Dead vs alive
- **Dead:** an ordinary 3D scene with arbitrary lighting and a `Threshold 0.5` shader on top. Faces dissolve into solid black and the dots crawl like electric ants whenever the mouse moves.
- **Alive:** clean geometry on a ship's deck, with lighting contrast planned in advance and dithering that holds still when you turn. Switch to green phosphor or warm paper and every button, tattoo and weapon still reads.

### 4. In real games
- Lucas Pope built the rendering of *Return of the Obra Dinn* around a `1-Bit` limit inspired by early Macintosh computers. The game offers historical display options (Macintosh, IBM 5151, IBM 8503, Zenith ZVM 1240, LCD). Pope covers the inspiration and the handling of dither flicker on [PlayStation Blog](https://blog.playstation.com/archive/2019/10/17/lucas-pope-on-return-of-the-obra-dinns-art-style), and [Game Developer](https://www.gamedeveloper.com/design/lucas-pope-and-the-rise-of-the-1-bit-dither-punk-aesthetic) discusses the rise of the 1-bit aesthetic.
- [VaporLens' analysis of Obra Dinn reviews](https://vaporlens.app/app/653530/return_of_the_obra_dinn) found that, for all the admiration, some players had eye strain, headaches and trouble telling some faces apart. Treat comfortable two-color palettes as an `Accessibility` requirement.

### 5. In production
In Godot 4, render inside a `SubViewport` at a fixed internal resolution (`640×360` or `960×540`, which both scale to 1080p by a whole number) and scale up with `Nearest`, so dots line up without `Bilinear` blur. Write a `canvas_item` shader that compares baked or live gray lighting to `Bayer8x8`. Pass the two colors as `uniform vec4 dark_col, light_col`, so the settings menu switches phosphor modes instantly without rebuilding a material.

### 6. Limits
If puzzles depend on fine color differences (blood versus wine, matching wires or documents), `1-Bit` destroys them. It causes headaches in fast scenes or action combat, and works best in still or slow ones.

### 7. Taste test
> **Ask:** Can a stranger read facial expressions and small objects in the one-color scene for 30 minutes straight, with no headache and no jittering dots as the camera moves?
>
> **Reject if:** the dither pattern shakes on rotation, or a suspect's face melts into black and white blocks where nose and eyes cannot be told apart. Redo the lighting and anchor the dither.

## 04. Check the value hierarchy in grayscale

**Use when:** you are about to approve a shot or an investigation room and want proof that light and shadow lead somewhere.

### 1. Human core
The eye maps a room by its lightest patch and darkest shadow before it cares about red or blue. If the clue shares the wall's `Value`, the player circles the room until they get bored or start `Pixel Hunting`.

### 2. In practice
- At the end of every lighting pass, convert the full screenshot to grayscale with true `Luminance Desaturation`, not a plain RGB average.
- Check that the highest `Local Value Contrast`, the lightest value (75% to 95%) beside the deepest shadow (5% to 20%), falls on the clue, victim or suspect. An empty chandelier or side window must not hold it.
- Split the scene into 3 value ranges that do not overlap: background in a tight band (15% to 35%), middle layer (35% to 55%), and a focal point that breaks upward (70% to 90%) or downward as a sharp `Silhouette` against light.
- Test twice, once full screen and once at postage-stamp size (`240px` wide). If the target disappears when small, the values are broken however good the colors look.

### 3. Dead vs alive
- **Dead:** a noir office with lovely colors, walls at 65%, desk at 60%, case file at 62%. Remove the color and the room is one gray carpet with a bright, irrelevant exit sign in the corner.
- **Alive:** remove the color and the walls drop to a solid dark gray (20% to 30%). In the desk lamp's bright cone (85%) lies a torn statement with a hard shadowed edge. You look there within half a second.

### 4. In real games
- Noir lighting needs a full range of values even at night. The artist in [80.lv's article on night lighting and composition](https://80.lv/articles/working-on-lighting-and-composition-for-a-night-scene) says the scene needed at least one bright area. A quick grayscale check confirms that the brightest patch leads to the story target, the principle behind the platforms and stations in *Lacuna*.
- In 1-bit, *Return of the Obra Dinn* has nothing but value hierarchy, and anything without clear contrast melts into its background. Pope put legibility first, with drawn outlines and calculated dithering, as he explains on [PlayStation Blog](https://blog.playstation.com/archive/2019/10/17/lucas-pope-on-return-of-the-obra-dinns-art-style).

### 5. In production
In Godot 4, add a `DebugGrayscaleLayer` on a development-only shortcut such as `F9`, with a shader that computes luminance: `dot(col.rgb, vec3(0.2126, 0.7152, 0.0722))`. Make `F9` mandatory before every scene review. In Blender, use `Compositor -> RGB to BW`. Do not start polishing color until the image works completely in black and white.

### 6. Limits
The clue need not be the lightest thing. Sometimes the strongest focus is the darkest mass: a pistol, or a figure in a backlit corridor. The rule is highest local value contrast at the target. Put a white spotlight on every interactive object and the rooms stop being believable.

### 7. Taste test
> **Ask:** With the shot in true grayscale, does a stranger's eye land straight on the clue or intended dramatic point without drifting to the edges of the frame?
>
> **Reject if:** the brightest patches are scattered in unimportant corners, or the clue matches its table in gray (less than 20% luminance difference). Refuse the lighting before any color work.

## 05. Light interactive spots warm against a cold city

**Use when:** you are placing interaction points, lamps and files in night streets and corridors.

### 1. Human core
On a cold, wet night people drift toward warmth: a café behind wet glass, a cigarette ember, a brass desk lamp. Use that pull as silent direction. Keep the streets and dead corridors cold, and let the doors that open, the desks and the people glow warm, so the detective walks there without an arrow.

### 2. In practice
- Set background and non-interactive lighting between 5800K and 8500K (moon blue, foggy gray, cold street blue).
- Set human interaction sources (desk lamps, witnesses' windows, phone booths, live news screens) between 2400K and 3400K (warm amber, tungsten, coppery orange).
- Blend warm into cold softly at the edge of the pool, with warm light reflected on cold wet asphalt, so the warm spots do not look like stickers.
- Grade the warmth: warmest for the main goal, less warm for side paths, fully cold for blank walls and closed areas.

### 3. Dead vs alive
- **Dead:** a noir street under equal orange light from every lamp post and window. The crime scene entrance is lost among twenty identical windows, so the designer floats a white arrow over the door: `[E] Enter`.
- **Alive:** a cold navy alley in thin rain, every window dark or pale blue. At the far end, a line of amber leaks from under the cellar door and lies across a small puddle. The player is already walking.

### 4. In real games
- *Lacuna* builds its sci-fi noir identity on the clash between cold blue skies and towers and the warm glow around interview characters, offices and train stations. [VaporLens on Lacuna](https://vaporlens.app/app/1364100/lacuna_a_scifi_noir_adventure) notes wide praise for its pixel art and how it fits the story.
- *Shadows of Doubt* uses warm amber and wood palettes in apartments and bars, which separates them at once from the dark blue and gray rain outside. In [Devblog 14 on interior colors](https://colepowered.com/shadows-of-doubt-devblog-14-interior-colours/), the developer explains that each apartment's palette is chosen by its resident's personality.

### 5. In production
In Godot 4, set outdoor ambient light (`DirectionalLight3D`, or `CanvasModulate` in 2D) to a cold blue-gray such as `#6C84A8`. Give every real interaction point (desk lamp, phone, open apartment door) a warm light (`#FFB86B`) with short range and clear falloff. In 3D that is an `OmniLight3D` with a raised `omni_attenuation`. In 2D it is a `PointLight2D` whose `texture` is a radial gradient that fades out fast. Kept consistent, this contrast works as `Diegetic Wayfinding` and removes the need for floating quest markers.

### 6. Limits
In a sunny daytime setting or an office under cold fluorescents, do not force orange where it has no source. Invert the scheme with care, such as a warm desert with a sharp cold focus like a computer screen or a deep blue shadow. What matters is `Temperature Contrast`, so do not treat blue and orange as a fixed template.

### 7. Taste test
> **Ask:** In a night street or corridor, can the player pick out the interactive doors, desks and characters from light temperature alone, before getting close enough for the prompt to appear?
>
> **Reject if:** blank walls and interaction points share the same temperature, so the player has to touch every door to find the prompt. Redistribute the lighting.

## 06. Let interior palettes reveal who lives there

**Use when:** you are building many or procedural interiors (apartments, offices, bars) that must be told apart on entry.

### 1. Human core
Opening a suspect's door is the first line of their file. Nobody wants a card that says "wealthy, nervous, tidy." Loud 1970s wallpaper with spotless furniture says money and an outgoing owner. Faded paint with damp stains says poverty and isolation.

### 2. In practice
- Make each interior palette a set of 5 colors: two main colors for walls and floors, two complementary secondary colors for furniture and fabric, and one neutral that ties the room together.
- Choose the palette from 4 variables of the place or resident. `Modernity`: dull old tones, or bold modern colors for people with money. `Cleanness`: a `Dirt Map` from 0% in official offices to 80% in neglected apartments. `Loudness`: outgoing or arrogant versus introverted. `Emotive`: emotional warmth.
- Give each function an instant signature that no other uses. Bathrooms and clinics lean to cold sterile green, bureaucratic offices to gray and rusty beige, bars to burnt wood and dim amber, private apartments to their owner's personality.
- Keep evidence surfaces (papers, fingerprints, keys, notes) in a luminance and contrast range separate from the room palette, so a white sheet never vanishes on a bright white table.

### 3. Dead vs alive
- **Dead:** a procedural city where every apartment, office and restaurant has the same gray-brown walls and randomly colored furniture. Only the nameplate says whether this is a rich killer's home or a guard's office.
- **Alive:** the eighteenth-floor apartment is crimson, modern orange and sharply clean, the home of a confident executive. In the basement, pale green paint is eaten away by mold at the edges. The player sees the class gap, and a motive, before opening a drawer.

### 4. In real games
- For *Shadows of Doubt*, Cole Jefferies built a color map system in `Shader Graph` with 5-color palettes chosen along 4 axes (`Modernity`, `Cleanness`, `Loudness`, `Emotive`), tied to the generated citizen's personality and income. Details are in [Shadows of Doubt Devblog 14: Interior Colours](https://colepowered.com/shadows-of-doubt-devblog-14-interior-colours/).
- This keeps a fully procedural world readable for an investigator. The [GamesIndustry.biz interview on making a true detective game](https://www.gamesindustry.biz/making-a-true-detective-game-in-shadows-of-doubt) says the city itself is generated, so its locations differ every time.

### 5. In production
Do not duplicate hundreds of textures in Blender or Godot. Build one base material with an `RGB Mask`. On walls and floors, red is the first main color, green the second and blue the neutral. On furniture, red and green pick the two secondary colors. Put the `Dirt Mask` in alpha or a separate texture. In Godot 4, make `Resource` files (such as `InteriorPalette.gd`) holding the 5 colors plus class and cleanness values, and swap a room's whole identity through its `ShaderMaterial` with no extra textures.

### 6. Limits
Let the algorithm invent colors (`Random RGB`) and you get an ugly carnival. Generation should only choose among 20 to 30 handmade palettes with controlled values.

### 7. Taste test
> **Ask:** Drop the player into a closed room for three seconds with no text or characters. Can they guess its function, the resident's income and how neglected it is from color and dirt alone?
>
> **Reject if:** three apartments of different social classes look like copies of one gray wall, or loud wallpaper mixes with the papers and evidence on the desk.

## 07. Use faded olive and brown for bureaucracy

**Use when:** you are designing a desk game about a totalitarian or suffocating administration.

### 1. Human core
Totalitarian bureaucracy wears people down with monotony, cheap paper and olive concrete. Give a passport booth nothing pleasant to look at and the player starts to feel like staff. Then one small flower, a child's photo or a line of red ink weighs a great deal.

### 2. In practice
- Keep 85% of the desk and official documents in dead earth colors: olive gray (`#5A5D4E` to `#7B7C6C`), cardboard brown (`#8C7A63` to `#A8977E`), dull cement (`#464844`), and faded army green (`#3E4A3D`).
- Separate countries and agencies with dirty, muted tones from the same family: a pale blue-gray passport, a faded moss permit, a bulletin yellowed like old paper.
- Make the outside background (the queue or corridor) 10% to 15% darker and colder than the desk, so focus stays on the paper in the player's hands.
- Avoid pure black and pure white on documents. Replace white with old newsprint beige (`#D6CBB8` or `#CFC7B5`) and black with faded ink charcoal (`#23211E`), so it looks like cheap ink and a typewriter.

### 3. Dead vs alive
- **Dead:** a document-checking game with bright white windows (`#FFFFFF`), modern blue `Material Design` buttons and soft shadows. It looks like HR software.
- **Alive:** a cramped booth in cement gray and gloomy olive, yellowed papers, faded ink stamps. By day four the player feels like a forgotten clerk at a frozen border crossing.

### 4. In real games
- *Papers, Please* draws on the gloom of the 1980s Eastern Bloc for its brown, olive and concrete gray, with no visual pleasure to soften the daily work. [Page 0 of the Papers, Please log](https://dukope.com/devlogs/papers-please/tig-00/) already set the frame: a dystopian state just out of a war, and elements of no more than about three tones each. [Game Informer's ten-year retrospective](https://www.gameinformer.com/2024/01/02/papers-please-10-years-later) says its visuals and themes are heavily influenced by the last decade of the Cold War.
- *The Case of the Golden Idol* sets official rooms and legal papers beside brutal crimes. For scenes like these, lean toward aged paper and smoky brown, so the dryness of the institution stands against the brutality of the crime.

### 5. In production
At the start of the project, fix a restricted palette (16 to 24 colors in one file) and force it on every UI and paper asset through `Palette Swap` or a central color reference (`Theme` in Godot 4). Lay a fine `Paper Grain` over every document at 6% to 10% opacity in `Multiply`. Check that every font and text color reaches a `WCAG` contrast ratio of at least `4.5:1` on the aged beige, so gloom does not become unreadable.

### 6. Limits
If all documents share one brown, the player will confuse passport, entry permit and work permit when the desk fills up under time pressure. Keep functional differences under a low saturation ceiling (olive green against steel blue against pale ocher), so the hand goes to the right document without searching.

### 7. Taste test
> **Ask:** Do the desk and papers carry institutional monotony and administrative coldness while each document type stays recognizable within half a second?
>
> **Reject if:** pure white or clean modern SaaS gray appears, or stacked documents merge into one brown mud that cannot be sorted by eye. Recolor them.

## 08. Save stamp red and green for verdicts

**Use when:** you are designing the moment a decision, stamp or conviction lands on a document.

### 1. Human core
Bringing a red stamp down on the faded passport of someone who is begging you has a weight that an "OK / Cancel" button cannot give. The color marks a life changed with no undo, so it has to sting.

### 2. In practice
- Reserve ink crimson (`#B82929` to `#C9332B`) and signal green (`#2D7A47` to `#358F52`) for decisive acts: stamp, penalty slip, conviction, approval. Ban both from all other desk decor.
- Make the ink physical. Add slightly broken edges (`Ink Bleed` / `Stamp Grunge`) and slight transparency (`88%` to `94%` in `Multiply`), so the passport's paper and lines show through and the stamp looks printed on the page.
- Pair it with a short, firm motion: the stamp drops in `80–120ms`, the paper recoils `2–3px`, and a brief hold fixes the red or green in memory before the passport can be pulled away.
- Support `Colorblind Safety` by giving each verdict a different shape, such as a tilted rectangle with an `X` or a sharp "DENIED," against an oval or double frame for "APPROVED."

### 3. Dead vs alive
- **Dead:** two flat gray buttons at the bottom of the screen, "Accept" and "Reject." Click one and the paper slides off to the right, unmarked.
- **Alive:** you drag the heavy stamp bar over the yellowed passport, choose red and strike. "DENIED" soaks into the paper in crimson. Then your own hand has to push that marked passport back to the frightened traveler.

### 4. In real games
- In *Papers, Please*, the green and red stamps and the pink/red `Citation` slip that prints right after a mistake are the strongest visual shocks in the game, because the rest of the booth is deliberately denied sharp color. On [devlog page 5](https://dukope.com/devlogs/papers-please/tig-05/), Lucas Pope calls the game broken and no fun without immediate citations. The story of dragging papers around the desk begins on [page 0](https://dukope.com/devlogs/papers-please/tig-00/).
- In *The Case of the Golden Idol*, the frame around a deduction goes from neutral gray to a decisive green only when it matches the truth. On legibility, the [Thinky Games interview about its design](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/) says the second game moved from pixel art to digital painting so details stay readable between close-up and panorama.

### 5. In production
In Godot 4, put the stamp mark inside the paper's own tree, as a child of `DocumentNode` from the moment of printing, and never on a separate UI layer. When the player drags or flips the passport, the ink moves with it at the same small random angle (`±3°`). A `CanvasItemMaterial` with `BLEND_MODE_MUL` is enough to soak the ink into the paper texture.

### 6. Limits
If red and green also appear on side menu buttons, minor alerts and window frames, the stamp becomes one more UI color. Do not shake the whole screen on every routine stamp either. A bureaucratic stamp is dry and controlled.

### 7. Taste test
> **Ask:** Does the verdict stay printed on the document in a high-contrast color that catches the eye at once, with a shape that reads even without color?
>
> **Reject if:** the document vanishes on a button press with no physical ink left behind, or the stamp color gets lost among red and green buttons scattered over the screen.

## 09. Separate depth planes with fog and value

**Use when:** characters and clues overlap with background architecture in a 2D or 3D scene.

### 1. Human core
Dense places (rainy streets, rooms full of books, harbor docks) fail when the layers stick together and a suspect's back melts into the wall. People read distance through `Atmospheric Perspective`: farther things lose contrast, gain haze and drift toward the color of the air.

### 2. In practice
- Split every scene, 2D or 3D, into 3 strict depth layers:
  - `Foreground`: highest contrast, deepest shadows (5% to 15%), hard edges, solid columns or frames that border the shot.
  - `Midground / Playable Plane`: characters and clues live here, with clear, balanced contrast (15% to 85%) and clean, readable detail.
  - `Background`: heavily compressed contrast (shadows lifted to 35% to 45%, highlights lowered to 60% to 65%), a 30% to 60% haze in the color of the sky or rain, and small distracting details removed.
- Check the area directly behind a character's head. The luminance difference between the character and the wall must be larger than any contrast inside the wall.
- Keep high-contrast patterns (black and white brick, checkered tile, dense sharp cables) out of the background behind the interactive layer. Group that detail into soft masses.

### 3. Dead vs alive
- **Dead:** a street where buildings 100 meters away have the same sharp lines, black shadows and brick detail as the sidewalk under the detective. The character disappears with every step.
- **Alive:** the distant city dissolves into a navy blur of rain with little contrast and no loud detail. The character stands in the middle layer with a clean shadow and a clear outline, and every gesture and clue reads at once.

### 4. In real games
- In [Game Developer's piece on refining the readability of Sable](https://www.gamedeveloper.com/marketing/how-shedworks-refined-the-art-of-sable-in-pursuit-of-readability), the *Sable* team explains that they built depth from layers of lighting, distance fog, and outlines that fade as they get farther away. The same applies to *Lacuna* and *Disco Elysium*, where calm distant backgrounds free the characters.
- In *Disco Elysium*, distant waterfronts and ships dissolve into pale, low-contrast coastal fog, while the street and characters keep sharp brush strokes and richer values. In the [MCV/DEVELOP interview](https://mcvuk.com/business-news/we-knew-immediately-that-we-needed-to-make-a-game-with-a-striking-and-unique-look-to-accompany-the-writing-a-look-that-would-balance-the-mundane-with-the-unfamiliar-and-strange-the-art/), a team artist says Aleksander Rostov's bold brush strokes hold the whole style together.

### 5. In production
In Godot 4 3D, enable `Environment -> Fog` (`Depth Fog` starting right behind the playable layer) or `VolumetricFog` with a measured range, so it compresses background contrast without hazing the nearby desk or interview room. In 2D with `Parallax2D`, give each distant layer a `modulate` that moves it step by step toward the fog color, and lower the contrast in that layer's own texture.

### 6. Limits
If the fog enters the playable layer and covers characters and clues in gray, the scene looks `Washed Out` and noir light loses its edge. Keep `0m` to `12m`, the distance of investigation and conversation, fully clear with its darkest shadows intact. Fog starts behind it.

### 7. Taste test
> **Ask:** Freeze the shot. Does the layer of characters and clues separate from the architecture at one glance, with no edges merging into distant building detail?
>
> **Reject if:** distant buildings or walls have black shadows as deep as the playable layer, or their lines tangle with the silhouettes of the detective and suspects. Compress the background contrast.

## 10. Color word chips by category

**Use when:** you are building a word bank, a deduction sentence builder or evidence chips.

### 1. Human core
Pile 40 identical gray words in one box and the player's effort goes into "where is that man's name?" when it should go into "why did he do it?" That is `Clerical Friction`. Color by word type sends the eye straight to the right group.

### 2. In practice
- Use 3 or 4 meaning categories. Never pass 5, or nobody can remember the code:
  - People / agents: calm blue-gray or sandy yellow.
  - Places / entities: olive green or muted purple.
  - Verbs / events / causes: rusty crimson or soft orange.
  - Tools / special values: paper gray with a double frame.
- Match chip color to blank color only when you want to hint at the word type. If the type is part of the puzzle, leave the blank neutral.
- Combine color with a small shape cue, so color-blind players can read chips too: slanted edges for verbs, rounded for people, clipped for places.
- Keep text contrast inside the chip sharp (`>= 7:1` where possible), using muted card backgrounds and no neon.

### 3. Dead vs alive
- **Dead:** a long dropdown or table of 55 white words on black in random order. The player rereads the list for two minutes every time they want "poisoned" or "the butler."
- **Alive:** a bank in calm visual groups: people on pale blue chips, verbs on earthy crimson, objects on aged yellow. The eye goes straight to the right column.

### 4. In real games
- In *The Case of the Golden Idol* and its sequel, colored word chips and their visual match with the blanks on the thinking board help separate exploring from thinking and keep complexity in check. The [Thinky Games feature on Golden Idol's design](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/) says the second game added automatic sorting of the word bank into proper names, nouns and verbs.
- In [Game Developer's report on frequent testing in Golden Idol](https://www.gamedeveloper.com/business/-the-case-of-the-golden-idol-i-used-frequent-testing-to-improve-its-mystery-solving), the developer considers it bad when a player understands the main mystery right away and then sticks for half an hour on a technical detail.

### 5. In production
In Godot 4, create `enum WordCategory { PERSON, ACTION, OBJECT, PLACE }` and a central resource (`WordChipStyle.tres`) that maps each category to a muted `StyleBoxFlat` color and its own edge style (`border_width` or a small `12px` icon). Each chip (`WordChip.tscn`) takes its color and shape from the `enum`. Sort chips automatically inside an `HFlowContainer` by category, then alphabetically (in an Arabic build, by the Arabic alphabet with `RTL` flow), to bring scan time under two seconds.

### 6. Limits
If the board has one yellow tool and one yellow blank, you have filled the blank for the player. In advanced cases, color only the chips in the bank and give every blank the same neutral paper color, so the player decides whether it takes a person, a tool or a place.

### 7. Taste test
> **Ask:** Can the player find any keyword in a bank of 30+ chips in under two seconds thanks to color and shape, without the color solving a blank for them?
>
> **Reject if:** words get lost in uniform black and white, or there are more than 5 colors and the bank becomes a rainbow, or a unique color matches a single blank and burns the deduction.

## 11. Make the desk the whole interface

**Use when:** you are designing the main play screen as a physical table with no floating HUD.

### 1. Human core
A translucent blue menu floating over the room reminds the player they are operating software. Put the rulebook on the left, the lamp above, the computer in the middle, the paper tray on the right and the phone in the corner, and every click becomes a hand moving through a room.

### 2. In practice
- Turn every system function into a fixed object on the table: settings and log in a side folder or booklet, evidence as stacked papers and envelopes, the family tree or diagram as a board you pull out, time as a desk clock or changing window light.
- Make papers react to the cursor. A dragged sheet lifts with an `elevation shadow` of `4–8px` and tilts (`±1.5°` with the drag direction), then settles over `100ms` with a real paper sound.
- Allow `Controlled Clutter`. Files pile up, and clicking any visible corner brings that sheet forward (`Bring to Front`), so the player arranges their own desk.
- Keep camera moves between desk tools smooth and spatial (`0.22–0.32s`, `ease_out_cubic`), so the player never feels they left the chair.

### 3. Dead vs alive
- **Dead:** a pretty AI-made noir desk as a static background, with five flat floating buttons: `[Evidence] [Characters] [Notebook] [Search] [Settings]`. Each opens a dark popup that covers the desk.
- **Alive:** no floating buttons. You sit at a wooden table under a lamp, pick up the rulebook and leaf through it, drag an old magazine beside the 1998 monitor to compare photo and article, and write on the yellow legal pad at the table's edge.

### 4. In real games
- On [page 0 of the Papers, Please log](https://dukope.com/devlogs/papers-please/tig-00/), Lucas Pope says the first version, which showed papers in fixed columns on a click, felt somewhat lifeless and cramped. The desk became a real table where the player drags, flips and pushes passports.
- *The Roottrees are Dead* makes its night-time desk one diegetic container for the old computer, family tree board, notebook and printed evidence, as Robin Ward explains in [the post on building it](https://eviltrout.com/blog/2025-01-27-building-the-roottrees/).

### 5. In production
In Godot 4, build the screen as `DeskRoot (Control / Node2D)` holding `DraggablePaper` objects whose `z_index` rises on click. Add a `Clamp Rect` so no essential document can be thrown off screen for good. Include a small diegetic control, such as a paper clip or a "tidy desk" corner, that restacks everything neatly.

### 6. Limits
If checking a note the player reads 50 times an hour takes four clicks and a slow camera move, the charm of minute five is torture by hour three. Give every main desk object a hotkey (`Tab`, `1–4`) that brings it close in `0.18s` or less.

### 7. Taste test
> **Ask:** With all floating HUD text and decoration hidden, can the player finish 100% of the core investigation loop by touching and moving objects on the desk?
>
> **Reject if:** the desk is a dead background covered by ordinary menu windows for every action, or papers can be lost off screen with no way back. Rebuild it as a real table.

## 12. Give each class of speaker its typeface

**Use when:** there is no voice acting, or you want documents and characters to have a tone the player can read.

### 1. Human core
Full voice acting is expensive and slows investigative reading. Setting the killer, the monk, the farmer and the judge all in `Roboto` or `Arial` makes an interrogation read like a spreadsheet. A typeface per class, inked letter by letter with live corrections, lets the player hear a voice from the shape of the words.

### 2. In practice
- Tie each social class or education level to a distinct, legible type family: a sober book face for judges and government papers (Naskh in Arabic), quick handwriting for street witnesses and private notes (Ruqaa), heavy geometric or printed type for newspapers and official notices (Kufi), and a tense or stumbling slant for the sick or disturbed.
- Reveal text as spreading ink (`Ink-Bleed Reveal`) at the speaker's pace: slow and even for the careful, fast and tumbling for the nervous, with a `250–400ms` pause before a lie or a sudden strike-out.
- Change a character's typeface as a reveal. When the "illiterate" farmer turns out to know Latin or to be an educated spy, the script shifts mid-conversation from rough to refined.
- Always offer an `Easy-Read Accessibility Font` in settings for players with dyslexia or tired eyes.

### 3. Dead vs alive
- **Dead:** a long interrogation in a translucent black box at the bottom of the screen, all in the default `Sans-Serif`. The inspector, the monk and the pickpocket sound like one typewriter.
- **Alive:** a threat printed in unevenly inked type, answered by a confession in broken handwriting. While the player watches, the writer strikes out "accident" and writes "murder."

### 4. In real games
- For *Pentiment*, director Josh Sawyer and type studio Lettermatic made fonts do the voice acting. Monks speak in gothic manuscript script, peasants in rough handwriting, printers in type. The font changes when the hero learns a speaker's real education, and misspellings are struck out and corrected in live ink. See [Game Developer on Pentiment's fonts](https://www.gamedeveloper.com/design/pentiment-director-explains-how-going-all-in-on-fonts-helped-elevate-the-medieval-detective-rpg-) and [Lettermatic's case study](https://lettermatic.com/custom/pentiment).
- *Papers, Please* and *The Case of the Golden Idol* both hand the player official messages and private notes. When your game does the same, set the two in different faces to separate the voice of the state from the voice of a person.

### 5. In production
In Godot 4, use `RichTextLabel` with `BBCode` and a `FontVariation` per character group. Tune `spacing_glyph` and `variation_embolden` carefully for Arabic, whose joined letters break when spaced. Add a custom `RichTextEffect` for drying ink or trembling words when a contradiction lands. Give each `CharacterProfile` a `voice_font`, `typing_cadence` and `paper_sound_pitch`, so new dialogue inherits the system.

### 6. Limits
Heavily ornamental type (tangled Diwani, dense Thuluth, closed gothic) turns dialogue into decoding. A sentence must read at 90% or more of normal speed. Reject any font that makes the player stare for three seconds at one word, however authentic it is.

### 7. Taste test
> **Ask:** With speaker names and portraits hidden, can the player tell class or profession from typeface and reveal rhythm alone, without reading slower?
>
> **Reject if:** every speaker and document shares one neutral digital font, or an ornamental font is hard to read and settings offer no easy-read option.

## 13. Lock the desk into fixed zones

**Use when:** you are laying out a document-checking or interrogation screen played under time pressure.

### 1. Human core
Under a clock, players stop looking for controls and move from `Spatial Muscle Memory`. If the suspect, the incoming papers, the rulebook and the stamp never change place, hand and eye get faster until the work reaches a tense `Flow State`.

### 2. In practice
- Divide the screen into 3 or 4 zones whose borders and proportions never change:
  1. Presence and observation (25% to 30% of the screen): the suspect's or traveler's face, the place, the queue or event strip.
  2. Exchange (10% to 15%): the narrow counter where papers arrive and go back.
  3. Main inspection space (50% to 60%): the wide table where documents lie side by side for comparison (name to name, photo to face, stamp to rulebook).
  4. Pull-out tool dock (at the side): stamp bar, scanner or `Inspect Mode` button, hidden when unused so it takes no table space.
- Separate zones with real architecture (a window frame, the wooden table edge, a metal stamp rail), never faint HTML lines.
- Trace the mouse through one full cycle: receive, spread, check against the rulebook, stamp, return. It should be an economical loop with no random jumps.

### 3. Dead vs alive
- **Dead:** document windows pop up mid-screen and cover the face you need to compare with the photo. "Approve" sits bottom right one time and inside the rulebook window the next.
- **Alive:** the traveler's face always stays in the left quarter, the queue runs along the top, and the wide table on the right holds passport and rulebook together. Nothing ever covers the face or the photo.

### 4. In real games
- *Papers, Please* had its booth layout from early mockups: a strip on top for the queue and border, the lower left for the traveler's window, microphone and scale, the right half for documents and sliding stamps. On [devlog page 4](https://dukope.com/devlogs/papers-please/tig-04/), Lucas Pope says the space for shuffling documents matters to play, and tells [Game Informer ten years later](https://www.gameinformer.com/2024/01/02/papers-please-10-years-later) that moving papers was fun in itself, so the game was built on it.
- *The Case of the Golden Idol* keeps the word strip at the bottom and the switch between scene and thinking in the same place in every case.

### 5. In production
In Godot 4, build the frame from `Control` nodes with fixed relative `Anchor Presets`, or `HSplitContainer` / `VSplitContainer` that cannot collapse. Give each document a default spawn point inside the table zone, clear of the face. Test at `16:9` and `16:10` (Steam Deck), so the comparison space does not shrink and the stamp never covers passport numbers.

### 6. Limits
Do not shrink the table for scenery or an art frame that eats 35% of the screen. Do not make the player stack 6 large documents on a table that fits two, unless cramped space is deliberate tension (as when the required documents pile up in *Papers, Please*) and tidying is quick.

### 7. Taste test
> **Ask:** At top speed, can the player compare two photos or documents with the suspect's face side by side, with no popup covering a vital part?
>
> **Reject if:** the player must close a window to see the face or reference number they are comparing, or core tools change place between stages.

## 14. Let the notebook record facts, never conclusions

**Use when:** you are designing a detective's notebook or reference ledger and do not want it to solve the case.

### 1. Human core
Nobody holds 60 names, 12 locations and 30 timestamps in their head. Players also resent a notebook that writes "Note: the culprit appears to be the cook, who was carrying a knife!" A good ledger is an `External Brain`. It stores raw facts, sketches and maps and lets you jump between them, and the last sentence forms in the player's own head.

### 2. In practice
- Split the ledger into plain reference indexes with side tabs (`Bookmark Tabs`), one click each: names or crew, floor plans, face sketches, timeline or chapter log.
- Make it `Cross-Referencing`. Clicking a name, face or place opens the pages or scenes where it appears, without saying what the appearance means.
- Ban it from summarizing theories. It records what was literally seen or heard ("Body found in the cellar, lower floor") and leaves the deduction fields (Identity, Motive, Cause) empty for the player.
- Add a `Ribbon Bookmark`, or free notes and temporary doubt marks for threads still being tested.

### 3. Dead vs alive
- **Dead:** a `Quest Log` that updates after every conversation: "You now know the butler is lying about dinner. Confront him in the kitchen with the silver knife!"
- **Alive:** a leather inspector's log with a ship map marked with an X for each body, a group sketch of the crew, and a list of names, nationalities and jobs. The player flips between page 14 and page 42, links tattoo, accent and bunk, and says out loud: "That's the third officer!"

### 4. In real games
- The book in *Return of the Obra Dinn* organizes 60 crew names, deck plans, sketches and every death scene, and shows which scenes a given person attended. It never states a deduction. Emily Short sums up what you record in [an analysis of the game](https://emshort.blog/2019/06/06/return-of-the-obra-dinn-lucas-pope/): who died, how, and who killed them. Mark Brown notes in [GMTK's piece on great detective games](https://gmtk.substack.com/p/what-makes-a-great-detective-game) that it asks no leading questions, so there is no way to guess or try every option.
- In *The Roottrees are Dead*, the notebook and family tree archive every article you find and let you attach drafts, without suggesting the answer.

### 5. In production
In Godot 4, make the ledger a raw data resource (`LedgerDatabase`) that separates `ObservedFacts[]`, filled automatically when evidence is examined, from `PlayerHypotheses{}`, which the system touches only during batch confirmation. Turn pages in `<= 120ms` with a soft paper sound that fast clicks can skip. A full second of 3D page animation stops people looking things up.

### 6. Limits
If the player must copy long phone numbers and dates onto real paper because the game does not log what they found, coming back after three days is a punishment. Log every discovered raw fact automatically and faithfully. Withhold only interpretation and conclusion.

### 7. Taste test
> **Ask:** Does the notebook keep every raw fact (name, map, statement, clue location) comparable within two seconds, with no line that reaches a conclusion before the player?
>
> **Reject if:** it writes "X appears to be the killer," puts an exclamation mark on the contradictory clue and links it for the player, or needs more than 3 clicks to get from map to suspect list.

## 15. Unblur suspects as evidence comes in

**Use when:** you are showing a long suspect list or dense family tree and want to avoid flooding the player.

### 1. Human core
Forty suspect cards and hundreds of blank fields in the first minute cause `Cognitive Overload`. A blurred face that sharpens when there is enough evidence, or a gray card that gains a name and a job, shows progress and says where to look next.

### 2. In practice
- Design 4 visual states for each suspect card or identity slot:
  1. Unknown (`Locked / Fogged`): a silhouette or blurred face (`Gaussian Blur` or unfinished ink) with a question mark. It shows the size of the puzzle and no detail.
  2. Ready to deduce (`Unblurred / Solvable`): once the player has the minimum evidence to identify this person, the face clears, with a quiet difficulty mark such as 1 to 3 triangles or faint lines.
  3. Tentative (`Pencil / Draft`): the player's entry appears in faint pencil, so a guess never looks like a proven fact.
  4. Confirmed (`Inked / Locked`): after confirmation, usually in batches of three, the text turns to heavy black ink, the card is stamped, and the player can stop thinking about it.
- Do not reveal the whole network or tree at once. Open wings as evidence is confirmed, or show the structure faded and light only the active section.

### 3. Dead vs alive
- **Dead:** the first screen is a giant Excel list of 50 suspects with full names, clear photos and dozens of open dropdowns. The player cannot tell where to start or who can be solved now.
- **Alive:** most sailors on the crew board stay blurred. After the player has seen enough memories about one of them, that face alone clears, which quietly says you already have what you need to name this man.

### 4. In real games
- *Return of the Obra Dinn* gradually unblurs portraits (`Unblurring Portraits`) and rates difficulty with three triangles, so the player does not waste time on a sailor whose evidence has not appeared yet. [Predy Games' comparison of deduction games](https://www.predygames.com/en/media/articles/steam-deduction-games-comparison/) notes you can leave people unidentified, open later scenes and come back.
- In *The Roottrees are Dead*, the family tree goes from empty cards to locked pictures, jobs and names with each correct batch, as [Robin Ward's post on building Roottrees](https://eviltrout.com/blog/2025-01-27-building-the-roottrees/) explains.

### 5. In production
In Godot 4, give each suspect `enum DisclosureState { HIDDEN, BLURRED, SOLVABLE, DRAFT, VERIFIED }`. `HIDDEN` means the branch is not on the board yet; the other values are the four states above. Tie `BLURRED` to `SOLVABLE` to an explicit data condition (every item in `required_clue_ids` examined). From `DRAFT` to `VERIFIED`, play a satisfying transition: slanted pencil gray becomes upright black ink over `0.35s` through a `ShaderMaterial`.

### 6. Limits
If only one face is clear while all others are locked, the indicator cheats by telling the player this is the person named in the last line. Keep 3 to 6 faces open in parallel, so the player still compares and deduces instead of eliminating.

### 7. Taste test
> **Ask:** Can the player tell the four states apart at a glance: no evidence yet, solvable now, my draft, proven fact?
>
> **Reject if:** confirmed cards look like tentative guesses, or all twenty cards open in the first minute before any evidence about them.

## 16. Let the player pin and string the board

**Use when:** you are designing an open or nonlinear investigation that needs a physical mind map.

### 1. Human core
A print on a glass, a payphone call, a bar receipt and an apartment address soon outgrow a list. A corkboard gives the player free space to group cards, pull a string from suspect to scene and see a `Pattern`. It earns its place only as a thinking tool. As police decoration it is wasted.

### 2. In practice
- Make the board a free `Pan & Zoom Canvas`, smooth from `0.4x` for the overview to `1.6x` for small print.
- Give every card the same small hierarchy: a photo or evidence-type icon on top (person, place, print, call), a bold title readable from far away, and 2 or 3 short facts below. No paragraphs.
- Allow 3 string or pin colors at most, such as red for proven links or strong suspicion, yellow for hypotheses, blue for time or family. Add a `Sticky Note` for a couple of handwritten words.
- Offer optional help against clutter. Hovering a person's card lightly highlights their strings and fades the rest by 40%, so the board does not become red spaghetti after an hour.

### 3. Dead vs alive
- **Dead:** a fully automatic board. Red strings connect cards the moment you pick up a clue, and the player cannot move a card or test a wrong link. It is a progress tree with pins on it.
- **Alive:** you pin the victim's photo in the center, hang the print from the trash can, the gas receipt and the shift report around it, and pull a string yourself from the unknown number to the office colleague. The sticky note says: "Lied about 11."

### 4. In real games
- The customizable `Case Board` in *Shadows of Doubt* holds citizens, addresses, prints and phone numbers under free zoom, and makes a whole simulated city manageable. The [GamesIndustry.biz interview](https://www.gamesindustry.biz/making-a-true-detective-game-in-shadows-of-doubt) says the player chooses which evidence to pin and uses colored strings to highlight possible links.
- Spatial tools give players ownership of the case as long as they avoid clutter. [Predy Games' Steam deduction comparison](https://www.predygames.com/en/media/articles/steam-deduction-games-comparison/) describes comparing crew lists and sketches with frozen scenes, and matching collected words to faces and blanks.

### 5. In production
In Godot 4, use a fully restyled `GraphEdit`, or a custom `Control` inside a `SubViewport` with `Line2D` strings. Give strings a slight downward `Bezier` sag so they hang like real thread. Add a `Pin Thud` on pinning and a string-pull sound on dragging. Save card positions and links in the case save (`JSON`), and give each card a small button that opens its full file without leaving the board.

### 6. Limits
Forcing manual stringing in a simple linear case of 4 clues or fewer feels like craft class. With 40 cards and no way to fold closed cases or isolate links on hover, the board becomes a web that players close and never reopen.

### 7. Taste test
> **Ask:** With 15 cards and 20 strings, can the player isolate one suspect's links and follow them within two seconds, with no overlapping text or tangled lines?
>
> **Reject if:** the game connects every string without the player, or 12+ cards turn the board into red chaos with titles stacked on each other and no separation on hover.

## 17. Keep the open question on screen

**Use when:** you want a player returning after a break to know at once what has to be proven.

### 1. Human core
A player opens a save after two days, stares, and wonders what they were supposed to prove. Many quit there without complaining. Not knowing the answer is the fun of the genre. Not knowing the question is just being lost, so the case sheet must state which questions are still open.

### 2. In practice
- Keep a `Case Sheet` one click away or always visible in a corner. Write open questions as incomplete sentences or precise questions: "Who fired?", "With what weapon?", "Why was the telegram forged?"
- Separate answered questions (quiet check mark, light strike or dark ink) from open ones (a dotted blank or softly lit line), so progress and remainder show at a glance.
- Avoid loose goals like "explore the city" or "look for clues." Phrase each question as something that can be proven or disproven ("Prove where the witness was at 22:00").
- Never show 10 open questions together. Show 1 to 3 active ones, and let closing them reveal the deeper questions of the larger conspiracy.

### 3. Dead vs alive
- **Dead:** no case sheet, or a vague quest strip that says "Continue investigating the hotel case." The player wanders for twenty minutes, unsure whether they need a name, a safe code or a chat that triggers the next scene.
- **Alive:** the sheet opens at any second and reads: "Who planted the explosives? [choose a suspect]" and "What reason was security given? [choose evidence]". Below are the clues collected so far.

### 4. In real games
- *Lacuna* replaced vague traditional inventory puzzles with `Case Sheets` that state the open question from the first moment of a case until it is submitted, right or wrong. The decision is detailed in [the Lacuna devlog on puzzles versus story](https://www.gamedeveloper.com/design/detective-game-design-puzzles-vs-story-lacuna-devlog-) on Game Developer.
- The `Thinking Panel` in *The Case of the Golden Idol* always shows what is open, through sentences with blanks and pictures waiting for names. A fixed panel has a cost. [Thinky Games](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/) reports that a single thinking screen constrained the developers, who replaced it with popup windows in the second game.

### 5. In production
In Godot 4, build a `CaseSheetHUD` that folds and opens instantly, or a very thin strip in the top corner ("Open question: 1/3") that expands on hover or `Tab`. Bind the text to `CaseResource.tres`, where each question is an object with `prompt_text`, `status (OPEN | DRAFTED | SUBMITTED)` and `linked_evidence_count`. Someone returning after two weeks should be working again in 5 seconds.

### 6. Limits
A question can spoil the story. "Who is the victim's secret brother?" ruins the reveal if the player has not learned there is a brother. Use `Dynamic Question Refinement`: start with "Who in the family is involved?" and narrow it only after the player finds evidence of the brother.

### 7. Taste test
> **Ask:** Stop at any minute and seat a player who has been away for a week. Does the sheet tell them within 3 seconds what is left to prove, without spoiling a surprise they have not found?
>
> **Reject if:** the only visible goal is something like "Uncover the truth," or a question's wording reveals a secret whose evidence the player has not found.

## 18. Draw forgeries the naked eye can catch

**Use when:** you are designing passports, documents and forgeries that are the puzzle itself.

### 1. Human core
In a document game the graphic design is the puzzle. Spotting by eye that a country name is missing a letter (`Arstozka` for `Arstotzka`), that the Ministry of Admission seal is slightly rotated, or that the expiry date is set in a different weight makes the player feel like an inspector.

### 2. In practice
- Give every document a consistent anatomy with real rules: a distinct state header, an official seal of fixed shape with `3–5` comparable details (number of stars, direction of the eagle, double frame), a photo area, one date format (`YYYY.MM.DD`) and a patterned serial number.
- Keep the smallest type `Pixel-Crisp` at the target resolution (`1080p` and below). No character that must be inspected goes under `13–15px` apparent size. Otherwise supply a diegetic magnifier that enlarges the document `1.5x` in one smooth press.
- Make forgeries 100% fair and visible, never one impossible pixel: a clearly different seal shape, an obvious misspelling, a city that is not on that country's list, or a plainly altered expiry year, sex or weight.
- Add innocent wear (light ink loss, a fold, a faint thumbprint) only outside the `Safe Text Zone`, so dirt is never mistaken for forgery.

### 3. Dead vs alive
- **Dead:** blurry low-resolution documents or pale gray `9px` text. Real and forged seals are the same smudge, and the player loses points over a "forged seal" no human eye could catch.
- **Alive:** a clean, sharp pixel passport. The rulebook shows the correct seal: a round frame, two crossed swords, a star on top. On the passport the star is missing, and "Obristan" is spelled without its final n.

### 4. In real games
- *Papers, Please* makes official seals, issuing cities, serial formats and exact dates the core of play, at low resolution. [Devlog page 0](https://dukope.com/devlogs/papers-please/tig-00/) shows the first layout of the booth and its documents. [Devlog page 4](https://dukope.com/devlogs/papers-please/tig-04/) tells how Lucas Pope tried TTF fonts in place of pixel fonts and the documents became harder to read.
- In *The Roottrees are Dead*, players pick small dates in magazine margins, photographer credits and newspaper ads to connect ages and family lines. [Robin Ward](https://eviltrout.com/blog/2025-01-27-building-the-roottrees/) describes building a highlighter that sends any detail to the notebook and takes you back to its source in one click.

### 5. In production
Never ship documents as compressed flat images (`JPEG Artifacts`). In Godot 4, build them as composite scenes (`Composite Control / SubViewport`): a clean paper background, an uncompressed `SVG/PNG` seal (`Filter: Nearest` for pixel art, `MSDF` for vector fonts) and live `Label` fields. Code can then make forgeries by swapping the seal layer (`seal_valid` → `seal_forged_missing_star`) or changing one character, and the text stays legible at every resolution.

### 6. Limits
A seal that differs by a `1px` line, or two near-identical letters swapped in small ornate type, destroys trust. Every forgery must show at once when the document lies beside the reference.

### 7. Taste test
> **Ask:** With the forged document beside the official reference at full screen and no outside zoom, does the flaw in seal, spelling or date stand out sharply within 3 seconds, with no confusion with design noise?
>
> **Reject if:** blurry texture, small type or decorative stains hide the forgery or make letters unfairly alike. Redraw it.

## 19. Fake the old computer, keep modern speed

**Use when:** you are building a computer archive game, an old police database or a 1990s browser.

### 1. Human core
A 1994 police terminal or a 1998 `Dial-Up` browser belongs to a time of silent searching, before recommendations and ready answers. Raised gray window frames (`Beveled 3D Borders`), a dim face reflected in the CRT glass and a grinding hard disk put the player among files somebody forgot.

### 2. In practice
- Build one complete visual language for the target era, such as 1994 to 1999: `2px` beveled frames, light on top/left and dark on bottom/right, a hard-colored title bar, heavy square buttons, and clear `Bitmap / Pixel` or classic `System UI` fonts.
- Use measured `Micro-Latency`. After "Search," wait `0.25–0.45s` with a flickering load icon and a faint disk or modem sound. Never pass half a second on repeated actions.
- Add very light screen glass: slight curvature or a faint reflection of the room lamp, and `Scanlines` at `4%–7%` opacity at most, with an off switch in settings.
- Keep modern comfort underneath: copy and paste, mouse wheel, clickable `Search History`, and classic purple `Visited Link` marks for files already seen.

### 3. Dead vs alive
- **Dead:** a "nineties" police system with a modern dark UI and rounded corners, under thick, warped green CRT lines that blur the text. Every click fakes a 5-second load until the player quits.
- **Alive:** a gray 1994 desktop with a plain police database window that returns only five clips per search word. The room reflects faintly in the glass, the search log is clear, and viewed links change color.

### 4. In real games
- *Her Story*, by Sam Barlow, turns a simple 1990s police desktop (`L.O.G.I.C. Database`), with key clicks, a faint face reflected in the screen and a cap of 5 clips per search word, into the whole play space. [The Guardian's review](https://www.theguardian.com/technology/2015/jun/25/her-story-review-narrative-video-game) finds the interface ideal for its purpose: convincing you that you are at an old police station computer, watching something you should not see.
- *The Roottrees are Dead* offers a 1998 browser with early web pages, an archival search engine and a digital newspaper library, while navigation and search stay smooth. [Robin Ward's post](https://eviltrout.com/blog/2025-01-27-building-the-roottrees/) says the game has nine UI themes, because each interface is meant to look and feel different.

### 5. In production
In Godot 4, make a full `Theme` in the style of `Windows 95 / Classic Mac` with `9-Patch` `StyleBoxTexture` and pixel-sharp edges. Render the system in a `SubViewport` placed on a 3D monitor or a 2D desk frame. Keep `CRT / Glare` as a separate shader layer whose `crt_intensity` starts at a gentle `0.15` and can drop to `0.0` in settings without breaking any UI.

### 6. Limits
Browsers in 1997 froze, lost their scroll bars and took 15 seconds to load an image. Reproduce that literally in a 2026 game and the bad reviews come at once. Borrow the look, sound and rhythm of the 1990s, and keep response, search, history and legibility cues at modern standards.

### 7. Taste test
> **Ask:** Does the interface feel like an archive computer of its era within seconds, while text stays fully sharp and search and navigation stay comfortable for hours?
>
> **Reject if:** CRT lines or flicker damage reading, repeated searches make the player wait more than half a second, or files already viewed are not marked.

## 20. Mirror the whole case interface for Arabic

**Use when:** you are localizing or designing investigation screens, evidence boards or timelines in Arabic.

### 1. Human core
Arabic readers scan pages, timelines and chains of cause from right to left (`RTL`), and Arabic letters join into words. Leave the timeline running left to right, or let a chip show `ا ل ق ا ت ل` ("the killer" broken into loose letters), and the reader fights the interface instead of the case.

### 2. In practice
- Mirror the whole layout (`Full Layout Mirroring`), beyond text alignment:
  - `Timelines` and cause-to-effect chains run from right to left.
  - Notebook `Tabs`, scroll bars, previous/next icons and page turns flip, because an Arabic book opens from the right.
  - Leave non-directional things alone: a compass on a map, standard play/stop icons, a foreign passport shown in its own language.
- Check letter joining (`Arabic Shaping & Ligatures`) in every dynamic component: draggable chips, `Typewriter Reveal`, blanks inside deduction sentences. Many engines break joins when text is cut or a word is colored mid-sentence with BBCode.
- Test `Text Overflow & Line Height`. Arabic needs `15%–25%` more `Line Height` than Latin for its dots, vowel marks and tall and deep strokes. A card sized tightly for English clips the dots, and dots are all that separate تَرك ("left") from بَرك ("knelt").
- Watch grammatical gender and dual forms. Arabic verbs mark gender, so "[name] قَتَلَ/قَتَلَتْ" ("he killed / she killed") exposes the killer's sex before the solution. Use a template like "الفاعل: [اسم]" ("Perpetrator: [name]").

### 3. Dead vs alive
- **Dead:** Arabic text dropped into the left-to-right layout. Letters appear loose and reversed on the chips, and the crime sentence reads "[فراغ] سرقت الخاتم" ("[blank] stole the ring," with a feminine verb). That gives away a woman as the thief before any search.
- **Alive:** a notebook that turns from right to left in clean joined ink, a timeline that runs the same way, and a neutral blank: "الجهة المسؤولة عن السرقة: [فراغ]" ("Party responsible for the theft: [blank]").

### 4. In real games
- Localization guides from [GTE Localize](https://gtelocalize.net/arabic-game-localization/), [LocalizeDirect](https://www.localizedirect.com/posts/arabic-game-localization/) and [LocPick, on RTL and pronoun traps](https://locpick.com/blog/arabic-game-localization-dialects-directionality-cultural-sensitivity) list neglected mirroring, pronouns and joined fonts among the main reasons Arabic versions stumble.
- *Pentiment* had to handle several historical scripts with gradual writing. Complaints about *The Case of the Golden Idol* collected by [VaporLens](https://vaporlens.app/app/1677770/the_case_of_the_golden_idol) show how careless translation ruins word puzzles. Build text and UI with language in mind from the start.

### 5. In production
Godot 4 shapes Arabic natively (`HarfBuzz / ICU`). Set `Control.layout_direction = LAYOUT_DIRECTION_APPLICATION_LOCALE` on the root. `Label` and `RichTextLabel` handle bidirectional text by themselves. Set their `text_direction` to `TEXT_DIRECTION_RTL` when an Arabic line opens with a Latin name. For the typewriter effect, never cut strings with `substr()`. Animate `visible_characters` or `visible_ratio` on the full text, with `visible_characters_behavior` set to `VC_CHARS_AFTER_SHAPING`, so letters keep their joined shapes. Test legible fonts (`IBM Plex Sans Arabic`, `Noto Naskh Arabic`, `Amiri` for historical documents) before drawing the first document.

### 6. Limits
Do not `Flip Horizontal` the scene art when `RTL` is on. Clock faces, mirrors and directions in testimony ("I saw him run to the right-hand door!") would reverse and break whole cases. Mirror the interface, timeline and reading flow, and keep crime scene geography and pictorial documents fixed.

### 7. Taste test
> **Ask:** Do all chips, timelines and typewriter text run in Arabic with fully joined letters, complete RTL flow, line spacing that keeps the dots, and grammar that does not leak the suspect's gender?
>
> **Reject if:** one letter disconnects during the reveal, a card edge clips a dot or vowel mark, the timeline runs left to right, or a feminine verb exposes the culprit.

## 21. Keep solid areas over faces and clues

**Use when:** you are laying post-processing, dithering or film grain over an investigation scene.

### 1. Human core
Artists fall in love with texture (`Noise / Film Grain / Heavy Dithering`) and forget that the player is hunting for a clue in the corner of the room. When dots cover a suspect's face or a small weapon, the player spends effort decoding the image before any thinking starts.

### 2. In practice
- Keep `Rest Areas Over Clues`. Confine `Dithering`, coarse grain and noise to wide gradients in shadows, ceilings and secondary floors. Key objects (faces, hands, weapons, papers, rings, badges) stay solid and high contrast.
- Cut detail frequency on the surfaces around clues by 40% to 60%. A plain wooden table in two quiet tones makes the paper, envelope and key on it far easier to read than wood full of knots and cracks.
- Hold post effects (`Film Grain`, `Chromatic Aberration`, `Vignette`) to a minimum: `Film Grain <= 0.05`, and zero `Chromatic Aberration` over text or documents, because color shift on letters is sickening to read.
- Push face and clue materials toward solid light or dark (`> 80%` or `< 20%`). The middle gray band (`40%–60%`) produces the densest checkerboard and swallows nose and eyes.

### 3. Dead vs alive
- **Dead:** thick grain and checkerboard dither over suspects' faces, shirts and table alike. Faces look like a broken TV, and nobody can tell whether the man wears glasses or has a scar.
- **Alive:** the ship's floor and walls carry a controlled dither gradient for mood. Sailors' faces, badges, tattoos and rings are solid areas with clear outlines, so an earring reads in one look.

### 4. In real games
- For *Return of the Obra Dinn*, Lucas Pope concluded on [PlayStation Blog](https://blog.playstation.com/archive/2019/10/17/lucas-pope-on-return-of-the-obra-dinns-art-style) that the most important thing about dithering is to use as little of it as possible, after finding that big pixels at full screen stop the eye from blending them into grays.
- [Game Developer's article on the 1-bit aesthetic](https://www.gamedeveloper.com/design/lucas-pope-and-the-rise-of-the-1-bit-dither-punk-aesthetic) notes that Pope kept most objects solid black or white because they were clearer in 3D space, and left dithering for depth and shading.

### 5. In production
In Godot 4, if a `Dither`, `Halftone` or `Oil Paint` shader covers the screen, feed it a mask from a separate channel (`Roughness`, or a custom depth/material mask through a `Viewport`) that cuts dither strength by `70%` on characters and interactive clues. Or light their materials with a `Toon / Banded Ramp` that pushes values out of the noisy middle into solid areas.

### 6. Limits
Strip all texture without rich geometry or deliberate brushwork to replace it, and the game looks like cheap `Flat Vector Clip-Art`. Contrast the density: let shadow and architecture carry the texture, and clear a quiet island around every face and key clue.

### 7. Taste test
> **Ask:** Look at a suspect's face or a small clue (ring, tattoo, number). Is it made of solid areas with clear edges, or does it crack under dither or grain?
>
> **Reject if:** dense checkerboard dither, film noise or `Chromatic Aberration` breaks up a face or an investigation object. Tame the filter.

## 22. Test every scene for two seconds, full screen

**Use when:** you are doing the final review of a crime scene or evidence board before shipping.

### 1. Human core
You built the scene in a small `Preview Window` or painted it at `300%` zoom, and you placed the clue yourself, so you see it before your eye finds it. A stranger at `Full Screen 1080p/1440p` with every filter on may not know the floor from the ceiling, or where the body is.

### 2. In practice
- Show each crime scene at true size (100% fullscreen) with final filters, lighting and UI, never a Blender render or small preview.
- Give someone who did not design it `2.0s`, hide it, and ask 3 questions:
  1. Where am I? (What type of place?)
  2. Who is here? (How many, and doing or facing what?)
  3. Where is the clue or event? (Where did the eye go first?)
- If they fail any of the three, do not tell yourself they would find it with a longer look. Raise value contrast, simplify the background or change the camera angle until two seconds is enough.
- Repeat on two screens: a `27 inch` desktop monitor, which exposes noise and dither, and a small `7 inch / Steam Deck` screen, which exposes tiny clues and fonts.

### 3. Dead vs alive
- **Dead:** a crime scene approved from a small editor window. At full screen the noise spreads, the body disappears among dark furniture of similar value, and the player spends 15 seconds asking what happened here.
- **Alive:** within two seconds you read an aristocratic dining room, four people around a table, a man falling from his chair with a hand at his throat, and a tipped glass leaking something dark toward the edge of the white tablecloth.

### 4. In real games
- Lucas Pope tells [PlayStation Blog](https://blog.playstation.com/archive/2019/10/17/lucas-pope-on-return-of-the-obra-dinns-art-style) that the graphics of *Return of the Obra Dinn* worked in a small window but tired the eye full screen on a 27-inch monitor. That led to a new technique tying dither patterns to the 3D camera, plus slightly higher resolution. Player feedback on [VaporLens](https://vaporlens.app/app/653530/return_of_the_obra_dinn) later confirmed how much this matters.
- For *Papers, Please*, Pope tried TTF fonts and vector graphics on [devlog page 4](https://dukope.com/devlogs/papers-please/tig-04/) and found documents much harder to read. Photo, name and expiry date have to register in a quick glance against the clock.

### 5. In production
Make it a mandatory `Art Sign-Off Checklist` step. Before closing a scene, capture a `PNG` from the actual `Build` at `1920×1080` and `1280×800`, and show it on a `2s` timer to another team member or outside tester with no explanation. Record the first place their eye landed. If it was not the body, clue or key person, fix lighting and framing in Godot.

### 6. Limits
The test covers the stage, the event and the first focal point. Hidden secondary clues, such as a ring in a pocket or a note under a pillow, are supposed to take curiosity and time after the first minute.

### 7. Taste test
> **Ask:** After two seconds with the full-screen shot and all filters on, does a stranger correctly name the place, the people and the center of the event on the first try?
>
> **Reject if:** they hesitate and say it is too dark to tell, or misplace the center of the event because of visual clutter. Recompose before merging.

## 23. Pick one specific prop to tell the story

**Use when:** you are furnishing a victim's room or suspect's office and reaching for the asset pack.

### 1. Human core
Forty similar books, 5 wooden crates and two random vases say nothing about anyone. A pocket watch smashed at `11:14` does. So does an empty child's chair beside an overflowing ashtray, or a wedding photo with the husband's face cut out. One exact, odd object can overturn what the player thinks of a character.

### 2. In practice
- Before furnishing, write one sentence naming the secret or conflict this room hides. Then choose one `Hero Storytelling Prop` that shows it with no explanation.
- Remove 30% to 50% of the generic scatter (duplicate crates, anonymous papers, random empty cups) and leave real `Negative Space` around the hero prop, so its oddness registers.
- Contrast the prop with its surroundings in kind or time: a love letter tied in silk on a butcher's cold desk, expensive heart medicine in a poor farmer's cupboard, a ship's key beside a religious painting.
- Tie it to a fact the player can verify later (a date, a symbol, a habit), so it is a link in the deduction as well as a sad decoration.

### 3. Dead vs alive
- **Dead:** a victim's room full of repeated `Victorian Pack` furniture: ten identical paintings, untitled books, glasses anywhere. A note on the bed explains it all: "I fear my brother will kill me tonight!"
- **Alive:** a dinner table carefully set for two. One plate is wiped clean. Across from it are a broken cup and a chair knocked backward, and behind the teapot somebody forgot a tin of rat poison. No confession needed.

### 4. In real games
- Harvey Smith (with Matthias Worch) says in a [Nieman Storyboard interview on environmental storytelling](https://niemanstoryboard.org/2011/01/14/harvey-smith-on-environmental-storytelling-and-embedding-narrative/) that one piece can transform a whole scene, and that elements of a place should add up to a larger picture, each with its own meaning.
- In *Return of the Obra Dinn*, a tattoo on an arm, slippers beside a numbered bed or a wedding ring on a passenger's hand can open a whole identity. [Emily Short](https://emshort.blog/2019/06/06/return-of-the-obra-dinn-lucas-pope/) notes that exploring the ship builds a solid mental model of it and its people. In *The Case of the Golden Idol*, single items in pockets or on a table carry the same weight.

### 5. In production
In Blender / Godot, split room assets into two folders: `Shell_Static` (walls and simple, quiet structural furniture) and `Hero_Clue_Props` (pieces drawn or modeled for this scene). Approve no room until its file has a `hero_prop_story` field, one sentence saying what the prop tells us if all dialogue in the room is removed.

### 6. Limits
A bare room with one clue on an empty table looks like a museum, and the player sees the developer's hand. Plant 2 or 3 quiet everyday objects from the place's routine around the prop, so finding it takes some wit.

### 7. Taste test
> **Ask:** With all text and notes removed, is there one specific object that tells the detective this place's tragedy or its owner's secret at a glance?
>
> **Reject if:** the room is full of repeated asset-store items with no tie to this character, or needs a paper note to explain what the objects should have said.

## 24. Cluster props into a readable chain of events

**Use when:** you are arranging traces of violence, escape or betrayal in a silent crime scene.

### 1. Human core
Random scatter says mess and nothing else. A detective replays physics: step, stumble, struggle, fall, escape. Traces grouped into `Visual Clusters` along that path let the player's eye walk where the killer walked.

### 2. In practice
- Build every crime scene as a path of 3 or 4 clusters in time order (`Beat 1 → Beat 2 → Beat 3`):
  - Cluster 1, the start: an open door with its lock intact (the victim let the killer in) and two warm cups on the table.
  - Cluster 2, the turn: a chair dragged hard, tea drops flung to the left, a broken watch under the edge of the rug.
  - Cluster 3, the outcome: muddy prints toward the open window, a coat thread caught on a nail in the frame.
- Run a deletion test. Point at each object and ask whether removing it would break the sequence or the identity of the place. If not, delete it or merge it into the faded background.
- Draw silent `Leading Lines` between clusters: the direction of a spill, the angle of a knife, a folded rug, the gaze of frozen characters.
- Keep physical directions exact. If the glass lies outside, the window was broken from inside to disguise the crime.

### 3. Dead vs alive
- **Dead:** bloodstains in every corner, three tables overturned in no direction, papers spread evenly over the floor and a knife in the middle, all placed with a `Scatter Brush`.
- **Alive:** the window glass lies on the sidewalk outside. By the table, a single shoe points to the back door. A broken trail of blood stops dead at the wardrobe.

### 4. In real games
- The workshop [What Happened Here?](https://slidetodoc.com/level-design-workshop-what-happened-here-environmental-storytelling/) and [Game Developer's article on design principles in level art](https://www.gamedeveloper.com/art/applying-the-elements-of-design-and-principles-of-design-in-level-art) explain how players connect separate elements into a meaningful whole, and how grouped objects compose better than scattered ones. That is why `Vignettes` showing before, during and after an event read so clearly.
- In *The Case of the Golden Idol*, each frozen crime is built from tight clusters (a hand's movement, the path of a poison, a gaze, an open pocket) with little left over. [Thinky Games](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/) reports that each scenario in the second game takes one to two months to reach the required quality. In *Disco Elysium*, tire tracks, bottles and the hanging tree tell several days of story in one yard.

### 5. In production
Before opening Blender or Godot, draw a `Top-Down Crime Timeline Sketch`: the killer's path in one color, the victim's in another, and the three crossing points where clusters go. Build furniture to serve those three. Then check from the real player camera that the eye reads cluster 1 → 2 → 3.

### 6. Limits
Too much symmetry, or clues in a straight line, reveals the designer's hand. Bend the path with a natural turn or a believable furniture obstacle, and leave one cluster that needs the camera rotated.

### 7. Taste test
> **Ask:** Can an observant player retell the start, the decisive moment and the escape by following the clusters, without reading a word?
>
> **Reject if:** the mess is spread evenly like a `Scatter Brush` with no physical path, or 15 random objects that do not serve the sequence remain.

## 25. Give every night scene one bright pool

**Use when:** you are lighting noir alleys and offices at night and the screen keeps going flat black.

### 1. Human core
Beginners read "night scene" as "dark screen," and flat darkness only tires the eyes until the player closes the game. Noir comes from contrast inside the dark: a hard `Focal Pool of Light` (`85%–95%` value) against deep shadow (`5%–15%`), with colored midtones keeping the architecture apart.

### 2. In practice
- Keep a `Full Value Range at Night`. Check the `Histogram`: the scene runs from cold blue shadows at 4% to 8%, never a dead 0%, up to a real bright point (`85%–95%`) at the center of interest.
- Build one main `Hero Light Pool` over the investigation: a lone lamp post above the body, a low desk lamp over the case papers, or a window beam cutting through dust to the interrogation chair.
- Use a faint cold rim (`Backlight / Edge Rim`, 25% to 35%) to lift shoulders and furniture edges off deep shadow, so a figure standing in the dark still reads.
- Divide the frame into `60%–70%` shadow, `20%–25%` midtones and `10%–15%` focal pool.

### 3. Dead vs alive
- **Dead:** someone lowers `Exposure` or drops ambient light to `0.08`. Now 95% of the screen is black mud between `0%` and `22%`, door and wall look the same, and the player turns monitor brightness up to 100% to look for the clue.
- **Alive:** an alley in deep shadow. The entrance lamp drops a bright gold pool on wet pavement around the victim and a dropped ID card. Cold moonlight draws a thin silver edge on the shoulder of a witness standing in the dark.

### 4. In real games
- [80.lv's article on lighting and composing a night scene](https://80.lv/articles/working-on-lighting-and-composition-for-a-night-scene) states the rule from its author's experience: a night scene has to be dark, but most of the composition must stay visible, and a full value range calls for at least one bright area.
- In *Lacuna* and *Shadows of Doubt*, office lamps, shopfronts and reflections in rain are clear light points in a blue, foggy city, which keeps the trail readable. See [Shadows of Doubt Devblog 14](https://colepowered.com/shadows-of-doubt-devblog-14-interior-colours/) on interior colors, and the praise for expressive pixel art and mood on [VaporLens for Lacuna](https://vaporlens.app/app/1364100/lacuna_a_scifi_noir_adventure).

### 5. In production
In Godot 4, use `Tonemap -> ACES` or `AgX` in `WorldEnvironment` so the pool rolls off softly without `Clipped White`, and a faint night-blue `Ambient Light` (`Energy 0.12–0.20`) so shadows do not become black holes. Put a narrow, soft-edged `SpotLight3D` (or a `PointLight2D` with a cone mask) over the key clue. Give the wet ground `Roughness 0.15–0.25` to reflect the pool and explain the space for free.

### 6. Limits
Four pools of equal brightness (`90%`) in four corners compete, and the focus is gone. A night room has one king of light. Every other source stays secondary, at half its intensity or less.

### 7. Taste test
> **Ask:** Does the night scene have one clear bright pool on the focus of the investigation, and readable character edges in the shadow?
>
> **Reject if:** 90% of pixels pile up in the dark lower third of the histogram with no lit focal point, or characters and walls vanish into black and force the player to raise screen brightness. Relight it.

## 26. Delete every light that has no job

**Use when:** you are cleaning up a 3D or 2D scene overloaded with cosmetic lights.

### 1. Human core
When a scene feels unfinished, the easy habit is to add 12 more lamps: blue neon here, a green bulb over a painting, a `Fill Light` in the corner, a glow on every screen. Each one steals attention and eats the shadows noir depends on.

### 2. In practice
- Run a `Solo Toggle Audit` on every lit scene. Switch off one source at a time and ask whether the clue got harder to read, the player's path broke, or the mood died. Three times no means delete the light.
- Cap active sources in one frame: one main focal light (`Key / Focal`), one faint edge light (`Rim / Separation`), and one source that exists in the world (`Practical Lamp / Window`). A fourth or fifth needs a written story reason.
- Give every light a visible or logical physical source (desk lamp, doorway, screen, a sign in the rain outside). `Floating Invisible Fill Lights` flatten objects and look fake.
- Prevent `Multi-Shadow Soup`. Shadows thrown in opposing directions make a detective's office look like a football field. Let one source cast hard shadows, or two that are clearly far apart.

### 3. Dead vs alive
- **Dead:** a suspect's apartment with 9 neon and colored decorative lamps, plus 4 hidden fill lights hung in the air so every corner is equally bright. The shadows are gone and the eye jumps between shiny spots that mean nothing.
- **Alive:** three justified lights. A cold slit through metal blinds draws bars on the wall, one table lamp lights the open letter, and a dim red glow blinks on the answering machine, where a message has not been heard.

### 4. In real games
- 80.lv's guide on [why lighting matters and how to improve it](https://80.lv/articles/lighting-in-3d-art-why-it-matters-how-to-improve-it/) and its article on [composing night scenes](https://80.lv/articles/working-on-lighting-and-composition-for-a-night-scene) explain that using few lights, each serving composition and story, separates polished work from amateur scenes loaded with cosmetic ones.
- Study the corridors and offices of *Lacuna* and *Shadows of Doubt*, and ask of each lit lamp whether it leads you to a door, reveals a face or guards a security camera's corner. Lamps that do one of these take part in the investigation.

### 5. In production
In Godot 4, sort all lights in the `Scene Tree` under a `Lights_Group` node with mandatory functional names: `Key_DeskClue`, `Rim_SuspectSilhouette`, `Practical_StreetWindow`. Treat any node called something like `OmniLight3D4` as suspicious in art and performance review. Removing decorative lights also raises `FPS` and reduces overlapping shadow problems in `Forward+` and `Mobile`.

### 6. Limits
Do not throw out `Bounce Light / GI` with the decorative lights. If you remove all fill in an engine with no indirect lighting (`SDFGI / LightmapGI`), shadows go solid black and objects lose volume. Use baked `LightmapGI` or a soft `ReflectionProbe` to let shadows breathe, and delete only the cosmetic local lamps.

### 7. Taste test
> **Ask:** Does every light in the frame have a specific job (lead to a clue, bring out a suspect's features, justify the mood), so that switching it off breaks the meaning?
>
> **Reject if:** you can switch off a third of the lights and the clue and composition hold up or improve. The scene was stuffed with decoration, so clean it.

## 27. Ground everything with contact shadows

**Use when:** characters or clues seem to float above tables and floors.

### 1. Human core
People judge where an object sits from the small dark line where it touches a surface, the `Contact Shadow / Grounding Shadow`. Remove it from under a shoe, a poisoned cup or the edge of a passport and the object becomes a sticker in the air. In a detective game that also confuses distance, size and the exact position of evidence.

### 2. In practice
- Give every 3D or 2D object a direct, sharp shadow at the meeting point (`Ambient Occlusion / Contact Shadow`) that fades over a short distance: `5–15cm` for furniture and characters, `2–6px` for papers and clues on a desk.
- In broad or flat, cartoon-like lighting, where long cast shadows are light or off, keep a soft oval `Blob / Grounding Shadow` attached to feet and objects, `30%–45%` darker than the surface below.
- On a 2D desk (`Deskscape`), tie the shadow to paper height:
  - Resting: tight and fine (`offset 1–2px`, `28%` opacity).
  - Lifted during a drag: wider, farther and softly blurred (`offset 4–8px`, `18%` opacity). On release it snaps back to the wood.
- Check small decisive objects (a bullet on the floor, a key, an envelope, an ink drop), so they do not look painted on the screen.

### 3. Dead vs alive
- **Dead:** a detective walks a corridor with no contact shadow. Too much `Bias Offset`, added to hide `Shadow Acne`, leaves 15 cm between foot and shadow. Glasses and clues look like pasted Photoshop cutouts.
- **Alive:** every shoe, overturned chair, envelope and dropped pistol rests on a rich contact shadow. You see at once that the pistol fell under the edge of the chair, and that the paper has weight.

### 4. In real games
- In [Game Developer's piece on refining Sable for readability](https://www.gamedeveloper.com/marketing/how-shedworks-refined-the-art-of-sable-in-pursuit-of-readability), contact shadows stand out as a basic way to anchor objects and characters in simplified, graphic styles. *Disco Elysium* holds its painted characters to the streets of Martinaise the same way.
- *Return of the Obra Dinn* freezes complicated deaths crowded with sailors, ropes and crates, so depth and the position of feet and guns depend on fine contrast at contact points. Lucas Pope explains on [PlayStation Blog](https://blog.playstation.com/archive/2019/10/17/lucas-pope-on-return-of-the-obra-dinns-art-style) that outlines drawn around shapes make 3D space much easier to understand.

### 5. In production
In Godot 4 3D, enable `SSAO` at medium quality and tune `Shadow Bias` carefully, so shadows do not detach from feet and small clues (`Peter-Panning`). Or put a soft contact shadow `Decal` under feet and static furniture, which is cheap and holds up even with low-resolution shadows. In a 2D desk game, give each draggable document a sibling `TextureRect / Panel` shadow whose position and opacity `Tween` over `0.06s` on pickup and `0.1s` on release.

### 6. Limits
A pitch-black, hard-edged shadow (`#000000` at 90% opacity) under every small object on a light floor looks like a table full of holes and overpowers the clue. Use a `Soft Falloff` and tint the shadow toward a dark mix of surface and ambient color.

### 7. Taste test
> **Ask:** Does every foot, piece of furniture and paper or metal clue sit on its surface with convincing weight, through a contact shadow with no air gap?
>
> **Reject if:** characters or clues seem to float because the contact shadow is missing or detached (`Peter-Panning`). Anchor them before approval.

## 28. Break a repeating pattern at the crime

**Use when:** you are composing a crowded crime scene and the odd clue has to stand out at once.

### 1. Human core
Rows of columns, shelves, chairs, planks or ward beds are your ally, because people spot a `Pattern Break` in a fraction of a second. Make the crime the one odd shape (a chair overturned in a tidy hall, an arm hanging out of a row of hammocks) and it shows even through half-closed eyes.

### 2. In practice
- Run the `Squint Test` (or `Gaussian Blur 8px`) on every crime scene. When detail is gone and only big light and dark masses remain, does the shape that carries the event still pull the eye?
- Build surroundings with calm, repeating direction (vertical books and columns, or horizontal planks and tables). Break the rhythm only at the crime, with a `Diagonal Break` or rare organic shape: a body fallen at an angle, a torn curtain, a tilted lamp.
- Check the `Pure Silhouette Read`. Fill the character or clue with black on white. Is it clear from the outline that they hold a rifle, are being stabbed, or hide an envelope behind their back?
- Do not repeat the anomaly. Overturn 8 chairs, tilt 6 paintings and scatter 12 books, and the anomaly becomes a new random pattern.

### 3. Dead vs alive
- **Dead:** a palace room with dozens of clashing sharp shapes, tilted angles and heavy ornament. Squint and it is gray tangle, with no victim, weapon or direction of movement.
- **Alive:** a long ship's berth with 14 hammocks in quiet parallel lines. In the middle, one with a cut rope drops at a steep angle. The detective sees it within half a second and wants to know why only that rope was cut.

### 4. In real games
- 80.lv's article [Environment Done Right: Geometry, Space, Light](https://80.lv/articles/environment-done-right-geometry-space-light/) details how the `Squint Test`, massing and the rare shape separate messy composition from one that leads the eye. [Game Developer's article on design principles in level art](https://www.gamedeveloper.com/art/applying-the-elements-of-design-and-principles-of-design-in-level-art) supports it with rhythm and its breaks.
- In *Return of the Obra Dinn* and *The Case of the Golden Idol*, strong death scenes cut a hard `Silhouette` into an orderly pattern: one man shaking in a row of guests who sit still, or a sea creature whose curved arms invade the repeating geometry of the deck.

### 5. In production
Add a quick check to the `Blocking / Greybox Phase`, before any texture. In Blender or Godot, switch to an `Unlit / Flat Silhouette` view or put a `Blur 8–10px` filter on the main camera shot. If the break does not stand out in `Greybox`, no `4K` texture will save it. Change furniture and camera angle first.

### 6. Limits
If every room is in military order with one overturned object in the middle, the player sees the trick by the second chapter. Vary the break: direction (a diagonal among verticals), size (a large void in a crowd), or human posture (one person looking away from everyone else).

### 7. Taste test
> **Ask:** Under the squint test (or `8px` blur), does the pattern-breaking shape stand out clearly on the intended story focus?
>
> **Reject if:** the masses dissolve into evenly clashing mess, or the key event merges with the repeating background. Rearrange from `Greybox`.

## 29. Light the city ordinary, then slightly wrong

**Use when:** you are making contemporary psychological noir that mixes suffocating daily life with hidden unease.

### 1. Human core
Loud strangeness (winged monsters, laser portals) wears off, and gray realism never starts. What stays with players is the tension between them (`The Mundane vs. The Uncanny`): pale coastal morning light on a trash can and a familiar grocery, and in one second-floor window, a sick yellow glow.

### 2. In practice
- Spend 80% of the lighting on ordinary, unheroic reality: flat wet overcast, a slightly flickering grocery fluorescent, a dim stairwell bulb, shy winter afternoon sun. This makes the player believe the world.
- Spend 20% on a `Localized Uncanny Accent`: broken disco light on a rotting corpse, a strange sulfur or purple glow leaking from an abandoned cellar, light unnaturally still in an empty church while a storm rages outside.
- Tie lighting to state of mind and progress. Everyday places stay cold and honest. As the detective nears the trauma or the buried political secret, shift the grade by an unnoticed `5%–10%` toward feverish warmth or sick green.
- Keep tangible daily details inside the strange light: plastic coffee cups, garbage bags, worn elevator buttons, wet receipts. The trivial beside the sacred or terrible is what gives the chill.

### 3. Dead vs alive
- **Dead:** either a gray `Google Street View` copy in flat sun that raises no curiosity, or a cyber-fantasy city drowned in purple fog and supernatural neon with no human roots.
- **Alive:** a dirty backyard in familiar gray coastal daylight, tired snowflakes falling. A body hangs from a dead tree in shiny ceramic boots. In the hostel next door one window glows weak amber, homely and nauseating.

### 4. In real games
- ZA/UM artist Kaspar Tamsalu tells [MCV/DEVELOP](https://mcvuk.com/business-news/we-knew-immediately-that-we-needed-to-make-a-game-with-a-striking-and-unique-look-to-accompany-the-writing-a-look-that-would-balance-the-mundane-with-the-unfamiliar-and-strange-the-art/) that the team knew at once *Disco Elysium* needed a striking, unique look to go with the writing, one that balanced the ordinary with the unfamiliar and strange. You see it where the worn, realistic streets of Martinaise meet dreamlike touches such as the Pale and the church on the coast.
- *Pentiment* also sets the familiar daily light of a Bavarian village (bakery, field, monastery) beside sharp, strange visuals in its mind palace and nightmare scenes.

### 5. In production
In Godot 4, use `Environment` files or `Area3D` zones that blend (`Lerp` over `1.5–2.5s`) with no sudden cut. Keep a calm everyday `DirectionalLight3D` as the base for the whole city. At key trauma or mystery locations, add local sources in slightly strange hues (`#8E6FA8`, `#C2B954`, `#488A7E`) that reflect on ordinary worn materials (`Concrete / Rust / Wet Asphalt`).

### 6. Limits
If strangeness fills 80% of every street, the eye adjusts within ten minutes and it becomes fantasy decor. The `Uncanny` depends on economy. It unsettles only because it comes out of a world that looks like our own streets.

### 7. Taste test
> **Ask:** Does the city combine worn, touchable daily life with local lighting anomalies that raise unease and questions, without sliding into loud fantasy?
>
> **Reject if:** the city is a dull ordinary street with no psychological tone, or an exaggerated neon or fantasy world with no everyday detail. Rebalance the dose.

## 30. Show passing years in the architecture

**Use when:** the player revisits the same place across chapters or years, and a cover-up or erased history has to show.

### 1. Human core
Old buildings are written over like a `Palimpsest`. Murals get whitewashed, and a name is chiseled off to hide a family's shame. When the player returns years later and finds their own verdict in the paint, the building has become a witness.

### 2. In practice
- Give every key revisited location two or three physical `Temporal Layers`:
  - Historical base: traces older than the story (columns ruined in an old revolution, a faded, painted-over mural, unrepaired bullet holes).
  - Investigative present: current use trying to cover the past (new wallpaper on a cracked wall, a company sign that does not quite hide the old letters).
  - `Post-Verdict Evolution`: after years or a wrong verdict, a window is boarded up, a memorial stands for an executed innocent, or a mural wears away and shows an old truth.
- Use small material contradictions as direct evidence: bright fresh paint on one square of wall, a floor tile with cleaner cement than its neighbors, one name scraped from a stone list of founders.
- Tie change to the player's memory. Skip the "7 years later" text. Walk them past the bakery where they once ate, its sign broken, half its windows shut, a new mural showing what they did.

### 3. Dead vs alive
- **Dead:** a black screen says "10 years later." Every wall, bench, sign and lamp in the square is identical to the pixel.
- **Alive:** you return seven years after sending someone to the guillotine. A new mural covers the wall where the old argument took place. Frost cracks have opened the plaster and show the edge of a Roman carving.

### 4. In real games
- In *Pentiment*, Josh Sawyer and Obsidian built the Bavarian village of Tassing as a living `Palimpsest` across 25 years of story. Murals are covered and reworked, buildings go up or are abandoned, and your accusations show in its graves and archives. Sawyer says in [Game Developer's article on small storytelling](https://www.gamedeveloper.com/design/the-value-of-small-storytelling-in-obsidan-s-next-rpg-pentiment) that handing over an accused person changes parts of the story across the years, and in [the piece on its fonts](https://www.gamedeveloper.com/design/pentiment-director-explains-how-going-all-in-on-fonts-helped-elevate-the-medieval-detective-rpg-) that the text was designed to feel like being inside a living illustrated book.
- In *Disco Elysium*, bullet holes left from the revolution decades earlier, rusty docks and layers of peeling billboards record a political history older than the detective's arrival.

### 5. In production
Do not build three separate maps and triple the cost. In Godot 4, keep one `BaseArchitecture` and add switchable layers on top: `Decals` for cracks, painted-over areas and bullet holes, and an `EraState_Act1 / Act2 / Act3` node that shows or hides 5 to 8 meaningful changes (a mural, sign, boarded window or memorial) driven by the player's decisions (`WorldFlags`).

### 6. Limits
If the player no longer recognizes the place, the comparison is lost. Keep 75% to 80% of the familiar structure fixed, so the changed 20% stings: this is the same wall, and they painted over the name.

### 7. Taste test
> **Ask:** On returning after time or a fateful decision, can the player read the change or the cover-up from cracks, painted-over areas and altered architecture, without a text screen?
>
> **Reject if:** the hall or street comes back identical with no physical trace of time or decisions, or has changed so completely that it no longer connects to the player's memory.
