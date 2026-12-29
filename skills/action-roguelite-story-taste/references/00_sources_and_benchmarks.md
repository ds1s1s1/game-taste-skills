# Action roguelite with story: audience, benchmark games, and sources

Read this file when you are choosing a whole game concept in this genre, or when you need to check where a claim in the pillar files comes from.

## 1. Who plays this and what they pay for

This covers story-rich action roguelites, metroidvanias, and exploration games. The points below are drawn from reading Steam reviews of games such as *Hades*, *Hollow Knight*, *Nine Sols*, *Dead Cells*, and *Katana ZERO*. These players do not buy a long content list. They buy combat that feels good in the hand, inside a world that feels inhabited.

- **Instant response.** Players praise controls as "crisp" and "responsive": a dash, parry, or pogo happens the moment they mean it. Hit-stop, sound, and recoil show that the sword met a body with mass.
- **Fair difficulty.** They accept dying often, and even ask for it, as long as each death comes from misreading the enemy's telegraph and not from the camera or an animation lock. Getting back into the fight must be immediate.
- **Discovery they do themselves.** They dislike long tutorial text and characters who describe what is already on screen. They want to piece the tragedy together from architecture, lighting, silent objects, and short dialogue with subtext.
- **A world that notices them.** In roguelites especially, characters remember how the player died, bosses change their mockery and respect from one meeting to the next, and a warm hub makes a defeated player want the next line instead of quitting.

## 2. Benchmark games

| Game | What players love | What to learn from it |
| :--- | :--- | :--- |
| **Hades** (Supergiant Games) | Dying means going home, to a troubled Olympian family that reacts to small details of the run. | Use death to move the story, backed by a contextual dialogue matrix. Pay every defeat with a story beat. Build synergies (*Duo Boons*) that change how you play, not only the numbers. Use a saturation hierarchy to keep fights readable. |
| **Hollow Knight** (Team Cherry) | A fallen insect kingdom that feels larger and older than the player. Combat blends into movement, and history is told through silence, architecture, and scars. | Few tools, tightly linked systems. *Soul* is shared between healing and spells, so it pushes the player to be bold. The pogo joins platforming and combat. Geographic layers and parallax give scale without speeches. |
| **Nine Sols** (Red Candle Games) | Revenge against mercy in a Taopunk world, with strict rhythmic parrying and a wounded story about guilt and siblings. | Make defense aggressive. There is no contact damage, and a precise parry becomes *Qi* that feeds a *Talisman* explosion. Give bosses a cause of their own. Color-code parryable and unparryable attacks without ambiguity. |
| **Katana ZERO** (Askiisoft) | Fast cyberpunk noir: one-hit kills beside the collapse of a hero addicted to a time drug, told through tense therapy sessions. | Put action inside dialogue. The interrupt system keeps the player's hands and mind engaged during story scenes, and instant restarts turn rooms into timing puzzles. |
| **Dead Cells** (Motion Twin) | Speed and momentum. Every weapon has its own weight and flavor, in colorful pixel art with live lighting. | Smart constraints and three strict contrast layers: soft background, medium terrain, threats at maximum saturation. Avoid gray fantasy mud. Add quick telegraph cues and hybrid dynamic lighting. |
| **Celeste** (Maddy Makes Games) | A hard climb that is also an honest story about living with anxiety, with neither the challenge nor the kindness watered down. | Forgiving controls (coyote time, input buffering, corner correction), instant retry, each room as a quick puzzle, and state shown on the body (hair color for the dash). |
| **Ori and the Will of the Wisps** (Moon Studios) | A painful, luminous tale with acrobatic air movement, music, and a shape language inspired by *Studio Ghibli*, with little talk. | Make bosses and escape chases test the newest movement abilities. Break an analogous palette with one sharp danger color, and guide the eye with light. |
| **Hyper Light Drifter** (Heart Machine) | A wordless story about a hero bleeding from a fatal illness among the corpses of technological giants, with interpretation left to the player. | Tell tragedy with pictograms, landmarks frozen at the moment of disaster, and a cough built into the mechanics. Pair it with a sharp dash that demands precision. |
| **Blasphemous** (The Game Kitchen) | A baroque religious nightmare drawn from Andalusian heritage and the religious art of Seville, where ugliness, beauty, and penance form one identity. | Start from one specific real culture instead of copied fantasy. Design a boss from its story role first. Keep some mystery on purpose. |
| **Tunic** (Isometricorp / Finji) | The childhood wonder of leafing through a game manual in a language you cannot read, then finding that the world and the interface are one puzzle. | Progress through knowledge, with the UI as a physical artifact. Use the manual, shadows, and hidden angles of the isometric view for both story and play. The best reward is learning that you had the ability all along. |

*Hotline Miami* is a complementary reference for instant restart on `R`, for syncing music with aggression, and for questioning the pleasure of violence in fast action games.

## 3. Why imitators die

Many projects in this genre look fine in the trailer, then collect quick refunds and negative Steam reviews because they copied the surface. The eight usual causes:

1. **Spreadsheet design instead of weight.** Sixty weapons share the same moves with different numbers and colors, with no hit-stop, stagger, or sharp sound. The player feels they are hitting air that subtracts from a health bar.
2. **Bolted-on systems.** Stamina, parry, roll, magic, and crafting are included because famous games have them, and none feeds another. Compare hits feeding *Soul* in *Hollow Knight*, or parries feeding *Qi* in *Nine Sols*.
3. **Visual noise.** Background, hero, and enemy projectiles share the same saturation, so players die without knowing which pixel killed them. This angers reviewers fast.
4. **Lifeless procedural rooms.** Random rectangles get enemies thrown into them with no rhythm, terrain interaction, or breathing rooms. The roguelite becomes a repeated chore list.
5. **Animation lock or floaty physics.** Either a long attack animation blocks any answer to a sudden hit and feels unfair, or slippery physics without an input buffer or coyote time makes jumping and fighting awkward.
6. **Treadmill meta-progression.** Players repeat 15 dull runs to buy "+5% damage" and pass an artificial wall. Progress should give transformative builds or real story movement that justifies each attempt.
7. **Exposition dumps in one uniform voice.** The action stops for three paragraphs of ancient history, or every character speaks in the same balanced rhetoric and states feelings outright, with no subtext or vocal fingerprint.
8. **Cluttered UI and wooden Arabic.** An exploration game is buried in numbers and arrows, or its Arabic is a literal translation in stiff newsreader language, with gender errors and text cut off by its boxes.

## 4. Sources

### Gameplay (`gameplay`)

1. **[The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)**, Game Developer.
   Summarizes Sébastien Bénard's GDC 2019 talk: permadeath as a choice dictated by limited art resources, death as progress, and a very short gap between runs. Hidden leniency in the player's favor (last-moment jumps, direction correction in tight spots) let the team design harder encounters.
2. **[The Hypnotizing Simplicity of Hollow Knight's Combat](https://medium.com/@roryhoeschen/the-hypnotizing-simplicity-of-hollow-knights-combat-a60f820fd433)**, Medium.
   Analyzes why combat with a deliberately small toolset holds attention: the mental load moves from combo inputs to reading telegraphs, positioning, and the pogo. *Soul* closes the loop between aggression and survival.
3. **[The Hidden Genius Behind Hollow Knight's Terrain Design](https://ludonauta.itch.io/platformer-essentials/devlog/1084669/the-hidden-genius-behind-hollow-knights-terrain-design)**, Itch.io devlog.
   Analyzes Team Cherry's decision to leave out platforms you can jump through from below. Every surface is solid and predictable, vertical routes are deliberate, and each movement ability (*Monarch Wings*, *Mantis Claw*) opens places that were fully closed.
4. **[Video: The Level Design of Celeste](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-)**, Game Developer (GDC).
   Maddy Thorson's GDC 2017 talk on designing very hard platforming levels, making each area mechanically different, the tools for arranging the sprawling area maps that make up the mountain, and weaving story elements into the world.
5. **[Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690)**, Medium.
   An analytical review. It argues that *Nine Sols* takes from *Sekiro* the principle that mastery comes from the player and not from progression systems, that bosses are both skill tests and thematic stops, that Yi's relationship with his sister is the emotional spine, and that the simple art style helps readability in combat.

### Story (`story`)

6. **[How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death)**, Game Developer.
   Reports Greg Kasavin's comments from a *Rock Paper Shotgun* interview: taking the sting out of dying and restarting was an explicit early goal. The game watches the player's situation during a run (low health, for example) and picks from pre-written events, inside a nonlinear structure developed in Early Access.
7. **[Roguelikes and Narrative Design with Hades Creative Director Greg Kasavin](https://www.gamedeveloper.com/design/roguelikes-and-narrative-design-with-i-hades-i-creative-director-greg-kasavin)**, Game Developer.
   A podcast summary with quotes: starting from an immortal hero who carries knowledge between attempts, bosses who remember who won, systems that soften the difficulty wall for people who want to finish the story, and his fondness for unnecessary things that make a game special.
8. **[Hades: Greg Kasavin Breaks Down Supergiant's Unique Approach to Narrative](https://www.screenhub.com.au/news/features/hades-greg-kasavin-breaks-down-supergiants-unique-approach-to-narrative-262459-1429512/)**, ScreenHub.
   An interview about making the player feel that characters notice small changes in their path and care, as in real relationships. It also covers why characters are aware of the death cycle, and how the narrator adds information the player cannot get elsewhere instead of explaining what is already clear.
9. **[Hollow Knight, Metroidvanias, and Storytelling](https://mechanicsofmagic.com/2023/05/29/hollow-knight-metroidvanias-and-storytelling/)**, Mechanics of Magic.
   A post from a game design course. The opening inscriptions suggest a thriving kingdom while the dark tunnels say the opposite, and music and hostility raise the question of what happened here. It notes that the story hides behind the size of the map and particular items and characters, so players who do not dig miss much of it.
10. **[Hyper Light Drifter and a World Without Words](https://medium.com/@thepirakaslayer/hyper-light-drifter-and-a-world-without-words-1920ea8148d6)**, Medium.
    Studies how the game builds a personal and world-scale tragedy without a line of text, using pictograms and the ruins of a technological war. The silence draws in the player's imagination and turns them into a sympathetic archaeologist.

### Dialogue and writing (`dialogue`)

11. **[Dive Into the Dialogue of Hades at GDC 2021](https://www.gamedeveloper.com/audio/dive-into-the-dialogue-of-i-hades-i-at-gdc-2021)**, Game Developer.
    A news item announcing Greg Kasavin and Darren Korb's GDC 2021 session: how a huge script was refined for voice production, where narrative design meets audio engineering, and how Early Access helped shape the story.
12. **[How Katana ZERO Brought Action Into Cutscenes](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes)**, Rock Paper Shotgun.
    Explains how Justin Stander created the timed interrupt dialogue system so the player does not become a bored spectator during story scenes. Rudely interrupting or waiting patiently to hear the secret works as both tension and characterization.
13. **[8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue)**, Game Developer.
    Covers compression, a distinct voice per character, implied meaning even in passing lines, and respect for a player distracted by action. Useful as a check for flat, repetitive writing.
14. **[Arabic Game Localization: Dialects, Directionality, and Cultural Sensitivity](https://locpick.com/blog/arabic-game-localization-dialects-directionality-cultural-sensitivity)**, LocPick.
    Covers the split between stiff formal Arabic and spoken dialects, gender and dual forms, and right-to-left text. It explains why literally translated dialogue sounds like a news bulletin unless it is written with cultural and linguistic awareness.
15. **[Arabic Game Localization Guide](https://www.localizedirect.com/posts/arabic-game-localization/)**, LocalizeDirect.
    Practical guidance: give translators time with the game and context that shows each character's gender, plan for bidirectional text, joined letters, diacritics, and Arabic line length, know when dialect is more truthful than formal Arabic, and test with native speakers.

### Color, UI, and environments (`visuals_ui_env`)

16. **[Art Design Deep Dive: Giving Back Colors to Cryptic Worlds in Dead Cells](https://www.gamedeveloper.com/production/art-design-deep-dive-giving-back-colors-to-cryptic-worlds-in-i-dead-cells-i-)**, Game Developer.
    Motion Twin explains rejecting muddy dark-fantasy colors and building a three-layer hierarchy: a quiet blended background, terrain at medium contrast, and threats at maximum saturation and brightness. The hierarchy protects reaction speed in crowded action.
17. **[Art Design Deep Dive: Using a 3D Pipeline for 2D Animation in Dead Cells](https://www.gamedeveloper.com/production/art-design-deep-dive-using-a-3d-pipeline-for-2d-animation-in-i-dead-cells-i-)**, Game Developer.
    Thomas Vasseur describes making animation from simple 3D models exported frame by frame with normal maps and cel shading, using as few frames as possible plus effects that carry the force. Retiming an attack or adding a piece of armor takes minutes.
18. **[Where Colour Meets Design: Colour Palettes and Game Design](https://www.gamedeveloper.com/design/where-colour-meets-design-colour-palettes-and-game-design)**, Game Developer.
    Treats color as a gameplay tool, citing *Ori*'s analogous palettes broken by highly saturated danger and interaction colors that guide the eye. Good color choices can replace blunt visual prompts.
19. **[Hades II Art Direction: What Supergiant Changed](https://www.artstation.com/retrostyle-games1/blog/EKppq/hades-ii-art-direction-what-supergiant-changed)**, ArtStation.
    Studies Jen Zee's art direction in *Hades* and *Hades II*: the hero and their projectiles stay at the top of the saturation hierarchy, detailed backgrounds drop in contrast, and the palette shifts with the hero's identity and the mood of the story.
20. **[Breakdown: Hollow Knight's Art Style](https://80.lv/articles/breakdown-hollow-knights-art-style)**, 80.lv.
    A short news item pointing to a video analysis and quoting one of the developers on the animation budget, attacks with a single anticipation frame followed by follow-through, and backgrounds moved by code. Colors were often chosen because they looked good and were easy to tell apart.
21. **[Hollow Knight Interface Design Analysis](https://champicky.com/2022/03/23/hollow-knight-interface-design-analysis/)**, Champicky.
    Analyzes the Gothic-inspired ornament of the logo, menus, and dialogue boxes, dialogue arrows cut from cathedral spires, beetle-shell decoration, and shopkeepers' heads on their windows. It describes the design as clean, simple, and hand-drawn.

### Characters (`character`)

22. **[Breathing Life into Greek Myth](https://www.gdcvault.com/play/1026975/Breathing-Life-into-Greek-Myth)**, GDC Vault.
    Summary of Greg Kasavin and Darren Korb's GDC talk on *Hades* dialogue: finding distinct voices for a mythological cast, recording, processing, and implementing more than 22,000 lines, and how Early Access helped the narrative.
23. **[Nine Sols: How We Brought a Taopunk World to Life](https://news.xbox.com/en-us/2024/09/27/nine-sols-how-we-brought-a-taopunk-world-to-life/)**, Xbox Wire.
    Red Candle Games on the Taopunk look: the difficulty of joining Taoism with cyberpunk, a parry system inspired by *Sekiro*, art influenced by *Akira* and *Ghost in the Shell*, and a mix of Eastern and modern instruments.
24. **[Boss Design ft. Blasphemous](https://snoukdesignnotes.blog/2021/06/30/boss-design-ft-blasphemous/)**, Snouk Design Notes.
    A long breakdown of the boss Esdras that begins by asking why the game needs this character at all. It then covers presentation, fighting style, tools, pacing, skill tests, and feedback, and openly criticizes his repetitive moves.
25. **[Blending Art and Music with Ori and the Will of the Wisps](https://www.cgmagonline.com/interviews/blending-art-and-music-with-ori-and-the-will-of-the-wisps/)**, CGMagazine.
    An interview with lead artists Daniel van Leeuwen and Jeremy Gritton: taking apart the first game (strongly influenced by *Studio Ghibli*) to understand its shapes and composition, joining sound and image in *Mouldwood Depths*, footsteps that follow the surface material, and letting the player control *Ku* to build attachment.
26. **[Katana ZERO Developer Justin Stander Interview](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)**, Red Bull.
    Behind the scenes on Zero, a character split between extraordinary combat power and psychological collapse and addiction, and on how that contradiction became tense pacing in movement and dialogue.

## 5. Extra links cited in the pillar files

Cited in one or more entries but not annotated above.

- [Interview with ” The Game Kitchen”, the Spanish team behind the dark metroidvania Blasphemous R](https://darkrpgs.home.blog/2019/09/20/interview-with-the-game-kitchen-the-spanish-team-behind-the-dark-metroidvania-blasphemous/) (pillars: 02, 03, 04)
- [GDC Vault - (301) Game Writing Tutorial](<https://gdcvault.com/play/1015167/(301)-Game-Writing>) (pillars: 03)
- [Nine Sols Review: Sekiro-Inspired Combat Meets Taopunk Art](https://indiegamesdevel.com/nine-sols-review-a-no-compromise-action-platformer-of-art-and-discipline/) (pillars: 01, 04)
- [Nine Sols - An Interview with Red Candle Games - Into Indie Games](https://intoindiegames.com/features/nine-sols-an-interview-with-red-candle-games/) (pillars: 02)
- [Challenges of Games Localization into Arabic](https://localization.saudisoft.com/of-games-localization-into-arabic/) (pillars: 03)
- [Walking Through Ruin: Story, Space, and Cyclical Tragedy in Hollow Knight](https://medium.com/@anknguyen21/walking-through-ruin-story-space-and-cyclical-tragedy-in-hollow-knight-3bcaac4e53f6) (pillars: 02, 05)
- [The Visual Storytelling of Hyper Light Drifter](https://medium.com/@channelthecuz/the-visual-storytelling-of-hyper-light-drifter-c29570c4be4a) (pillars: 02, 04, 05)
- [Katana ZERO and the Metalanguage of Violence](https://medium.com/@jpnogueira/katana-zero-and-the-metalanguage-of-violence-675929b4547e) (pillars: 01, 02, 03)
- [How Language Barriers and Cultural Influences Led to Blasphemous 2](https://store.epicgames.com/news/how-language-barriers-and-cultural-influences-led-to-the-creation-of-blasphemous-2), Epic Games (pillars: 02, 03, 05)
- [A step-by-step guide to game localization](https://www.gamedeveloper.com/business/a-step-by-step-guide-to-game-localization) (pillars: 03)
- [Hades: Fast Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) (pillars: 01, 03, 04)
- [Q&A: Designing the gorgeous metroidvania Ori and the Will of the Wisps](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-) (pillars: 01, 04)
- [How 'Ori and the Will of the Wisps' blends art and music to perfection](https://www.inverse.com/gaming/ori-will-of-the-wisps-interview) (pillars: 01, 02, 04, 05)
- [A Step-by-Step Guide to Game Localization | Keywords Studios Limited](https://www.keywordsstudios.com/en/about-us/news-events/news/a-step-by-step-guide-to-game-localization/) (pillars: 03)
- [The strongest Metroidvania since Hollow Knight came from the least likely developer](https://www.pcgamesn.com/nine-sols/interview) (pillars: 02, 03, 05)
