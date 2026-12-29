# Noir detective and desk mystery: audience, benchmark games, and sources

Read this file when you are choosing a whole game concept in this genre, or when you need to check where a claim in the pillar files comes from.

## 1. Who plays this and what they pay for

This covers noir detective games, pure deduction, and desk, archive, interrogation, and document-inspection games. The audience wants neither random puzzles nor an interactive film where buttons finish the scene.

- **The "Aha!" moment belongs to them.** They want to be the detective, not to watch a hero deduce for them through glowing `Detective Vision`. In VaporLens analyses of Steam reviews for [Obra Dinn](https://vaporlens.app/app/653530/return_of_the_obra_dinn), [Golden Idol](https://vaporlens.app/app/1677770/the_case_of_the_golden_idol), and [The Roottrees are Dead](https://vaporlens.app/app/2754380/the_roottrees_are_dead), tight, fair deduction and the detective fantasy are at the top of what gets praised.
- **A desk they can feel.** Paper that drags and piles up, a stamp that hits the passport, a 1990s CRT, and a cork board with string make the `Diegetic UI` the place where play happens.
- **Moral weight without a retry screen.** Stamping the wrong passport in *Papers, Please*, accusing someone on incomplete evidence in *Pentiment*, or handing in a wrong case sheet in *Lacuna*, and then living with the result, puts the player's judgment and conscience to the test.
- **Human voices in a noir you can read.** They want subtext, voices separated by class and psychology, and suspects with real flaws. They like rain, shadow, urban fatigue, and a single desk lamp as long as faces, stamps, and evidence stay legible. Complaints in [VaporLens for Obra Dinn](https://vaporlens.app/app/653530/return_of_the_obra_dinn) mention eye strain and faces that are hard to tell apart.

## 2. Benchmark games

| Game | What players love | What to learn from it |
|---|---|---|
| **Papers, Please** | Moral tension between feeding your family and showing mercy, under the pressure of a chaotic bureaucratic desk. | Make the paper and stamp enjoyable on their own. Add one rule per day. Give an instant citation for a mistake and a painful, delayed effect in the newspaper. |
| **Return of the Obra Dinn** | Cold reasoning: matching the faces, accents, and sleeping places of sixty people from fragments of the moment of death, with no help. | `Batch Validation` in threes kills guessing. Cross-referencing evidence through the book makes each deduction the player's own. |
| **The Case of the Golden Idol** | Taking apart a frozen crime scene and turning careful observations into sentences that overturn your understanding of a conspiracy spanning decades. | Separate `Exploring vs. Thinking`. Set the complexity ceiling through repeated testing. Give partial feedback. |
| **Disco Elysium** | A funny, painful human breakdown, talking with fragments of your collapsed mind in a city soaked in the legacy of a failed revolution. | Make failure and fragility enjoyable (`Failing Upwards`). Turn skills into quarreling voices. Paint portraits that reflect psychological distortion. |
| **Her Story** | Diving freely into an old police archive and assembling the timeline of a lie in your own head, with no linear stages. | Reveal who early and make why the real question. Use changes in performance, clothes, and gestures to date a nonlinear story (`Stateless Story`). |
| **The Roottrees are Dead** | The late-night research rabbit hole: a 1998 internet browser and scraps of newspapers and magazines to solve a wealthy family tree. | Make archive curiosity the main mechanic. Balance difficulty with graded hints and batch validation, without spoiling the moment of realization. |
| **Ace Attorney** | Courtroom theater: pressing a small gap in an arrogant opponent's testimony until the mask breaks into hysterical animation. | Design a `Press & Present` loop. Keep active evidence within working memory. Give the opponent a habit that stops when they are cornered. |
| **Overboard!** | A sly reversal of Agatha Christie: you are the killer, with eight hours to frame someone else before the ship docks. | An inverted crime in a tight time loop teaches systemic dialogue, where others use your words and earlier lies against you. |
| **Pentiment** | The weight of living in a village that knows its people's secrets, then being forced to send one of them to execution on incomplete evidence. | A small social investigation across generations is stronger than a save-the-world plot. Dynamic typography gives characters voice and class without voice acting. |
| **Lacuna** | Quiet science-fiction noir with no retries and no silly inventory puzzles. Your decision is filed and the story moves on. | Drop item-combination puzzles in favor of `Case Sheets`. Let dialogue be heard once, with `Failing Forward`. |

For open simulation, *Shadows of Doubt* is the reference for combining a simulated world, a cork board, and red string, and for the danger of procedural complexity getting out of hand.

## 3. Why imitators die

1. **The character deduces instead of the player (`Detective Vision`).** The player presses a button, footprints glow, and the hero mutters the conclusion. That is a disguised walking corridor. Complaints in design discussions and Steam reviews say it kills any feeling of being clever.
2. **Guessing what the writer was thinking (`Mind-Reading Logic Leaps`).** The game makes unfair leaps, or offers vague evidence with other logical readings that it ignores. Vague logic or misleading evidence recurs among the main irritations in VaporLens reviews of [CaseCracker](https://vaporlens.app/app/1723260/case_cracker.md), [Sherlock](https://vaporlens.app/app/241260/sherlock_holmes_crimes_and_punishments), and [Roottrees](https://vaporlens.app/app/2754380/the_roottrees_are_dead).
3. **Endless retries (`Brute-Force Retry Loop`).** Mistakes cost nothing, or the system lets the player try every name and every clue until the bell rings. The investigation becomes random button pressing.
4. **A dead desk (`Sterile Spreadsheet Desk`).** *Papers, Please* is imitated with fixed button windows and cold text tables: no dragging, no turning pages, no weight in the sound, no mechanic that changes each day. It becomes data entry, refunded before two hours pass.
5. **Plastic dialogue (`Exposition-Heavy Plastic Dialogue`).** Characters announce that they are afraid because they are hiding a secret, or recite a full biography with no `Subtext`, all in the same neutral tone. The player can skip everything and lose nothing.
6. **Muddy noir (`Illegible Muddy Noir`).** A dark mood is confused with total darkness, or `Dithering` and noise are overdone until the player cannot make out a face, a stamp, or an interactive object. See [Lucas Pope on Obra Dinn](https://blog.playstation.com/archive/2019/10/17/lucas-pope-on-return-of-the-obra-dinns-art-style).
7. **A rushed ending (`Rushed Final Act`).** One of the most repeated Steam complaints about detective games, clearly visible for [Golden Idol](https://vaporlens.app/app/1677770/the_case_of_the_golden_idol) and [Kill The Shadow](https://vaporlens.app/app/2660230/kill_the_shadow). The first two hours build an intriguing puzzle, then the last ten minutes hurry the solution or throw in a twist nobody planted.
8. **Machine localization that breaks the evidence (`Broken Mystery Localization`).** In a detective game one word can be a clue. A literally translated pun, the killer's gender leaking through Arabic masculine and feminine forms, broken letters, or bad RTL can spoil the whole case. Bad translation appears among the top complaints even for [Golden Idol on VaporLens](https://vaporlens.app/app/1677770/the_case_of_the_golden_idol).

## 4. Sources

### Gameplay and deduction systems

1. **Papers, Please devlog, Lucas Pope (TIGSource): [page 0](https://dukope.com/devlogs/papers-please/tig-00/) and [page 5](https://dukope.com/devlogs/papers-please/tig-05/)**
   Pope documents how the first version, with fixed documents you clicked on, felt somewhat lifeless, so he replaced it with drag and drop on the desk, which felt closer to inspecting real papers. On page 5 he says the game without instant mistake slips (`Citation`) is broken and not fun. On page 4 he mentions introducing a new mechanic almost every day at the start.
2. **[How The Case of the Golden Idol Used Frequent Testing to Improve Its Mystery Solving](https://www.gamedeveloper.com/business/-the-case-of-the-golden-idol-i-used-frequent-testing-to-improve-its-mystery-solving)**, Game Developer.
   Andrejs Klavins, one of the two brothers who made the game, says they brought in testers (friends, then the publisher's team) as early as possible with simple prototypes. They relied on test interviews and on watching what players did and said, not on quantitative data, and removed any clue that let the player skip steps of deduction.
3. **[How the Golden Idol Developers Made One of the Decade's Best Detective Games Twice](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/)**, Thinky Games.
   The developers used two expansions to test the foundations of the first game and reached a `Roof of Complexity`, past which puzzles are neither fun nor practical. The second game replaced the fixed "thinking" screen with pop-up windows added when needed.
4. **[What Makes a Great Detective Game?](https://gmtk.substack.com/p/what-makes-a-great-detective-game)**, Mark Brown (GMTK).
   Divides detective games into deduction, contradiction, and investigation. It then analyzes the design of the `Tester`: how the game asks players to prove they understood without leading questions or room to guess, which *Obra Dinn* does very well.
5. **[Building The Roottrees are Dead](https://eviltrout.com/blog/2025-01-27-building-the-roottrees/)**, Evil Trout (Robin Ward).
   The developer of the Steam version explains its technical build: about 90,000 words to search on a fake internet, highlighting that sends any text from the computer or evidence to the notebook and links back to its source with a click, the logic that locks correct slots in the family tree, and a tool for cropping portraits from evidence.
6. **[Making a True Detective Game in Shadows of Doubt](https://www.gamesindustry.biz/making-a-true-detective-game-in-shadows-of-doubt)**, GamesIndustry.biz.
   Cole Jefferies describes a simulated city whose citizens live independently of the player, with several ways to investigate (fingerprints, security cameras, call tracing, interrogation). He needed safeguards to keep every case solvable: the killer always leaves fingerprints at the scene, and kills again if the player is slow, which produces more evidence.

### Story and mystery narrative

7. **[Detective Game Design: Puzzles vs. Story (Lacuna Devlog)](https://www.gamedeveloper.com/design/detective-game-design-puzzles-vs-story-lacuna-devlog-)**, Game Developer.
   DigiTales explains that forcing retries until the player is right destroys story tension and invites blind guessing. Their answer in *Lacuna* is to file the case sheet right or wrong and carry on with the consequences (`Failing Forward`), let each conversation be heard once, and remove item-combination puzzles.
8. **[The Value of Small Storytelling in Obsidian's Pentiment](https://www.gamedeveloper.com/design/the-value-of-small-storytelling-in-obsidan-s-next-rpg-pentiment)**, Game Developer.
   The team puts small story moments in one community over 25 years ahead of huge choices that affect whole civilizations. Director Josh Sawyer wants a mystery where the player may never know the killer and accuses on a best guess. The accused's family and acquaintances remain, and elements of the story change.
9. **[How to Get Away with Murder in Overboard!](https://web.archive.org/web/20240918053416/https://www.gamedeveloper.com/design/how-get-away-murder-overboard)**, Game Developer (archived).
   Jon Ingold (Inkle) on building an inverted detective story: the player is the culprit, arranging an alibi and framing someone else in a short, replayable loop. The systemic lesson is that other characters pick up your earlier lies and use your own words against you at the decisive moment.
10. **[Her Story Review & Non-Linear Narrative Craft](https://www.theguardian.com/technology/2015/jun/25/her-story-review-narrative-video-game)**, The Guardian.
    Analyzes how *Her Story* breaks linear structure by giving the player a simple search bar over an archive of 1994 police interview videos, with no stages or forced order. The story assembles in the player's mind with each keyword they type.
11. **[Return of the Obra Dinn: Player Labor as Narrative](https://emshort.blog/2019/06/06/return-of-the-obra-dinn-lucas-pope/)**, Emily Short.
    Short explains that the game sticks to one mechanic (find the remains, watch the moment of death, record identity, cause of death, and killer) and strips away the rest. The player builds a solid mental model of the ship and its people, and the collective tragedy of a fractured crew stands out more than individual tragedies.

### Dialogue, subtext, and Arabic localization

12. **[Understanding the 'Meaningless', Micro-Reactive, and Marvellous Writing of Disco Elysium](https://www.gamedeveloper.com/business/understanding-the-meaningless-micro-reactive-and-marvellous-writing-of-i-disco-elysium-i-)**, Game Developer.
    ZA/UM writer Justin Keenan explains how the game gave up utilitarian dialogue that only delivers a quest or item. In its place are conversations that seem useless but are full of `Micro-Reactivity` to the player's behavior, leanings, and small slips, which makes the world feel alive.
13. **[Sparkling Dialogue: A Masterclass (Subtext Table / Blade Runner)](https://www.youtube.com/watch?v=_vRfNtvFVRo&t=900)**, Jon Ingold (Inkle).
    Offers a practical tool: before writing a line, make a two-column table of what is said and what is really meant. By comparing a scene in the film *Blade Runner* with its counterpart in the game, he shows that cutting the talk to a quarter of its length and making the authority figure polite and calm instead of threatening raises the tension.
14. **[Disco Elysium: Writing 24 Psychological Voices](https://www.articy.com/en/showcase/disco-elysium/)**, Articy Showcase.
    ZA/UM writers Cash DeCuir and Helen Hindpere talk about writing in articy:draft: branching dialogue trees, 24 skills each with a voice, a document per quest to control paths, and short comments from Kim or the skills that make the game coherent and personal.
15. **[Story Design Tips: 10 Dialogue Don'ts](https://www.gamedeveloper.com/design/story-design-tips-10-dialogue-don-ts)**, Hasson, Game Developer.
    A practical list of what kills believable dialogue: answering questions directly like a robot, explaining what the player can already see, or stating feelings outright. These are also common faults in bad machine writing. In an investigation, evasion and changing the subject are what reveal the truth.
16. **Arabic game localization: [Dialects, Directionality, and Cultural Sensitivity](https://locpick.com/blog/arabic-game-localization-dialects-directionality-cultural-sensitivity) (LocPick) and [Arabic Game Localization](https://www.localizedirect.com/posts/arabic-game-localization/) (LocalizeDirect)**
    The two sources name the main pitfalls of Arabic localization in narrative and detective games: classical formality in street dialogue, where a mixed register should separate official documents from live speech, pronouns and gender that can expose the culprit, dual and plural forms in dynamic sentences, and the need to mirror the whole interface for RTL and keep letters joined.

### Color, UI, and environments

17. **[Lucas Pope on Return of the Obra Dinn's Art Style](https://blog.playstation.com/archive/2019/10/17/lucas-pope-on-return-of-the-obra-dinns-art-style)**, PlayStation Blog.
    Pope explains that he put `Readability` above everything: drawn outlines on shapes and controlled `Dithering`, used as little as possible. What looked good in a small window became tiring at full screen.
18. **How Pentiment went all-in on dynamic fonts: [Game Developer](https://www.gamedeveloper.com/design/pentiment-director-explains-how-going-all-in-on-fonts-helped-elevate-the-medieval-detective-rpg-) and [Lettermatic](https://lettermatic.com/custom/pentiment)**
    Josh Sawyer and the type studio Lettermatic explain how fonts written letter by letter in spreading ink stand in for voice acting. Monks speak in strict Gothic script, peasants in rough handwriting, and printers in type, so class and education can be read from the shape of the text.
19. **[The Art of Disco Elysium: Balancing the Mundane with the Unfamiliar](https://mcvuk.com/business-news/we-knew-immediately-that-we-needed-to-make-a-game-with-a-striking-and-unique-look-to-accompany-the-writing-a-look-that-would-balance-the-mundane-with-the-unfamiliar-and-strange-the-art/)**, MCV/DEVELOP.
    ZA/UM artist Kaspar Tamsalu says the team wanted from the start a striking, unique look to accompany the writing and balance the familiar with the unfamiliar and strange, drawing on fine-art painters. In the game this reads as a break from monochrome noir: a colorful but decaying oil palette of bruised purple, rust, sickly yellow, and coastal fog.
20. **[Shadows of Doubt: Interior Colours](https://colepowered.com/shadows-of-doubt-devblog-14-interior-colours/)**, ColePowered Devblog 14.
    The developer explains how interior palettes are chosen from the citizen's personality and the type of room, so an apartment reflects its owner (richer citizens can afford newer decor) and procedural generation carries meaning instead of repeated randomness.
21. **80.lv: [Working on Lighting and Composition for a Night Scene](https://80.lv/articles/working-on-lighting-and-composition-for-a-night-scene) and [Environment Done Right](https://80.lv/articles/environment-done-right-geometry-space-light/)**
    Rules for night scenes: even night needs one bright point and a full range of values, and saturated color is reserved for the focal point. The `Squint Test` shows how clear the light and dark masses are, and whether the rare shape stands out from repetition.

### Characters, silhouettes, tells, and psychology

22. **[Turnabout Interview 1: Kumiko Suekane (Ace Attorney Character Design)](https://gyakutensaibanlibrary.blogspot.com/2016/07/turnabout-interview-1-suekane-kumiko.html)**, Gyakuten Saiban Library.
    The first *Ace Attorney* character designer explains how design influenced the story itself. She refused to make Edgeworth an older man, because the hero's rival should stand as his equal and be close in age, and she argued for Mia to be the hero's mentor and not only a sister who appears in order to die.
23. **[Forward-Looking Return: An Interview with Disco Elysium Writer Helen Hindpere](https://platypus1917.org/2025/02/01/forward-looking-return-an-interview-with-disco-elysium-writer-helen-hindpere/)**, Platypus Review.
    Hindpere says the team wanted to touch the feeling of defeat after a failed political dream, and wanted players to reach their positions through actions and dialogue choices, not by picking an ideology at the start. The detective's amnesia is a familiar template used to build his character.
24. **[Portraying Mitsurugi Reiji's Conflict](https://gyakutensaibanlibrary.blogspot.com/2016/08/portraying-mitsurugi-reijis-conflict.html)**, Gyakuten Saiban Library.
    Producer Motohide Eshiro and director Yamazaki explain that *Ace Attorney Investigations 2* was built on the theme of Mitsurugi (Edgeworth) in conflict, a prosecutor who once dreamed of being a defense attorney like his father. `Logic Chess` puts him in the questioner's seat, drawing testimony from an opponent under a time limit meant to add pressure, with care taken that it not become trying every option.
25. **[Shu Takumi on Ace Attorney's Prototype, 5-Clue Cap & Character Origins](https://nintendoeverything.com/ace-attorney-creator-on-initial-prototype-and-nearly-suspending-development-maya-and-mias-origins-more/)**, Nintendo Everything.
    Takumi recalls that testers of the first prototype got lost until they lost, because the trial asked them to find one contradiction across its whole length, and development was nearly suspended. The team added a set cross-examination period, limited evidence to five items, and showed the commands on screen.
26. **[Harvey Smith on Environmental Storytelling and Embedding Character Narrative](https://niemanstoryboard.org/2011/01/14/harvey-smith-on-environmental-storytelling-and-embedding-narrative/)**, Nieman Storyboard.
    Smith (with Matthias Worch) explains that environmental storytelling lets the player construct what happened here for themselves, that one object can transform a whole scene, and that every environmental story moment without identity wastes a chance to say something about the game.

## 5. Extra links cited in the pillar files

Cited in one or more entries but not annotated above.

- [3D Artist Explains Importance Of Lighting](https://80.lv/articles/lighting-in-3d-art-why-it-matters-how-to-improve-it/) (pillars: 04)
- [TIGSource - December 2012 (81 posts) | Development Logs by Lucas Pope](https://dukope.com/devlogs/papers-please/tig-01/) (pillars: 01, 02, 03)
- [TIGSource - March 2013 (68 posts) | Development Logs by Lucas Pope](https://dukope.com/devlogs/papers-please/tig-04/) (pillars: 01, 04, 05)
- [TIGSource - November 2013 (22 posts) | Development Logs by Lucas Pope](https://dukope.com/devlogs/papers-please/tig-10/) (pillars: 02)
- [Fanfare article on Disco Elysium](https://fanfare.pub/disco-elysium-is-blowing-my-mind-301aec682891) (pillars: 01, 03, 05)
- [Arabic Game Localization: The Complete Guide for Publishers](https://gtelocalize.net/arabic-game-localization/) (pillars: 03, 04)
- [Gyakuten Saiban Library: Drunkard Takumi Shū X Final Boss Inaba Atsushi X Adult Men Lover Iwamoto Tatsurō (200](https://gyakutensaibanlibrary.blogspot.com/2017/02/drunkard-takumi-shu-x-final-boss-inaba.html) (pillars: 01, 03, 05)
- [Subtext in Game Writing - by Monte Cook](https://montecook.substack.com/p/subtext-in-game-writing) (pillars: 02, 03)
- [Level Design Workshop What Happened Here Environmental Storytelling](https://slidetodoc.com/level-design-workshop-what-happened-here-environmental-storytelling/) (pillars: 04)
- [Thinky Games review of The Roottrees are Dead](https://thinkygames.com/reviews/the-roottrees-are-dead-review/) (pillars: 02, 05)
- [Lacuna – A Sci-Fi Noir Adventure: 78% positive sentiment | VaporLens](https://vaporlens.app/app/1364100/lacuna_a_scifi_noir_adventure) (pillars: 02, 04, 05)
- [Papers, Please: 93% positive sentiment — worth it? | VaporLens](https://vaporlens.app/app/239030/papers_please) (pillars: 01, 02, 05)
- [Orwell: Keeping an eye on you – Articy](https://www.articy.com/en/showcase/orwell-keeping-an-eye-on-you/) (pillars: 01)
- [Applying the Elements of Design and Principles of Design in Level Art](https://www.gamedeveloper.com/art/applying-the-elements-of-design-and-principles-of-design-in-level-art) (pillars: 04)
- [Pursuing the "Aha!" moment with deductive reasoning game The Case of the Golden Idol](https://www.gamedeveloper.com/design/case-of-the-golden-idol) (pillars: 01, 02, 05)
- [Lucas Pope and the rise of the 1-bit 'dither-punk' aesthetic](https://www.gamedeveloper.com/design/lucas-pope-and-the-rise-of-the-1-bit-dither-punk-aesthetic) (pillars: 04)
- [Reflections on playtesting and Puzzledorf](https://www.gamedeveloper.com/game-platforms/reflections-on-playtesting-and-puzzledorf) (pillars: 01)
- [How Shedworks refined the art of Sable in pursuit of readability](https://www.gamedeveloper.com/marketing/how-shedworks-refined-the-art-of-sable-in-pursuit-of-readability) (pillars: 04)
- [Best Of GDC: The Secrets Of Portal's Huge Success](https://www.gamedeveloper.com/pc/best-of-gdc-the-secrets-of-i-portal-i-s-huge-success) (pillars: 01)
- [Papers, Please: 10 Years Later - Game Informer](https://www.gameinformer.com/2024/01/02/papers-please-10-years-later) (pillars: 01, 04, 05)
- [Afterwords – Brothers: A Tale Of Two Sons - Game Informer](https://www.gameinformer.com/b/features/archive/2013/09/27/afterwords-brothers-a-tale-of-two-sons) (pillars: 02)
- [How Pentiment's hand-crafted fonts give pen and ink a voice | PC Gamer](https://www.pcgamer.com/how-pentiments-hand-crafted-fonts-give-pen-and-ink-a-voice/) (pillars: 03)
- [Return of the Obra Dinn vs The Case of the Golden Idol｜Turning Clues into Answers｜Predy Media](https://www.predygames.com/en/media/articles/steam-deduction-games-comparison/) (pillars: 01, 04)
- [Ken Levine on BioShock: The Spoiler Interview | Shacknews](https://www.shacknews.com/article/48728/ken-levine-on-bioshock-the) (pillars: 02)
- [‘Severance’ Gets the Internet - The Ringer](https://www.theringer.com/2025/02/11/severance/severance-mystery-box-theories-questions-internet-discussion) (pillars: 02)
- [A talk with the creators of cyberpunk bartending simulator VA-11 Hall-A | The Verge](https://www.theverge.com/2016/7/12/12159480/va-11-hall-a-cyberpunk-bartender-simulator-sukeban-games-interview) (pillars: 01)
- [Comparing Player Testing Methods: Avoid False Positives - Wayline](https://www.wayline.io/blog/comparing-player-testing-avoid-false-positives) (pillars: 01)
- [The Burden of Proof: Narrative Deduction Mechanics for Detective Games (YouTube)](https://www.youtube.com/watch?v=--3meejDM-U) (pillars: 01, 02, 05)
- [История создания No, I’m not a Human (документальный фильм) (YouTube)](https://www.youtube.com/watch?v=7j3bM3vrU_0&t=1350), a Russian-language documentary on the making of *No, I'm not a Human* (pillars: 02)
- [Alfred Hitchcock On Mastering Cinematic Tension (YouTube)](https://www.youtube.com/watch?v=DPFsuc_M_3E) (pillars: 02)
- [The 3 Types of Detective Game (YouTube)](https://www.youtube.com/watch?v=I7q363Ic26o) (pillars: 01)
- [How a Time Loop Influenced 'Deathloop's' Narrative Design (YouTube)](https://www.youtube.com/watch?v=LqC0TfPmgbA&t=2160) (pillars: 03)
- [How a Time Loop Influenced 'Deathloop's' Narrative Design (YouTube)](https://www.youtube.com/watch?v=LqC0TfPmgbA&t=690) (pillars: 02)
- [PRACTICE 2016: Sam Barlow (YouTube)](https://www.youtube.com/watch?v=LrgwM-E9z8k&t=2670) (pillars: 02)
- [ADHD Gamer + Papers, Please = Perfect Gameplay | Blind Playthrough (Part 1) (YouTube)](https://www.youtube.com/watch?v=R6ylcpU9W08&t=3180) (pillars: 05)
- [Journey Game Creator Jenova Chen "Theories Behind Journey" - Full Keynote Speech (YouTube)](https://www.youtube.com/watch?v=S684RQHzmGA&t=2040s) (pillars: 02)
- [Melanie Taylor: Orwell: Creating Emotional Impact Through Mechanics and Visuals (YouTube)](https://www.youtube.com/watch?v=VzrlWg2vTtU&t=750s) (pillars: 02)
- [Sparkling Dialogue Masterclass](https://www.youtube.com/watch?v=_vRfNtvFVRo&t=480) (pillars: 03)
- [Sparkling Dialogue Masterclass](https://www.youtube.com/watch?v=_vRfNtvFVRo&t=953) (pillars: 03)
- [AdvX 2018 - Jon Ingold - Sparkling Dialogue: A Masterclass (YouTube)](https://www.youtube.com/watch?v=_vRfNtvFVRo&t=990) (pillars: 03)
- [Integrating Narrative into Game Design: A Portal Post-Mortem (YouTube)](https://www.youtube.com/watch?v=c2YRVWZupwo&t=1440) (pillars: 01)
- [The devs behind horror hit Mouthwashing | Wrong Organ interview (YouTube)](https://www.youtube.com/watch?v=jLj61ukeIvE&t=300) (pillars: 02)
- [Breathing Life into Greek Myth: The Dialogue of 'Hades' (YouTube)](https://www.youtube.com/watch?v=m5KJSAj4afg&t=2100) (pillars: 03)
- [Writing Advice from Matt Stone & Trey Parker @ NYU | MTVU's "Stand In" (YouTube)](https://www.youtube.com/watch?v=vGUNqq3jVLg&t=30) (pillars: 02)
- [Fireside Chat: Narrative Through Puzzle Design in Rise of the Golden Idol (YouTube)](https://www.youtube.com/watch?v=zF-rskt2h1M) (pillars: 01, 02)
