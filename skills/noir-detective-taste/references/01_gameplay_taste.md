# Noir detective: gameplay

30 entries. Read the index, then only the entries you need.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Make paper and stamps fun without a story](#01-make-paper-and-stamps-fun-without-a-story) | You are building the first desk and document prototype, before a single line of story exists. |
| 02 | [Leave the deduction to the player](#02-leave-the-deduction-to-the-player) | You are designing a crime scene and its inspection tools, and the hero must not think on the player's behalf. |
| 03 | [Confirm answers in batches of three](#03-confirm-answers-in-batches-of-three) | You are coding how identities, culprits, or a family tree get confirmed. |
| 04 | [Make the player complete a causal sentence](#04-make-the-player-complete-a-causal-sentence) | You are turning the player's theory into an answer screen that measures whether they understand cause and effect. |
| 05 | [Separate searching from thinking](#05-separate-searching-from-thinking) | The player is torn between searching the scene and arranging deductions at the same time. |
| 06 | [Write the full truth first, then break it](#06-write-the-full-truth-first-then-break-it) | You are planning the structure of a new case, before any room is drawn or testimony written. |
| 07 | [Let players search the archive by curiosity](#07-let-players-search-the-archive-by-curiosity) | You are designing a police archive, an old web browser, or a non-linear database of recordings. |
| 08 | [Make evidence a choice between contradictions](#08-make-evidence-a-choice-between-contradictions) | Reading reports and articles has become a sweep of the page and you want it to be a decision. |
| 09 | [Let a wrong verdict carry the story forward](#09-let-a-wrong-verdict-carry-the-story-forward) | You are designing the moment the player submits an accusation or closes a case, and what follows a mistake. |
| 10 | [Cite the error now, print the consequence tomorrow](#10-cite-the-error-now-print-the-consequence-tomorrow) | You are linking the player's desk mistakes to delayed narrative and moral consequences. |
| 11 | [Change one rule per day](#11-change-one-rule-per-day) | You are designing the difficulty curve across days or chapters and desk work is going stale. |
| 12 | [Charge time for actions, never for reading](#12-charge-time-for-actions-never-for-reading) | You want time pressure in a text-heavy investigation without choking the reading. |
| 13 | [Make silence a move in interrogation](#13-make-silence-a-move-in-interrogation) | You are designing psychological interrogations where silence and watching should be a weapon. |
| 14 | [Cap the active evidence at what memory holds](#14-cap-the-active-evidence-at-what-memory-holds) | You are setting the size of the evidence bag or the desk files for one confrontation. |
| 15 | [Press the witness, then present the proof](#15-press-the-witness-then-present-the-proof) | You are designing interrogation screens where the player breaks a lying witness's alibi. |
| 16 | [Let the player build the lie](#16-let-the-player-build-the-lie) | You are flipping the detective formula so the player commits the crime and hides the traces. |
| 17 | [Give every vital fact three routes](#17-give-every-vital-fact-three-routes) | You are designing a semi-open investigation or a simulated city that allows emergent solutions. |
| 18 | [Tell the player when they are close](#18-tell-the-player-when-they-are-close) | Players get frustrated because they are a hair away from the right solution. |
| 19 | [Stop before deduction becomes bookkeeping](#19-stop-before-deduction-becomes-bookkeeping) | A case or DLC is growing and its characters and papers are multiplying. |
| 20 | [Require two or three sources per deduction](#20-require-two-or-three-sources-per-deduction) | You are designing high-value deductions that combine sound, image, and document. |
| 21 | [Let the desk get crowded](#21-let-the-desk-get-crowded) | You are laying out the desk, its tools, and its rulebooks, and want the space itself to carry difficulty. |
| 22 | [Make failed checks worth playing](#22-make-failed-checks-worth-playing) | You are writing the results of failed skill or dialogue checks and do not want players addicted to reloading. |
| 23 | [Give each day too few time slots](#23-give-each-day-too-few-time-slots) | You are structuring an investigation day so that one run cannot exhaust every suspect. |
| 24 | [Put moral choices in the tools](#24-put-moral-choices-in-the-tools) | You are turning moral decisions from text buttons into a silent mechanical act. |
| 25 | [Cut straight from lead to lead](#25-cut-straight-from-lead-to-lead) | You are judging the pace of movement between crime scenes, the desk, and suspects. |
| 26 | [Offer hints in three steps](#26-offer-hints-in-three-steps) | You are building a help system that rescues stuck players without taking the deduction from them. |
| 27 | [End the game with its first tool](#27-end-the-game-with-its-first-tool) | You are designing the final case or the last scene of the game. |
| 28 | [Separate a hard puzzle from an unclear start](#28-separate-a-hard-puzzle-from-an-unclear-start) | You are reading tester feedback and need to tell a smart puzzle from a confusing design. |
| 29 | [Freeze the facts of a generated crime](#29-freeze-the-facts-of-a-generated-crime) | You are mixing procedural generation or live simulation into crimes and evidence. |
| 30 | [Test the logic on strangers before the art](#30-test-the-logic-on-strangers-before-the-art) | You are checking that every chain of deduction is fair before you approve a case for good. |

## 01. Make paper and stamps fun without a story

**Use when:** you are building the first desk and document prototype, before a single line of story exists.

### 1. Human core
Picking up a passport ties a wrist movement to the weight of a decision, the way a driver feels the wheel before knowing the route. If handling the paper gives no pleasure with the words removed, the story ends up sitting on a spreadsheet.

### 2. In practice
- Build a desk sandbox in the first 48 hours: an empty table, three sheets of different sizes, two stamps. No story, score, or timer. If tidying it for three minutes straight is not enjoyable, retune physics and sound before anything else.
- Give every sheet weight. Lift it `4–8px` with a shadow that widens over `60ms`, rotate it between `-2°` and `+2°` depending on drag speed, and let it bump softly against the table edge instead of snapping to a pixel.
- Give the stamp three separate stages within `120–160ms`: the handle leaves its holder with a metallic slide, the stamp lands with a `Thud` and a tiny desk shake (`1–2px` for `50ms`), and a wet ink mark stays on the page for good.
- Give each material its own sound: rustling thin paper, snapping card, a rattling cardboard folder, a squeaking drawer. Add `Pitch Randomization ±6%` so the ear does not catch the loop.

### 3. Dead vs alive
- **Dead:** a `Modal Popup` with a static passport picture and two flat buttons, a blue "Approve" and a red "Deny". One click and the document vanishes.
- **Alive:** you drag the passport to the middle of the table, slide it open, and lay the entry permit beside it to compare. You pull out the heavy stamp bar, press green or red onto the visa page, and push the passport back through the slot.

### 4. In real games
- In the [first Papers, Please devlog (TIGSource)](https://dukope.com/devlogs/papers-please/tig-00/), Lucas Pope admits the early version with clickable documents felt a bit lifeless. Clicking gave way to dragging and dropping by hand, closer to shuffling a real pile of paper.
- Ten years later, in [Game Informer's Papers, Please feature](https://www.gameinformer.com/2024/01/02/papers-please-10-years-later), Pope says the idea came mostly from the mechanical side: just moving papers around was fun, and the game was built on that.

### 5. In production
- In Godot, make a standalone `DeskDocument.tscn` based on `Control` or `Node2D`, with dynamic `z_index` so the last sheet grabbed comes to the front. Add a `DocumentFoley` component that picks at random from 4–6 short samples (`80–180ms`) per material.
- Draw the ink mark for real, on a `SubViewport` or as a `Sprite2D` layer where the stamp hit, so the player hands over a page with their own crooked, rushed stamp on it.

### 6. Limits
Tactility serves attention. Ten sheets dragged slowly across a wide screen every minute, or sliding physics that throws a sheet off the desk and loses it, becomes punishment and drives players away within a quarter of an hour.

### 7. Taste test
> **Ask:** With story and text removed, is dragging, turning, and stamping documents still enjoyable for two straight minutes?
>
> **Reject if:** flat "Accept / Deny" interface buttons replace the hand and the stamp, or documents disappear in a digital `Fade` with no weight, material sound, or ink mark.

## 02. Leave the deduction to the player

**Use when:** you are designing a crime scene and its inspection tools, and the hero must not think on the player's behalf.

### 1. Human core
People buy detective games to feel sharp. When a blue trail lights up, or the hero mutters that this mud could only have come from the harbor, the game has taken the deduction out of the player's head. What remains is a courier clicking shiny spots.

### 2. In practice
- Ban self-deducing monologues. The hero may say what the eye sees ("The glass broke from the inside") and never what it proves ("So nobody came in through the window").
- Replace glowing detective vision with silent tools (magnifying glass, notebook, link table) that collect raw facts without drawing arrows or coloring the right answer.
- Leave a deliberate gap between fact A and fact B. Put A in one room or statement and B in another document or scene. The bridge gets built only in the player's head.
- Ask of each detail: if nobody said this was evidence, would the player have a visual or narrative reason to notice it? If not, improve the lighting and composition instead of floating an icon over it.

### 3. Dead vs alive
- **Dead:** the player presses `V`, the screen goes pale blue, and the cigarette butts glow yellow. Click, and the detective says: "An imported brand. Only the harbor merchant sells these. That proves the sailor was here that night!" The objective becomes "Confront the sailor."
- **Alive:** the player notices a cigarette pack on the ashtray with an oddly colored stamp. The hero says nothing. Twenty minutes later, a shipping invoice in the customs office names the only man who ever imported that brand.

### 4. In real games
- Mark Brown argues in [the GMTK analysis of detective games](https://gmtk.substack.com/p/what-makes-a-great-detective-game) and in [the video on what makes a great detective game](https://www.youtube.com/watch?v=I7q363Ic26o) that a game should neither lead the player with suggestive questions nor let them guess. *Return of the Obra Dinn* and *The Case of the Golden Idol* leave the whole link to the player, while detective vision shrinks the work to following a lit path.
- [Steam reviews of Return of the Obra Dinn collected by VaporLens](https://vaporlens.app/app/653530/return_of_the_obra_dinn) repeat one kind of praise: a hard but fair detective game that satisfies the detective fantasy and where every detail matters.

### 5. In production
- In the case data (`CaseData.json`), keep `RawObservation` (what the player literally sees or hears) separate from `DesignerSolution` (the deduction). Check in code and in editing that no `DesignerSolution` sentence ever appears in dialogue or automatic hints.
- In the scene (Godot or Blender), draw the eye to important objects with local lighting and `Value Contrast`, with no neon `Outline Shader` around evidence.

### 6. Limits
Refusing to hold the player's hand does not mean hiding interaction. If inspectable objects look like silent decor, players fall back on `Pixel Hunting`. Show what is interactive with a gentle cue at close hover, and leave its *meaning* for the player to discover.

### 7. Taste test
> **Ask:** Could the player finish the case without the hero's voice and thoughts, using only raw facts, documents, and images?
>
> **Reject if:** the hero speaks a deduction before the player has entered it, or the screen lights a glowing path that links evidence to a suspect automatically.

## 03. Confirm answers in batches of three

**Use when:** you are coding how identities, culprits, or a family tree get confirmed.

### 1. Human core
Players take the shortest path a system offers. If every slot answers "right" or "wrong" the moment it is filled, they stop reasoning within five minutes and try the names one by one, like someone working through the combinations of a lock. Confirming in batches closes that path. The player has to hold several open theories at once, and gets the relief of all of them locking together.

### 2. In practice
- Never lock a single answer in a multi-slot deduction. Lock at 3 complete, correct hypotheses together (4 when the lists are very short).
- Keep unconfirmed entries freely editable as pencil (`Pencil State`): italic or faded. They turn to ink (`Ink Locked`) only when the correct batch completes.
- Do the arithmetic on guessing: three slots with 10 options each is `1,000` combinations instead of `30` single tries, so thinking becomes the faster route.
- Make one exception at the end. When fewer than 3 slots remain in the whole case, drop the threshold to whatever is left so the board cannot get stuck.

### 3. Dead vs alive
- **Dead:** a board of 15 suspects. Drop a name on a photo and it flashes green and locks, or shakes red. The player clears the board in two minutes of dragging without reading one statement.
- **Alive:** the player writes the first victim's name and cause of death in the notebook, and nothing happens. They go back to the diary, add theories about two companions, and the music drops out as three pages light up and take the ink stamp together.

### 4. In real games
- *Return of the Obra Dinn* does not check answers until three records are right together, so no single fate can be confirmed by trial, as [Predy Games' comparison of Steam deduction games](https://www.predygames.com/en/media/articles/steam-deduction-games-comparison/) explains.
- *The Roottrees are Dead* also locks family members in groups, which keeps names from being brute-forced against photos. The developer covered this locking logic with unit tests and has had no bug report about it since launch, according to [the Evil Trout development blog](https://eviltrout.com/blog/2025-01-27-building-the-roottrees/).

### 5. In production
- In `DeductionValidator.gd`, give each entry a state: `EMPTY`, `DRAFT`, or `LOCKED`. On every edit call `evaluate_pending_entries()`, which counts the correct entries in `DRAFT`. If the count is `>= batch_size` (or equals everything left in the puzzle), move them all to `LOCKED` and emit `batch_confirmed(entries)` for sound and animation.
- Show the rule from the first tutorial case with a small indicator, such as 3 empty circles at the top of the notebook, instead of a wall of text.

### 6. Limits
Oversized batches (6 or 8 answers) feel like shouting into a well: one trivial mistake hides 7 good deductions and the player freezes. Three is the balance for long cases. For a board that is one full sentence, add partial feedback (entry 18).

### 7. Taste test
> **Ask:** If a tester who reads nothing tries names at random for 60 seconds, can they lock any slot?
>
> **Reject if:** one correct answer can be fixed by single random tries, or the game confirms a lone slot the moment it is filled.

## 04. Make the player complete a causal sentence

**Use when:** you are turning the player's theory into an answer screen that measures whether they understand cause and effect.

### 1. Human core
Knowing the killer's name proves little. You show you understood a crime by telling it: who did what, to whom, with what, and why. A sentence with blanks makes that understanding something a computer can check, without multiple-choice options whose length gives away the answer.

### 2. In practice
- Write the report as one full causal sentence with at least 4 linked parts: `[Actor]` + `[Act/Method]` + `[Object/Victim]` + `[Motive or condition]`. "Who is the killer?" is too little.
- Fill the blanks with words picked up in the scene (names, verbs, objects, places), plus `30%–40%` real words from the same place that the sentence does not need (`Organic Distractors`), so words never match blanks 1:1.
- Do not let grammar answer for the player. Arabic verbs agree with gender, so استخدم ("he used") against استخدمت ("she used") rules out suspects before any thinking. Prepositions leak too: في ("in") against على ("on"). Pick a verb or phrasing that is neutral or fits every candidate. In English, watch he/she and a/an.
- Split large cases into two boards: a small one that fixes identities (`Who is each person?`), then a main one for the causal story (`What exactly happened?`).

### 3. Dead vs alive
- **Dead:** a multiple-choice question ends the scene. "How did the lord die? (a) Poisoned tea (b) Stabbed with a kitchen knife (c) Fell from the balcony." The player remembers a teacup and answers in three seconds.
- **Alive:** an empty board reads "[____] used [____] on [____] in the [____] to hide [____]." The player sorts 24 words from office letters and servants' talk into a theory about medicine swapped for poison and a forged will.

### 4. In real games
- In [Game Developer's design study of The Case of the Golden Idol](https://www.gamedeveloper.com/design/case-of-the-golden-idol), the developer says they first had players assemble full sentences from general phrases. Testing showed that giving a set of phrases and asking where each one fits worked much better.
- Andrejs Klavins gives the goal in [the Thinky Games report on the two Golden Idol games](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/): games where you deduce, as opposed to playing someone who deduces.

### 5. In production
- Store the template (`SentenceTemplate.tres` in Godot) as an array of text segments and blank keys. Give each blank an `accepted_variants` field for logically correct synonyms (both "strangled" and "suffocated" fit) and for equal partners in the crime entered in either order (`A and B` or `B and A`).
- For Arabic, test each template with every option, wrong and right, so gender agreement and the definite article never act as a broken hint.

### 6. Limits
Never make players guess your wording. Someone who understands 100% of what happened but is stuck for ten minutes over "stole" versus "took", or over which blank takes the watch and which the ring, is being punished for language. Add logical synonyms and test the sentences on strangers before approving them.

### 7. Taste test
> **Ask:** Can a player who does not know *how* and *why* the crime happened fill in the sentence from the suspect's name alone?
>
> **Reject if:** the wording or grammatical agreement (such as gender) gives the answer away, or a player who understood everything fails over one synonym you did not accept.

## 05. Separate searching from thinking

**Use when:** the player is torn between searching the scene and arranging deductions at the same time.

### 1. Human core
Investigation uses two kinds of attention: snooping through pockets, letters, and corners, and stepping back to connect things. Put a big deduction board on top of the crime scene and neither works. Split them, and the eye gets a clean room to search while the mind gets a quiet one to think in.

### 2. In practice
- Switch between `Exploring` and `Thinking` with one instant control (`Tab`, `Space`, or a clear notebook icon) in no more than `150–220ms`. No loading screen and no long animation.
- While exploring, give `85%+` of the screen to the scene and open documents. Keep only a small strip or quiet notification that catches new words and evidence without covering the picture.
- While thinking, shift the light or palette gently (dark paper, a cork table) and show only the deduction templates and sorted evidence. Include quick review through `Peek` or pinnable thumbnails, so no face or detail is lost in the switch.
- Change the sound too. Exploring has rain, room murmur, and paper. Thinking drops the ambience by `-6dB` and brings up a calm musical pulse or a ticking clock.

### 3. Dead vs alive
- **Dead:** a "Deduction Report" box permanently covers half the crime scene, with an inventory list on the left and dialogue boxes along the bottom. The player can neither see the room properly nor find space to work.
- **Alive:** the player's eye wanders a silent Victorian parlor, collecting words and letters. They press `Tab`, a curtain closes, and a clean "Thinking" board opens where those fragments become one case.

### 4. In real games
- *The Case of the Golden Idol* divides play openly into an "Exploring" screen and a "Thinking" screen, so even a beginner knows where to collect and where to deduce. However, [Thinky Games' feature with the developers](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/) reports that the single thinking screen later constrained them, and the sequel dropped it for flexible pop-up windows.
- [Golden Idol reviews on VaporLens](https://vaporlens.app/app/1677770/the_case_of_the_golden_idol) record complaints about an uneven difficulty curve and complicated late chapters. In cases that dense, constant switching becomes a burden unless images and documents can be previewed quickly.

### 5. In production
- In Godot, build two sibling nodes, `ExploreLayer` and `ThinkLayer`, under one scene manager. Save the camera position and open documents in `ExploreLayer` on every switch, so the player returns to the exact spot without reopening envelopes.
- Add `Pin Snippet`: the player drags one document or face photo to the margin of the thinking screen, where it stays as a thumbnail for direct comparison.

### 6. Limits
Strict separation becomes friction when the player must switch 25 times to check a date or the color of a hat. If a case needs direct comparison between 4 documents and the board, allow a pinned mini reference window in thinking mode.

### 7. Taste test
> **Ask:** Does moving between the crime scene and the deduction board take less than a quarter of a second, with each screen kept clean for its own job?
>
> **Reject if:** the deduction interface hides more than `20%` of the crime scene during a search, or the player has to jump back and forth every 5 seconds to remember one visual detail.

## 06. Write the full truth first, then break it

**Use when:** you are planning the structure of a new case, before any room is drawn or testimony written.

### 1. Human core
Players smell an improvised case when the timing does not fit and motives evaporate at the first serious question. When the crime exists first as a finished event and is then broken on purpose into fragments, the world feels older than the player's arrival.

### 2. In practice
- Start with a `Master Truth Timeline` of 4 columns: `minute`, `character`, `place`, `action and the physical trace it left`. Design no puzzle until it holds without a gap.
- Draw the deduction tree backward (`Dependency Graph`): final truth at the top, 2–3 independent pieces of evidence to prove each branch. Give every critical deduction at least two parallel routes (`Rule of Two`), so one missed clue cannot stall the case.
- Break the truth by removing the surface and keeping the shadow. Delete "Ahmad killed Said." Leave the clock that stopped at 11:14, a cut on Ahmad's left hand, and an unpunched train ticket in the dead man's pocket.
- Check every object in the room against the timeline. Delete any trace with no cause in it, or class it openly as justified everyday clutter, never as a `Lazy Red Herring`.

### 3. Dead vs alive
- **Dead:** the designer writes a handsome scene, scatters four clues in it, and glues a puzzle on top. Later it turns out the culprit was on two floors in the same minute.
- **Alive:** every minute of the last hour is accounted for. The servant came to put out the fire at 9:05 and smelled bitter almonds, before the scream at 9:12. That gap destroys the wife's alibi with no explanation.

### 4. In real games
- *Return of the Obra Dinn* cuts a 60-person crew's story into frozen moments of death, and even minor background details (a shoe in a neighboring bunk, an accent in an earlier scene) agree with the whole truth. Emily Short describes in [her analysis of Return of the Obra Dinn](https://emshort.blog/2019/06/06/return-of-the-obra-dinn-lucas-pope/) the solid mental picture you form of the ship, its people, their relationships, and their duties.
- The *Golden Idol* developers say in [the Game Developer article](https://www.gamedeveloper.com/design/case-of-the-golden-idol) that they agreed early on the story's structure and ending without planning every scene, then balanced by testing: clues added when players got lost, hidden when everything was clear at first glance. In the third scene they removed a written will that made the puzzle trivial.

### 5. In production
- Give every case real files in the repository (`cases/case_03_truth.csv`, plus `case_03_graph.md` in Mermaid) before anyone opens the Godot scene editor.
- In code and content review, check that every clue in `EvidenceDB` carries a `truth_event_id` pointing to a timeline row. Orphans raise an automatic warning.

### 6. Limits
The full truth is no excuse for a crowded museum. Scatter 40 fragments around every small event and the player drowns. *You* know 100% of the truth. Show the 25% that is most interesting and enough to rebuild the picture.

### 7. Taste test
> **Ask:** Can an outside reviewer follow a full truth timeline and evidence tree from clues to solution without one gap in time or logic?
>
> **Reject if:** the designer needs a spoken excuse ("imagine he slipped past quickly") for a timing contradiction, or the solution hangs on one easily missed clue with no alternative route.

## 07. Let players search the archive by curiosity

**Use when:** you are designing a police archive, an old web browser, or a non-linear database of recordings.

### 1. Human core
Most people have lost a night to Wikipedia or old newspapers. You look up one accident, notice a footnote about an unknown company, type its name, and find a scandal buried for twenty years. The thrill is typing a word nobody asked for and getting a file back.

### 2. In practice
- Give the player an open search bar that accepts any keyword, and cap what each query displays (for instance the first 5 results in chronological order). The cap forces sharper names and phrases.
- Plant 2 to 3 `Curiosity Hooks` in every document or clip: an alias, a street address, a strange date, or a passing remark that leads to a search no task list mentions.
- Forgive the way people type. Match common word stems and obvious synonyms (`pistol / weapon / bullet`). In Arabic, ignore vowel marks and fold interchangeable letter forms: `أ / إ / آ -> ا` (spellings of alef) and `ة / ه` (two near-identical word endings). One letter should never cost the player a result.
- Add `History / Bookmarks` and mark read documents apart from new ones. A player lost in tabs, rereading files by accident, stops diving.

### 3. Dead vs alive
- **Dead:** a police database that is "open" in name only. It accepts the words highlighted in gold, and anything typed out of curiosity returns "No results found."
- **Alive:** an obituary from 1998 mentions in passing that the dead man used to play at the Pine Club. The player types "Pine", unprompted, and gets a rare photo of a band that reveals who the illegitimate son is.

### 4. In real games
- *Her Story* limits its 1994 police database to five clips per search. That cap turns every odd phrase the suspect says into a possible key to a non-linear story. [The Guardian's Her Story review](https://www.theguardian.com/technology/2015/jun/25/her-story-review-narrative-video-game) says you are the one who gathers the fragments and goes wherever your curiosity leads.
- *The Roottrees are Dead* feeds its research rabbit hole with nostalgia for the nineties browser, newspaper archives, and magazines. Behind it, according to [the Evil Trout development blog](https://eviltrout.com/blog/2025-01-27-building-the-roottrees/), are about 90 thousand words, the length of a novel.

### 5. In production
- Build the archive as an `Inverted Index` in JSON or SQLite with an `Arabic/Latin Normalizer` layer and an `aliases` list per record. Update it straight from test logs: every reasonable word that returned zero becomes an `alias` or is logged as a gap to fill.
- Show a silent counter in the corner ("24% of records viewed", or a discreet progress bar) so the player knows how deep the well is.

### 6. Limits
An open archive fails in two ways: most intelligent queries return nothing and the player stops trusting the engine, or 500 filler articles bury the evidence. Keep it dense. Every document should hold a thread toward the truth or a mirror of a character.

### 7. Taste test
> **Ask:** Do players type words from their own curiosity, never marked by a color or an arrow, and get real files for it?
>
> **Reject if:** searching means clicking words that were highlighted in advance, or the engine fails to understand the obvious phrasings your playtesters type.

## 08. Make evidence a choice between contradictions

**Use when:** reading reports and articles has become a sweep of the page and you want it to be a decision.

### 1. Human core
Text-heavy investigation games slide easily into collecting everything. The player vacuums each blue sentence into the file and reads nothing, because the system will make them take it all anyway. Play begins when two texts contradict each other and you can keep only one.

### 2. In practice
- Limit the clues that can be uploaded or used as proof to 2 to 4 clashing `Data Chunks` per document. Do not turn twenty lines into links that must all be collected.
- Design `Conflicting Evidence Pairs`: two chunks on the same or neighboring pages that fill the *same* slot in the case file, one incriminating the suspect and one clearing them. Uploading either deletes the other or changes the course of the investigation at once.
- Block the safe route of taking everything. If all the data can go into the file with no consequence, thinking becomes repeated clicking. Make *submitting* or *uploading* an act that cannot be undone.
- Tie each chosen chunk to a tangible reaction, such as a search warrant issued on one incomplete fact before the player has read the context further down.

### 3. Dead vs alive
- **Dead:** a six-paragraph news article has nine sentences highlighted in yellow. The player clicks them in order without reading until the bar says "Evidence complete 9/9" and the next stage opens.
- **Alive:** the transcript of one phone call holds two lines that cannot both stand. Near the top: "Thursday, the whole building goes up." At the bottom of the page: "If I'm still joking about bombs by Thursday, take the megaphone off me." Upload the first line in a hurry and the caller is arrested on the spot, and that story thread closes for good.

### 4. In real games
- [Articy's showcase of Orwell: Keeping an Eye On You](https://www.articy.com/en/showcase/orwell-keeping-an-eye-on-you/) shows a core built on dragging selected chunks of data into suspects' files, with mutually exclusive `Conflicting Datachunks` that force the player to read the full context before an irreversible decision about what to report to the authorities.
- In [the Lacuna devlog on Game Developer](https://www.gamedeveloper.com/design/detective-game-design-puzzles-vs-story-lacuna-devlog-), the team ruled out page-combing puzzles and sterile item combining. The investigation became a deliberate choice between conflicting accounts and theories, entered on the case sheet.

### 5. In production
- Give each document's data a `conflict_group_id` that links opposing chunks. When the player uploads one, ask for a quick physical confirmation (a safety cover over a button, a second stamp movement) that shows the other account will be excluded.
- In scenes built on moral selection or contradiction, show no "3/10 clues found" counter. It pushes players to collect on autopilot instead of telling things apart.

### 6. Limits
If two opposing chunks are equally vague, with no context that favors one or at least shows the moral price of each, the player is flipping a coin. The choice needs a logical or moral weight they can read.

### 7. Taste test
> **Ask:** Can the player collect every interactive element in the document at once, without stopping to weigh two opposing meanings?
>
> **Reject if:** the game automatically rewards collecting 100% of the highlighted sentences, with no choice that cancels another or makes the player pay for being hasty.

## 09. Let a wrong verdict carry the story forward

**Use when:** you are designing the moment the player submits an accusation or closes a case, and what follows a mistake.

### 1. Human core
"Wrong answer, try again" ends the noir, which rests on mistakes nobody can erase. When the wrong name jails an innocent man and leaves the killer free in the next chapter, the player reads every sentence three times out of conscience.

### 2. In practice
- Remove the retry button at decisive submission points. Use a final signature (`Point-of-No-Return Submit`) that saves automatically and moves straight to the consequences.
- Write at least three real outcomes per case: (1) a full solution that reveals the truth, (2) a partial one that catches the hand and misses the mastermind, (3) a false accusation that carries the game forward with visible consequences later (a missing character, an angry ally, a new crime by the free culprit).
- Let important conversations happen once where that matters, or log them in a desk summary without an artificial replay. Give calm space to think *before* submitting, then close the door once the report is sent.
- Tie failure to people, beyond any number at the end. A mistake in chapter one must return as a real scene in chapter two: a widow's bitter look, a colleague who no longer trusts your judgment.

### 3. Dead vs alive
- **Dead:** the police chief laughs, "That doesn't add up, detective. Think again!" and the cursor returns to the same screen until elimination produces the right name.
- **Alive:** the player hands in the file with doubts they never settled, and the court carries out the sentence. Years later, a small trace shows that the real culprit was never touched. Nobody comments.

### 4. In real games
- The *Lacuna* team explains in [its Game Developer article on puzzles versus story](https://www.gamedeveloper.com/design/detective-game-design-puzzles-vs-story-lacuna-devlog-) how they removed the "try again" screen entirely. You fill in the case sheet, hand it to the police, and events continue whether you were right or wrong, which kept the tension and prevented random guessing.
- In [Game Developer's report on Pentiment](https://www.gamedeveloper.com/design/the-value-of-small-storytelling-in-obsidan-s-next-rpg-pentiment), Josh Sawyer says handing over the accused is not the end of the story: the person is gone, but family and acquaintances remain, upset. No fail ending sends you back. You accuse a villager on incomplete evidence, the villager is executed, and seven years later you return to see what your mistake did to the family.

### 5. In production
- Avoid a `Branching Explosion`. Use a `Diamond with Persistent Echoes`: the same main chapters, with state variables (`case1_verdict = "wrong_accused_marco"`) swapping dialogue, characters present, headlines, and the closing scene.
- Use a `Single Ironman-style Autosave Slot` on the main path, with chapter replay after the game is finished, so `Load Save` does not tempt players to undo the result.

### 6. Limits
If an interface flaw or an unfairly vague question caused the mistake, an irreparable tragedy turns into anger at the developer. Warn clearly before the final signature ("Once stamped, the report cannot be changed"), and make sure the evidence was fair and sufficient for someone who worked at it.

### 7. Taste test
> **Ask:** If the player submits a wrong conclusion in a main case, does the game live with it and continue the story?
>
> **Reject if:** a "Try again" screen stops progress, or the hero rejects the player's decision until it is right.

## 10. Cite the error now, print the consequence tomorrow

**Use when:** you are linking the player's desk mistakes to delayed narrative and moral consequences.

### 1. Human core
The player needs two feedback loops. A fast one, within about two seconds, says what went wrong before errors pile up unseen. A slow one, the next morning, shows what the decision cost a person. The printer teaches the rules, and one line in the paper works on the conscience.

### 2. In practice
- Fire a bureaucratic notice `1.5–3 seconds` after any breach of desk rules. A harsh dot-matrix printer sounds, and a slip feeds out slowly, lands on your papers, adds to the mess, and gives the reason in *one cold technical phrase* ("Forged seal", "Passport expired").
- Escalate penalties within the day: two warnings without a fine, then deductions climbing `5 -> 10 -> 15`, so the first slip teaches the new rule without bankrupting anyone.
- Keep the human echo for the start of the next day or the break between chapters: one sharp front-page line or a short telegram about someone you passed or refused ("Bomb in East Quarter. Attacker crossed border yesterday" or "Refused wife found frozen near border fence").
- Sometimes make the loops collide. Passing someone with incomplete papers brings a fine today and saves a life you read about tomorrow.

### 3. Dead vs alive
- **Dead:** the player works a shift of 12 visitors in silence, then gets a screen that says "Accuracy: 66%." They do not know where they erred or what became of anyone.
- **Alive:** two seconds after the traveler leaves the window, the printer growls out a pink slip: "VIOLATION: city name mismatch. 5 credits deducted." Next morning the paper opens on a photo of the man you took pity on, accused over a serious incident in the capital.

### 4. In real games
- In [page 5 of the Papers, Please devlog](https://dukope.com/devlogs/papers-please/tig-05/), Lucas Pope answers a view that instant citations make the supervisors all-knowing: without an immediate `Citation`, the game becomes broken and not fun. Players need to learn of a mistake in time to rethink how they check.
- The newspaper that opens each day links silent desk work to changes in the state and its people. [Page 1 of the devlog](https://dukope.com/devlogs/papers-please/tig-01/) shows, early on, procedurally generated immigrants with their passports and a stamp dragged from the counter to the desk.

### 5. In production
- In Godot, build a `DelayedConsequenceQueue`, an array of dictionaries `{trigger_day, headline_text, subtext, photo_id}`. Fill it at the moment of a special decision and read it automatically in the next day's morning paper scene.
- Give the printer an `AudioStreamPlayer` with a mechanical sound unlike any other in the game, so its first click makes the player tense.

### 6. Limits
If slips keep arriving for vague errors the eye never caught, or the morning paper becomes a 300-word wall of moralizing, the player ignores the paper and hits "Continue". Keep the slip to one dry line, and the paper to a single headline of 8–12 words at most.

### 7. Taste test
> **Ask:** Does the player know the cause of a mechanical mistake within 3 seconds, and feel the human result of the decision the next day?
>
> **Reject if:** mechanical mistakes surface only at the end of the level as cold percentages, or a human decision leaves no later echo once the character is off screen.

## 11. Change one rule per day

**Use when:** you are designing the difficulty curve across days or chapters and desk work is going stale.

### 1. Human core
Repetitive desk games die around day three. If the player learns one check and repeats it twenty times with more paper, the game is an unpaid shift. Keep the structure familiar, then add one new rule per day that the story justifies and that changes how the same table looks.

### 2. In practice
- Lock the core desk loop (`receive file -> inspect -> decide`) from the first day to the last. Change no more than one mechanical rule or one tool per new day or case.
- Justify the rule in the story before it appears in the mechanics. A rumored attack explains the body scanner, a diplomatic crisis explains a ban on one country's citizens, a press leak explains fingerprint checks.
- Make the first check safe. Build the day's first traveler or scene to show the new rule in plain view, so playing it is the explanation and no instruction screen is needed.
- Now and then drop or swap an old rule ("Local citizens exempt today for the festival") to break muscle memory and keep the player off autopilot.

### 3. Dead vs alive
- **Dead:** the first tutorial screen lists 12 inspection rules. The next ten days repeat the same routine while customers rise from 8 to 20.
- **Alive:** day one checks expiry dates. Day two adds matching the city. Day three adds the entry ticket. On day four news of a bombing breaks into the office, and a telegram arrives: "Mandatory search of all Kolechian citizens." One political decision changes the whole table.

### 4. In real games
- Lucas Pope says on [page 4 of the Papers, Please devlog](https://dukope.com/devlogs/papers-please/tig-04/) that a new mechanic arrives nearly every day at the start and that travelers' errors tend to exploit it, and defends the instant citation on [page 5](https://dukope.com/devlogs/papers-please/tig-05/). Together with the newspaper events, the pace climbs over 31 days.
- In [a LudoNarraCon 2025 talk with the two Golden Idol developers](https://www.youtube.com/watch?v=zF-rskt2h1M), they say their cases start out harder than they should, because a designer fears an easy puzzle, and are eased step by step until players flow. They add that surprise needs a familiar rhythm first and then one different idea that breaks it, like the prison case in *Rise of the Golden Idol*.

### 5. In production
- Keep one table in the design docs, `EscalationMatrix.md`, with four columns: `day/case`, `the single new rule`, `story reason in the newspaper`, `first case that tests the rule`.
- In Godot, implement rules as `RuleResource` items switched on and off through an `active_rules_by_day` array. The rulebook (`RulebookUI`) and the validation logic (`InspectorValidator`) then read from one source, with no duplicate code and no contradictions.

### 6. Limits
Rules that pile up without merging or pruning leave the player on day twenty checking 14 conditions per person. Replace old rules, automate some through a desk upgrade, or let new rules *take the place* of old ones.

### 7. Taste test
> **Ask:** At the start of each case or day, can the player say in one sentence what single thing changed today and why?
>
> **Reject if:** two consecutive days use exactly the same rules with only more cases, or three new rules land in one day.

## 12. Charge time for actions, never for reading

**Use when:** you want time pressure in a text-heavy investigation without choking the reading.

### 1. Human core
With a red timer running over a four-sentence statement, players stop deducing and click anything to silence the ticking. Noir tension comes from scarce moves: study a document for ten minutes for free, then watch every question, step, or room push the clock a quarter of an hour forward for good.

### 2. In practice
- Move the clock or drain the pressure meter only on meaningful actions: a critical question (`-10 min`), travel to a new location (`-30 min`), opening a safe, presenting wrong evidence. Reading, thinking, and checking the notebook are 100% free.
- Show the cost before the click, such as a small clock icon beside the option (`Search the room: 30 min`), so the player weighs time against gain and is never ambushed.
- If a fierce confrontation needs a live timer, keep each line to `5–10 words` and stop the timer fully while text is being displayed or the evidence bag is open.
- Let the approach of zero change the world and its sound (sunset dimming, a ship's horn, a guard's footsteps closing in) instead of a digital beep.

### 3. Dead vs alive
- **Dead:** an interrogation shows a 70-word paragraph over a time bar that empties in 8 seconds. The player clicks something before finishing the second line, loses, and feels cheated.
- **Alive:** the ship docks in 8 hours. You can read your notebook for a full hour with no pressure. The moment you choose "Go to the captain's cabin", the clock moves 15 minutes and you miss the witness who was in the restaurant just then.

### 4. In real games
- *Overboard!* covers eight tense hours before the ship reaches port. Time moves with your actions, not your reading, so you can enjoy sly dialogue and still feel every minute spent. Jon Ingold notes in [Game Developer's article on Overboard!](https://web.archive.org/web/20240918053416/https://www.gamedeveloper.com/design/how-get-away-murder-overboard) that the ink narrative language is what moves the characters around the map and alerts you when you learn something new.
- In [an interview with the makers of Ace Attorney Investigations 2 about Logic Chess](https://gyakutensaibanlibrary.blogspot.com/2016/08/portraying-mitsurugi-reijis-conflict.html), producer Eshiro says the series had not meant to impose any time limit, and that the one in the mental duel was added to give a feeling of pressure, not to restrict the player.

### 5. In production
- In Godot, build `CaseClock` as a counter of discrete units (`time_ticks: int`, one unit = 15 minutes), not a `Timer` driven by `_process(delta)`. Tie every dialogue or map action to `advance_clock(cost_ticks)`, which runs the `NPC_Schedule` and gradually updates the scene lighting.
- Offer `Relaxed Clock` in accessibility settings only if one scene has a true real-time exception. With an action clock you should not need it.

### 6. Limits
If actions are cheap and time is plentiful, the clock is decor. Time should cover only about `60%–70%` of the available actions in one run, so giving up some threads is part of the tension.

### 7. Taste test
> **Ask:** If the player leaves the screen open for two minutes to think, read, or write a note on paper, do they lose time or get punished?
>
> **Reject if:** a real-time counter keeps falling while the player reads a document or a dialogue paragraph longer than 15 words.

## 13. Make silence a move in interrogation

**Use when:** you are designing psychological interrogations where silence and watching should be a weapon.

### 1. Human core
A frightening detective looks at you and says nothing for three heavy seconds, until you talk to fill the gap. Most detective games miss this and offer only ask, attack, accuse. When holding silence is a mechanic that wins real ground, the player discovers quiet power.

### 2. In practice
- Put an explicit button in the interrogation screen, equal to the others: `Wait / Hold Silence`. Ignoring a prompt or letting time run out does not count.
- Give opponents mental states the player can read by eye. When the suspect is provoking, attacking, or sharply defending, direct pressure fails and costs the player. Silence makes them ramble and produce a `Slip of the Tongue` that opens a window to attack.
- Answer the silence with a visible change within `1.5–2.5 seconds`. The camera creeps in (`Zoom +3%`), the music cuts to a ticking clock or ceiling fan, and the suspect's face goes from confident to restless, sweat wiped away, before the line that betrays them.
- Do not let silence always work. Stay silent when the opponent is about to end the talk or leave the room, and they use it to escape. Timing silence against the strike is the game.

### 3. Dead vs alive
- **Dead:** four questions, all aggressive. The player clicks from top to bottom until each has a check mark, and the truth falls out.
- **Alive:** the witness shouts in staged anger that you are harassing him. Argue now and he throws you out. You choose silence and stare. He falters, laughs nervously, and defends himself against nothing: "And even if I was on the third floor, the door was locked!" Nobody had mentioned the third floor.

### 4. In real games
- Logic Chess alternates between attacking and waiting to observe. When the opponent is tense or aggressive, the smart move is to wait silently for their guard to drop. Motohide Eshiro says in [the Logic Chess design interview for Ace Attorney Investigations 2](https://gyakutensaibanlibrary.blogspot.com/2016/08/portraying-mitsurugi-reijis-conflict.html) that the team feared the mechanic would turn into trying every option and worked to avoid that.
- In *Firewatch* (observed in play), radio replies have a timer, and letting it run out without choosing counts as a reply. Delilah notices your silence and carries on the conversation from it.

### 5. In production
- Give the suspect's state machine (`SuspectMentalState`) three clear states: `GUARDED` (attacks rebound, silence unsettles), `VULNERABLE` (attacks work now), and `CLOSING` (about to withdraw, silence wastes the chance).
- Tie each state to its own `Idle Animation` and small tells (a sideways glance, a bitten lip, fingers tapping the table), so the player reads the state by eye instead of an icon saying "Stay silent now!"

### 6. Limits
Silence offered on every line, with no clear difference in the opponent's face, becomes a dull guess. Use it only at the peaks of an interrogation, and let body language show plainly why this moment calls for it.

### 7. Taste test
> **Ask:** Do your decisive interrogations contain at least one moment where choosing not to speak is the only move that breaks the lie and draws out the confession?
>
> **Reject if:** silence is missing from the confrontation mechanics, or is a "no reply" that neither changes the opponent's behavior nor reveals anything new.

## 14. Cap the active evidence at what memory holds

**Use when:** you are setting the size of the evidence bag or the desk files for one confrontation.

### 1. Human core
Nobody can hold 30 similar clues in mind during one confrontation. Open a bag with 25 papers, a key, and an old letter from chapter one, get asked for the decisive proof against one sentence, and you freeze. With three to five sharp sheets that all look relevant, players can turn them over in their heads and reach the answer.

### 2. In practice
- Cap active evidence at 3 to 5 core pieces per confrontation or mini case early on, and never go beyond 7, even at the peak of the last case.
- Prune automatically (`Auto-Archival`). Once a piece from an earlier chapter is spent, or has proved its sub-fact, move it to a `Resolved Archive` tab. It stays readable and no longer crowds the confrontation screen.
- Merge related evidence into one `Evolving Evidence Card` instead of four separate cards. The autopsy report gains a line when the poison is identified, and the bag gains no icon.
- Give each active piece an icon distinct in shape and color, and a description of `15–20 words` at most that states only the physical fact. One glance, one second, and the player remembers it.

### 3. Dead vs alive
- **Dead:** a bloated bag of 28 items, including "Bus ticket (Chapter 1)", "Rusty key", and six letters with near-identical icons. Every search for a contradiction means scrolling through three pages.
- **Alive:** during the testimony, the table shows only the 5 active pieces tied to it, each with its own shape and a quick description: scene photo, stopped watch, laundry receipt, doctor's report, neighbor's statement. Any of them could be the bullet.

### 4. In real games
- In [Nintendo Everything's interview with Shu Takumi on the beginnings of Ace Attorney](https://nintendoeverything.com/ace-attorney-creator-on-initial-prototype-and-nearly-suspending-development-maya-and-mias-origins-more/), its creator reveals that development was nearly suspended because testers of the first prototype got completely lost. The team fixed the flaws, which included setting a time for cross-examination and limiting the evidence to five pieces so players could keep the logic in their heads.

### 5. In production
- In `EvidenceInventory.gd`, sort items by `status: ACTIVE | ARCHIVED | MERGED`. Add an editor check with a constant (`MAX_ACTIVE_EVIDENCE = 7`) that warns the case designer whenever active evidence in one scene passes the cap.
- Before adding any piece, ask whether the information could be an update inside a document that already exists. In 70% of cases the answer is yes, and the table stays sharp.

### 6. Limits
Two active pieces in a decisive confrontation expose the answer (a blind guess has a 50% chance) and the presentation loses its weight. For standard confrontations, `4–6` active pieces is the best cap: few enough for working memory, enough that the right choice is a deduction.

### 7. Taste test
> **Ask:** Can the player see all active evidence for the current confrontation at once (or with one scroll at most) and remember what each piece means without rereading long paragraphs?
>
> **Reject if:** more than 7 active pieces crowd one confrontation screen, or items from finished chapters still compete with the current case.

## 15. Press the witness, then present the proof

**Use when:** you are designing interrogation screens where the player breaks a lying witness's alibi.

### 1. Human core
A clever liar does not put the lie in the first line. The crack appears only when you push on an innocent sentence and force a detail the witness had not planned. Quiet digging (press), then the strike (present), turns static text into a duel.

### 2. In practice
- Build each testimony from 4 to 6 linked statements that the player can flip through freely. Do not always leave the contradiction in view on the first pass. Hide the fatal detail behind an ordinary statement that opens only through `Press`.
- When the player presses the right statement, the witness adds a new statement to the same testimony, or rewords the old one with a flash and an instant text update. The player builds the gap they will strike on the next pass.
- Make `Present` hit hard within `300–500ms`: the music cuts to silence, a flash or camera jolt, a slammed table or slapped sheet of paper, and the witness's pose flips from cold confidence to confusion.
- Reward presses on harmless statements too, with human detail, a noir joke, or a faint hint toward the one that matters, so pressing never feels wasted.

### 3. Dead vs alive
- **Dead:** the witness gives one long speech, then an "Accuse of lying" button appears. The player picks evidence from a list without having questioned anything. It feels like a college exam.
- **Alive:** Guard: "I heard the scream and ran straight to the door." You press: "What were you doing before that?" He stumbles, and a line joins the testimony: "Watching the news. Eight o'clock sharp!" You present the power company's report: the whole block had been dark since 7:30. He has nothing to say.

### 4. In real games
- The pair of `Press` and `Present` is what turns a text detective story into a tense interactive game in *Ace Attorney*. In [Shu Takumi's conversation with Atsushi Inaba about designing it](https://gyakutensaibanlibrary.blogspot.com/2017/02/drunkard-takumi-shu-x-final-boss-inaba.html), a lawyer exposing contradictions is described as a nearly settled mechanic before any story existed.
- Looping through a short, dense testimony makes players watch every word. According to [the Nintendo Everything interview](https://nintendoeverything.com/ace-attorney-creator-on-initial-prototype-and-nearly-suspending-development-maya-and-mias-origins-more/), after the first prototype the team added a defined cross-examination time with a cue telling the player when their deduction is due.

### 5. In production
- Design a `TestimonyResource` with a `statements` array. Each statement holds `{id, text, press_dialogue, unlocks_statement_id, valid_evidence_ids: Array[String], contradiction_scene}`.
- Do not accept the right evidence on one statement only when two neighbors carry the same contradiction. List its ID in `valid_evidence_ids` for every statement it contradicts, so nobody is punished for hitting the lie in statement 3 instead of 4.

### 6. Limits
If every testimony makes the player press all six statements just to open a seventh, pressing is a click tax. Mix testimonies whose contradiction can be struck on the first pass with others that need one suspicious statement pressed first.

### 7. Taste test
> **Ask:** Does the player have to question the witness to extract a new gap, then strike it with physical evidence at the moment the opponent's confidence breaks?
>
> **Reject if:** the player can pass by clicking every question in order without finding one physical contradiction, or is punished for presenting the right evidence on a neighboring statement with the same meaning.

## 16. Let the player build the lie

**Use when:** you are flipping the detective formula so the player commits the crime and hides the traces.

### 1. Human core
Wiping your own prints while police footsteps approach mixes guilt, nerve, and calculation. The player builds a story with no contradictions, and the system plays the detective who catches every slip they made in the next room.

### 2. In practice
- Build an `NPC Knowledge Graph` that tracks three lists for every character: what they saw, what they heard from you, and what a third character passed on. The thrill is a witness confronting you at the end with a lie you forgot telling their friend two hours ago.
- Give the player four jobs under time pressure: (1) hide or destroy the physical trace, (2) create an `Alibi Witness` who sees you elsewhere, (3) silence or win over whoever glimpsed something, (4) plant evidence or a motive on a convincing scapegoat.
- Keep a run short (`20–35 minutes`) and quick to replay (`Time-Loop Replayability`). The player remembers schedules and secrets, so replays become planning for a perfect heist.
- Do not reveal at once that a lie was caught. Let the witness smile and nod, then set the bomb off at the final table, where testimonies cross in front of everyone.

### 3. Dead vs alive
- **Dead:** a "be the killer" game offers `[Lie: 75% success]` on a random roll, and no witness remembers what you said five minutes ago.
- **Alive:** at eight in the morning you push your husband off the deck. You tell the waiter you slept until ten, then slip and chat with another passenger about the weather at nine. At four, around the table, she smiles in front of the captain: "How odd. I thought you slept until ten." The alibi is gone.

### 4. In real games
- Jon Ingold details in [Game Developer's article on how Overboard! is built](https://web.archive.org/web/20240918053416/https://www.gamedeveloper.com/design/how-get-away-murder-overboard) an engine that tracks every statement and physical trace the heroine leaves over eight hours. The final scene becomes a systemic trial that turns the player's own words and contradictions against them, unless they built a solid alibi and planted another suspect.
- In [Jon Ingold's GDC talk "The Burden of Proof"](https://www.youtube.com/watch?v=--3meejDM-U), Ingold explains that the game is built on replaying until you win. The final confrontation goes through the evidence piece by piece (the earring, for example), so the player knows what convicted them this time and starts the next run with different facts.

### 5. In production
- Store each lie as a record, `{claim_id, topic, claimed_value, told_to_npc}`, in an `AlibiLedger`. When the characters gather, compare every pair that shares a `topic`. Different values, or a clash with a `PhysicalFact` the player did not hide, trigger the accusation dialogue.
- Add `Fast-Forward Seen Lines` to replays, plus a short objectives book of what earlier runs uncovered.

### 6. Limits
If success needs one rigid 12-step sequence with no creative alternative, sly planning becomes trial and error. Design at least 3 to 4 ways to get away with it: frame a rival, stage an accident, bribe a witness, or quietly destroy the evidence.

### 7. Taste test
> **Ask:** Can the system detect a contradiction between lies told to two different characters and use it to bring the player down?
>
> **Reject if:** random luck tests (`Speech Check %`) replace logical alibi tracking, or characters ignore what you lied to them about earlier.

## 17. Give every vital fact three routes

**Use when:** you are designing a semi-open investigation or a simulated city that allows emergent solutions.

### 1. Human core
In a linear case you wonder which button the designer wants pressed. In a systemic one (`Systemic Investigation`) you wonder how a real detective would find out who visited this apartment last night. When bribing the guard, sneaking into the camera room, searching the trash, and tracing a café receipt all work, the city becomes opponent and partner.

### 2. In practice
- Apply the `3-Vector Rule` to every vital fact. It must exist in the world through at least three layers: social (ask neighbors, bribe an employee), physical (fingerprint, receipt, key, address book), and digital or archival (camera, call log, employee database).
- Separate the truth from the written dialogue. Every citizen has a living record (name, job, daily schedule, blood type, handwriting, phone number, fingerprints), and the crime leaves traces from that record, never from a script made for the case.
- Make tools that cross over instead of keys for single locks. Fingerprint powder, shoe size matching, the paper phone book, and the `Lockpick` work on any object or door in the city, beyond "mission door 4".
- Price each route differently. The legal way is slower and may close doors, breaking in is faster but brings alarms and pursuit, and bribery drains limited money. The player picks their own detective's style.

### 3. Dead vs alive
- **Dead:** the locked apartment opens only with a key from one bar after one linear conversation, though the window is open, there is a vent, and the detective carries a crowbar. Progress hangs on a single `QuestFlag`.
- **Alive:** you need the name of the colleague who threatened the victim. Break into his office at night and read his mail, pay the restaurant worker 50 coins to describe the man she argued with, or lift a laundry receipt from the apartment trash and match its fingerprint to the company's staff records.

### 4. In real games
- In [the GamesIndustry.biz interview about Shadows of Doubt](https://www.gamesindustry.biz/making-a-true-detective-game-in-shadows-of-doubt), Cole Jefferies describes wanting the player to be the detective, instead of being told a detective's story. So the game got as many routes to the answer as possible, from tracing calls between citizens to checking surveillance cameras and asking neighbors, and the player chooses among them.

### 5. In production
- Model the citizen (`CitizenRecord`) as one `Resource` or SQLite table. The `CaseGenerator` must not invent evidence. It stamps traces from the culprit's own fields: fingerprint, shoe size, the invoice for a weapon bought in a real shop in the city, and the call record with the victim.
- You do not need a city of a thousand. A small noir hotel with 15 characters, daily schedules, call logs, and real keys gives systemic depth at a scope an independent team can control.

### 6. Limits
Total freedom breaks when the chain of evidence is cut or the player drowns in 50 random threads. Start every case from one clear, solid entry point (the crime scene, a specific phone call), then fan out.

### 7. Taste test
> **Ask:** Can two players reach the same suspect in two completely different ways, one social and legal, the other sneaking in the field?
>
> **Reject if:** the case stops dead at one lock or one linear conversation with no physical or archival alternative in the world.

## 18. Tell the player when they are close

**Use when:** players get frustrated because they are a hair away from the right solution.

### 1. Human core
A player spends twenty minutes on a theory with 8 blanks and gets 7 right. A cold "Wrong!" destroys their trust in all of it, and they wipe the board or quit. "You have two mistakes or fewer" does the reverse: they look closer.

### 2. In practice
- Replace right/wrong with a ladder of 4 feedback levels when a deduction board is checked:
  1. **Far (more than 2 mistakes):** "The theory is incomplete or contains several contradictions." Do not say where.
  2. **Very close (`1–2` mistakes):** "You are very close. There are one or two mistakes on this board." Add a light, warm chime.
  3. **One specific mistake (optional, after two close attempts):** a gentle hint at the area ("Check the method") without revealing the word.
  4. **100% complete:** the board locks with the permanent stamp and a quiet sound of celebration.
- Never reveal *which* blank is wrong at level two. That reopens random guessing on a single slot.
- If a case has several independent boards (identities, map, events), give partial feedback for each one separately, so small wins keep the player moving.

### 3. Dead vs alive
- **Dead:** a board of 10 blanks. The player gets 9 right and one weapon wrong, clicks "Check", and the screen shakes red: "Incorrect answer." They start doubting the killer, the victim, and the motive, and clear everything.
- **Alive:** the board glows calm amber: "Two mistakes or fewer." The player rereads only the method, sees they mixed up the two medicine bottles, corrects it, and the case closes.

### 4. In real games
- *The Case of the Golden Idol* tells players when they have `Two or fewer mistakes`, which lowers frustration without spoiling the deduction. On its testing method, the developer says in [Game Developer's report](https://www.gamedeveloper.com/business/-the-case-of-the-golden-idol-i-used-frequent-testing-to-improve-its-mystery-solving) that they relied on test interviews and on watching what players do and say.

### 5. In production
- In `validate_panel(panel_id)`, compute `mismatch_count` (blanks that match none of their `accepted_variants`). Return `enum FeedbackTier { FAR, CLOSE_TWO_OR_FEWER, HINT_AREA, SOLVED }`, with `HINT_AREA` only after two close attempts on the same board.
- Add a short `Cooldown 2–3s`, or require at least one changed blank before checking again, so nobody uses the amber message to swap one word ten times in a row.

### 6. Limits
On a tiny board (two or three blanks), "two mistakes or fewer" always appears, means nothing, and encourages blind guessing. Limit it to boards with 5 blanks or more. For small ones (3–4 blanks), use "one mistake" only when really needed, or an exact match with no levels.

### 7. Taste test
> **Ask:** If a smart player gets 1 blank wrong out of 8, does the game protect their trust in the seven correct deductions and keep them from tearing those down?
>
> **Reject if:** a large board (`>= 5` blanks) answers with a blind "Wrong" that treats `7/8` the same as `0/8`.

## 19. Stop before deduction becomes bookkeeping

**Use when:** a case or DLC is growing and its characters and papers are multiplying.

### 1. Human core
Late in development, more characters start to look like more depth. There is a threshold, the `Roof of Complexity`. Below it the player feels like Sherlock Holmes. Just past it they feel like an accountant checking 40 similar invoices at two in the morning. Good deduction comes from deep relationships between a few elements.

### 2. In practice
- Set a hard cap per case: at most 8 to 12 active characters in one investigation scene, 4 to 6 simultaneous locations or rooms, and 25 active documents at once. Split anything larger into sub-chapters whose results lock in sequence (`Chunked Sub-Mysteries`).
- Measure the `Thinking-to-Bookkeeping Ratio`. If a tester spends more than `30%` of the case switching windows, writing name lists on outside paper, or hunting for a document read ten minutes ago, you are through the roof.
- For final cases, add layers of connection, not volume. The same six rooms and eight characters, plus one hidden relationship that flips the meaning of everything seen, beats three new rooms and ten new witnesses.
- Once a case passes 6 characters, provide organizing tools in the game (face tags, pinned excerpts, a tidy visual tree). The interface absorbs the admin load.

### 3. Dead vs alive
- **Dead:** the last case has 22 suspects with similar foreign names, 14 rooms, and 45 scattered letters. The player opens an outside Excel file to remember which one is Friedrich and which one is Franz.
- **Alive:** the climax has 7 characters with distinct faces and roles in one dining hall, split into three short moments. Each moment locks its own board first, then the three combine into one final deduction.

### 4. In real games
- [Thinky Games' feature with the Color Gray Games developers](https://thinkygames.com/features/how-the-case-of-the-golden-idol-developers-made-one-of-the-decades-best-detective-games-twice/) reports that the expansions *The Spider of Lanka* and *The Lemurian Vampire* tested how sturdy the game's foundations were. The two developers soon hit the `Roof of Complexity`, past which puzzles are neither fun nor practical, and in the sequel looked for ways to expand while keeping the series' identity.
- In [The Roottrees are Dead reviews on VaporLens](https://vaporlens.app/app/2754380/the_roottrees_are_dead), players advise taking detailed notes and organizing information early so threads do not get lost in the huge tree. Others complain about the amount of reading and rechecking.

### 5. In production
- Put a mandatory `Complexity Budget` in every case review: `Characters <= 12`, `Active Docs <= 25`, `Max Cross-Room Jumps for One Clue <= 2`. A case over budget must be split into two consecutive boards (`Part A -> Lock -> Part B`).
- Run playtests with a stopwatch. Log the time spent reopening documents just to recall a name. Past a third of the session, the problem is admin bloat and not clever difficulty.

### 6. Limits
Too much fear of complexity gives thin games with 3 characters solved in two minutes. Aim for layered complexity: split the big monster into 3 clear mental fights that fit together.

### 7. Taste test
> **Ask:** Can an attentive player solve the case with the game's tools and normal memory, without building an outside spreadsheet (`Excel`) to track 20 similar names?
>
> **Reject if:** admin and name hunting take more than `30%` of the solving time in field tests. Split the case or prune its variables.

## 20. Require two or three sources per deduction

**Use when:** you are designing high-value deductions that combine sound, image, and document.

### 1. Human core
An ID card dropped beside the body gives a cheap answer nobody remembers. Three silent fragments mean nothing alone: an accent in an audio scene, a bunk number on the sleeping plan, a wrist tattoo in another death. When they cross on one name in the crew log, players remember it for years.

### 2. In practice
- Design every top-level deduction with a `Triangulation Matrix`:
  - **Visual or spatial source:** a uniform, a work tool, a cabin number, a position on a map.
  - **Audio or verbal source:** an accent, a nickname, a professional rank, a slip of the tongue.
  - **Archival source:** a passenger log, a shift schedule, a cargo list, a group photo.
- Test each source alone. The first should cut the suspects from, say, `30` to `8`, the second from `8` to `2`, and the third to exactly `1`. This `Progressive Narrowing` is the pleasure.
- Protect the player from blind searching between notebooks with a `Quick Cross-Link`: open the map beside the name list, or jump to scenes where the same face appears. The player still does the matching.
- Never let one corner rest on obscure outside knowledge. Any cultural or professional rule (an officer's badge, a chemical symbol) needs its reference inside the game's notebook or dialogue.

### 3. Dead vs alive
- **Dead:** beside the body lies the killer's passport: "Ivan Petrov, carpenter." Identity solved in one second from one source.
- **Alive:** the death scene gives no name, but there is a distinctive shoe beside hammock 42. In an earlier scene the same man speaks Russian and holds a welding tool. The ship's log gives number 42 to two Russians, a cook and an engineer. Three fragments, one name.

### 4. In real games
- Most identities aboard the *Obra Dinn* are never stated outright. They come from crossing the crew log, the numbered hammock map, tattoos and clothes, and accents heard in the moments of death. Emily Short warns in [her article on Return of the Obra Dinn](https://emshort.blog/2019/06/06/return-of-the-obra-dinn-lucas-pope/) that finding the last identities can become tiring and finicky.
- [Predy Games' comparison of deduction games](https://www.predygames.com/en/media/articles/steam-deduction-games-comparison/) shows how scattered clues (an accent, a hat shape, a word in dialogue, an object near a bed) point to one person in *Obra Dinn*. Checking a passport against the city list and the diplomatic seal in *Papers, Please* works the same way.

### 5. In production
- Build an `Attribute Matrix` for every suspect (columns: job, origin/accent, room, scar/object, shift). Verify in code or a simple table that each character has a unique combination of 3 attributes, and that each attribute appears in a different source in the game.
- Add clear `Bookmarks / Tabs` to the desk notebook for comparing two sources side by side.

### 6. Limits
Too many steps for one crossing (6 documents across 5 chapters to name a minor character) exhausts players. Save three-way crossings for deductions that matter, and start the case with two-way ones to build confidence.

### 7. Taste test
> **Ask:** Do the main deductions need two or three independent sources (visual, documentary, verbal) to narrow the field to one person?
>
> **Reject if:** one orphan clue reveals the culprit or settles the puzzle alone, with no need to check it against a second source.

## 21. Let the desk get crowded

**Use when:** you are laying out the desk, its tools, and its rulebooks, and want the space itself to carry difficulty.

### 1. Human core
Action games show rising danger with more enemies. A desk game shows it with less room on the table. On day one there is a passport and a small notebook. By day twenty, permits, vaccine certificates, citations, and wanted posters fill the same table, and finding a spot for the stamp makes your shoulders tense.

### 2. In practice
- Keep the table a fixed size that never expands (for example `60%` of screen width for the interactive surface). No endless scrollbars and no windows floating over the whole screen.
- Give documents different real sizes and shapes: a heavy rulebook that takes a quarter of the table when open, a medium passport, a long folded permit, a tiny secret note that slides under everything. Each new document should cost space.
- Use `Disruptive Clutter` at pressure peaks. A citation prints over the page you were reading, or a traveler drops a secret message among the papers and you have to tuck it into a corner before the inspector arrives.
- In return, offer a limited, earned organizing tool (a clip or sorting edge, or a slightly wider desk bought at the expense of the family's food), so tidying becomes a personal skill.

### 3. Dead vs alive
- **Dead:** a clean row of tabs along the top (`Passport | Permit | Vaccine | Rules`). Each document appears alone at the center on a click, then disappears.
- **Alive:** on day fifteen you open the rulebook on the left and its page covers half the vaccine certificate. You drag the certificate up and it bumps into the wanted notice. You are still comparing dates by eye when the clock starts to sound loud.

### 4. In real games
- In *Papers, Please*, papers piling up on a limited desk raise the difficulty over the weeks without adding health or enemies. Lucas Pope judges on [page 4 of the devlog](https://dukope.com/devlogs/papers-please/tig-04/) that a screen ratio which shrinks the space for shuffling documents is much worse for play.
- A fixed corner for each paper becomes a personal ritual, pressure and skill at once. In [Game Informer's article ten years after Papers, Please](https://www.gameinformer.com/2024/01/02/papers-please-10-years-later), Pope describes the driving question: what does a border inspector with limited resources see, and how are they expected to act?

### 5. In production
- In Godot, bound `DeskDocument` movement with the desk's `Rect2` and a `clamp_to_desk()` function, so no sheet is ever lost off screen. Always leave at least `24px` of any sheet's edge visible and draggable.
- Save where the player put the permanent tools (rulebook, wanted sheet) between visitors. Rebuilding the same layout twenty times is an annoyance, not tension.

### 6. Limits
Intended tension sits close to bad interface. An important document stuck behind a big book, or text overlapping until it is unreadable on small screens, is a UX bug. One click must raise a document to the top at once, and type must stay readable when zoomed.

### 7. Taste test
> **Ask:** As the days pass, does the player develop a personal layout for tools and papers on a tight table that gradually fills up?
>
> **Reject if:** all documents sit in separate digital tabs that never compete for space, or sheets get lost behind each other and the player cannot grab them.

## 22. Make failed checks worth playing

**Use when:** you are writing the results of failed skill or dialogue checks and do not want players addicted to reloading.

### 1. Human core
In most role-playing and detective games a failed check is a wall, so players press `F9` (`Save-Scumming`) until every roll succeeds. They will keep a failure that is as funny and revealing as success, especially if it opens a door the perfect hero would never see.

### 2. In practice
- Ban dead closing lines ("Check failed. The witness is not convinced."). Every failure must produce a new dramatic or comic result that changes the conversation or opens an unexpected side route.
- Let success open the front door and failure break the back window. You fumble a dignified threat and drop your badge, and the guard tells you a secret out of pity. Or the police throw you out of the hotel, and the back alley holds a witness you would never have met at the main entrance.
- Let failure leave a funny or human mark that characters bring up later ("You're the officer who ran out on his bill and hit the wheelchair!"). Shared embarrassment ties players to their character.
- Separate visually the checks that can be retried after learning something new (`White Checks`) from single-attempt ones (`Red Checks`), whose failure is written to be an unforgettable scene.

### 3. Dead vs alive
- **Dead:** a persuasion check, `[62%]`. A red line says "Persuasion failed", the witness answers "I don't want to talk to you", and the option vanishes. The player reloads.
- **Alive:** you try to show stern authority to the inn manager and fail. The detective falls apart and threatens to turn the gun on himself unless the manager talks. The manager and your partner are horrified. You get the information, and everyone has seen how fragile he is.

### 4. In real games
- *Disco Elysium* writes failure branches with the same care and mockery as successes. Justin Keenan explains in [Game Developer's article on the writing](https://www.gamedeveloper.com/business/understanding-the-meaningless-micro-reactive-and-marvellous-writing-of-i-disco-elysium-i-) that the dialogue's job is aesthetic and textural, not instrumental, and that it remembers and answers the player's most trivial decisions (micro-reactivity).
- Some of its best-known scenes, such as the disastrous escape from the hotel bill or trying to get the tie off the fan, come from failed checks. The author of [a Fanfare article on Disco Elysium](https://fanfare.pub/disco-elysium-is-blowing-my-mind-301aec682891) rates its writing and acting above anything coming out of Netflix.

### 5. In production
- In your dialogue tool (Articy, or Dialogue Manager in Godot), give every skill check a required field, `fail_reward_hook`: what does the player gain in story, investigation, or psychology by failing? Approve no check with it empty.
- Never punish failure by losing the only clue that completes the case (`Hard-Lock`). Give that clue another route, or let failure deliver the same truth at a different social or psychological price.

### 6. Limits
If failure is *always better* than success, or costs nothing in relationships or reputation, players stop caring about skills and planning. Keep a real sting: a partner's lost respect, an exposed secret, a longer and harder road to the information.

### 7. Taste test
> **Ask:** If the player fails a major check during an interrogation, do they laugh or gasp and play on out of curiosity, or reach for the reload?
>
> **Reject if:** a failed check leads to a silent wall ("Failed. Conversation over.") with no new scene, no alternative route, and no narrative echo.

## 23. Give each day too few time slots

**Use when:** you are structuring an investigation day so that one run cannot exhaust every suspect.

### 1. Human core
If the player can question every villager, search every cellar, and attend every feast before the verdict, the investigation is a checklist. A real detective runs out of time: while you follow the monk in the library, the evidence burns in the print shop. What you give up shows whom you suspect and whom you trust.

### 2. In practice
- Divide each day into 3 to 5 clear slots (morning, noon, lunch, afternoon, evening), shown through sky light, shadows, and bells more than numbers.
- Offer 3 tempting leads at the same time in every slot, and let the player follow only one (two at most) before it ends. They end up choosing about `40%–55%` of the day's possible leads.
- Do not freeze ignored leads. If the player searches the monastery in the morning and skips the wounded nobleman, he may be dead or gone by afternoon. His testimony is lost for good, and the case continues with what was collected.
- Give meals and rest a tactical, social role. Choosing one family for lunch closes the other tables and shows private tension no formal interrogation could extract.

### 3. Dead vs alive
- **Dead:** a corner clock says "3 hours until the trial", but it only moves once you have questioned all eight suspects, collected all 15 pieces of evidence, and pressed "I'm ready for the trial".
- **Alive:** four slots remain before the city judge arrives. You spend the morning digging up the old grave and leave the printer unwatched. At noon the print shop has burned down, and nobody knows what was in it. You enter court with half the truth.

### 4. In real games
- *Pentiment* divides the day into limited prayer and meal periods that cannot fit every suspect, so you sacrifice promising leads and accuse someone under a deliberate shortage of time. Josh Sawyer says in [Game Developer's article on Pentiment](https://www.gamedeveloper.com/design/the-value-of-small-storytelling-in-obsidan-s-next-rpg-pentiment) that a game concerned only with finding the single real answer is not to their liking.
- In *Overboard!* the ship's clock moves with every action, so being in one place means missing another. In [the GDC talk "The Burden of Proof"](https://www.youtube.com/watch?v=--3meejDM-U), Jon Ingold describes two phases: one in which you make evidence and lie to people, then a confrontation that holds you to what you did and missed.

### 5. In production
- Build the day's events in `DaySchedule.json`, where each investigation scene carries `{available_slots: [MORNING, NOON], duration_slots: 1, expires_after_slot: NOON}`.
- Show a clear visual day clock (such as a sun disc in 4 quarters) and a short note when the player clicks a large lead: "This will take the whole noon period." The sacrifice must be informed.

### 6. Limits
Spend a player's slot on an empty lead and they feel betrayed and stop taking risks. Every lead that costs a slot must pay with something real: if not the killer, then a secret that changes how they see the village, or a new motive.

### 7. Taste test
> **Ask:** Does each investigation day force the player to knowingly give up at least one exciting lead because the slots run out, and does the case still complete without it?
>
> **Reject if:** in one run the player can question every character and search every room (`100%`) before the case closes.

## 24. Put moral choices in the tools

**Use when:** you are turning moral decisions from text buttons into a silent mechanical act.

### 1. Human core
Two shiny boxes, `[A: Show mercy (+10 Good)]` and `[B: Obey the system (+10 Law)]`, expose the game as artificial. In life people stamp an expired passport green, ignore the bribe at the edge of the desk, or pour a nervous customer the wrong drink on purpose. When doing the job is the choice, the player feels complicit.

### 2. In practice
- Remove explicit moral menus wherever the desk tools can express the decision:
  - To help the fugitive, stamp the passport green by hand and take the citation.
  - To expose the criminal or save the victim, press the actual arrest button, or pass the secret note through the slot yourself.
  - To overlook evidence against your friend, leave it out of the case file, hide it in the drawer, or leave it unmarked.
- Never label options with moral terms ("good / evil / corrupt") and never show a karma bar.
- Always let the player break the mechanical rules: accept an incomplete paper, refuse an innocent person, take the bribe, sound the alarm at an unexpected moment. Never lock the green stamp in code for a forged passport.
- Tie the reaction of the person at the window to the hand action itself: a silent grateful look, a scream as the red stamp lands.

### 3. Dead vs alive
- **Dead:** a woman without a permit begs to follow her husband. The desk freezes and a window opens: "(1) Let her through and break the law. (2) Refuse her and do your duty." One option has a heart, the other a scale.
- **Alive:** she begs, slides over an incomplete passport, and no menu appears. You pull down the green stamp, knowing the citation printer will growl in two seconds and take your son's medicine money.

### 4. In real games
- [The Verge's interview with the VA-11 Hall-A developers](https://www.theverge.com/2016/7/12/12159480/va-11-hall-a-cyberpunk-bartender-simulator-sukeban-games-interview) explains the principle: fates and endings change with how you mix the drink instead of through branching dialogue menus. You can add alcohol for a sad customer, serve the exact order, or botch the recipe on purpose.
- In [VaporLens' analysis of Papers, Please reviews](https://vaporlens.app/app/239030/papers_please), moral dilemmas lead the reasons players praise the game. No text button picks them. Your own hand stamps someone's fate.

### 5. In production
- Forbid conditions such as `if !passport.is_valid: approve_stamp.disabled = true`. Keep every desk tool `Always Actionable` and move all the logic into an `ActionObserver` that reads what the player did (stamped, arrested, took the money, hid the paper) and triggers the narrative and financial consequences.
- Give interactive documents `Meaningful Drop Zones`: hand the paper back, trash it, burn it in the ashtray, or pass it to the secret agent. Four physical acts, four story paths, no choice line.

### 6. Limits
A player who never realizes a tool can break a rule (burning the document in the ashtray, say) misses all of it. Introduce what tools can do with a light `Hover Affordance`, or an early day-one situation that forces one unconventional use.

### 7. Taste test
> **Ask:** Can the player settle the most important moral dilemmas with desk tools and hand actions, without a text choice window?
>
> **Reject if:** the system stops play for a button list like `[A: Merciful option / B: Strict option]`, or code prevents breaking the rules.

## 25. Cut straight from lead to lead

**Use when:** you are judging the pace of movement between crime scenes, the desk, and suspects.

### 1. Human core
A 45-second walk through an empty corridor the player has seen six times kills a detective game's momentum. Someone in the middle of a deduction needs film noir cutting: evidence found in the morgue, cut, the suspect's front door. Dead steps cool the idea down.

### 2. In practice
- Run a `10-Second Dead-Walk Audit`. Any stretch of movement longer than 10 continuous seconds with no new visual trace, reactive dialogue, tactical decision, or changing environmental tension is removed or replaced with an instant cut.
- Replace empty backtracking with a `Case-Board / Metro Fast-Cut` map. It opens in one click and takes the player to the next scene in `0.8–1.2 seconds` through an atmospheric transition (rain on a train window, a car door closing, footsteps in the dark).
- Build crime scenes compact and dense. Skip the 20-room mansion with 14 rooms left empty for architectural realism. Build 5 rooms where every square meter holds evidence or a human trace.
- Protect the pace on repeat visits. A first walk through the rainy district can set the mood, once. After that, open direct travel to the location.

### 3. Dead vs alive
- **Dead:** after finding a decisive contradiction in the lab, the player jogs through three empty streets, waits 12 seconds in a slow elevator, and crosses the hotel corridor to ask one question. Then they walk back.
- **Alive:** the player gathers the last thread at the scene, opens the train map, and picks "Harbor Station". One second of black, brakes in the rain, and they are at the suspect's door with the question still burning.

### 4. In real games
- The *Lacuna* team explains in [the devlog on Game Developer](https://www.gamedeveloper.com/design/detective-game-design-puzzles-vs-story-lacuna-devlog-) that all its puzzles come straight from story and dialogue, with no minigames or item combining detached from the tale. Whatever is worth examining gets highlighted automatically, because the team does not see searching as a fun challenge. The highlight marks what can be examined and leaves its meaning to the player, so it does not break entry 02. The focus stays on narrative flow and investigative decisions.
- *The Case of the Golden Idol* (observed in play) has no walking. You move between scene panels with a click, and everything on screen can be examined. *Papers, Please* locks you in one booth, so no second passes outside the decision.

### 5. In production
- At the `Blockout` stage, color each location map green (areas with evidence or witnesses) and gray (empty connecting corridors). If gray exceeds `25%` of the level's area or crossing time, cut it before the `Art Pass`.
- In Godot, build a quick `SceneTransitionCut` that goes from the case notebook to any discovered location with a short, distinctive foley sound (`0.6s`), so slow walking physics never trap the player.

### 6. Limits
Constant cutting with no breath can feel like a PowerPoint deck with no sense of place. Keep one short, deliberate pause (`5–8 seconds`) for major emotional moments only, such as walking in the rain after accusing an old friend while the inner monologue runs.

### 7. Taste test
> **Ask:** In a recording of 15 continuous minutes from the middle of the game, does walking through empty, already explored space take more than `10%` of the time?
>
> **Reject if:** the player must repeatedly cross rooms or streets with nothing new in them just to reach a witness or an office.

## 26. Offer hints in three steps

**Use when:** you are building a help system that rescues stuck players without taking the deduction from them.

### 1. Human core
Even the sharpest player gets stuck, because of a small line in a corner or a company name read an hour ago. Leave them there and they open a `Walkthrough` that spoils the rest. Give them a button that shouts the solution and the puzzle is dead. Ask whether they read the margin under the 1984 photo, and they still solve it themselves.

### 2. In practice
- Give each puzzle or stuck slot 3 separate hint steps. The player opens each one with a new explicit request:
  - **Step 1, `Where to Look`:** point only to the document, room, or person they overlooked ("Look again at the November newspaper ads" or "There is something you missed in the driver's pocket").
  - **Step 2, `What to Compare`:** name the two facts to put side by side without saying the result ("Compare the travel date in the passport with the hotel name on the invoice").
  - **Step 3, `Explicit Logic Bridge`:** explain the logic clearly, or come close to the solution, for someone still fully stuck who would otherwise quit.
- Check eligibility before hinting. If the player has not collected the basic evidence yet, do not spoil the deduction. Say first: "You are still missing a document on the upper floor."
- Add a gentle sound (a sealed envelope opening, a colleague's notebook page turning). Never punish hint use by withholding the good ending or showing a mocking screen.

### 3. Dead vs alive
- **Dead:** a single "Hint" button opens a window: "The killer is Dr. Salim. Put his name in the first blank and the scalpel in the second." The player closes it feeling empty.
- **Alive:** the player cannot identify the cousin in the family tree. The first hint says: "This lady may have appeared in an old music magazine. Try her father's band." They stop there, search, find the article, and fill in the name.

### 4. In real games
- A [VaporLens summary of Steam reviews for The Roottrees are Dead](https://vaporlens.app/app/2754380/the_roottrees_are_dead) reports that many players value its graduated hint system (including the rubber duck hints) because it rescues them without destroying the moment of realization. Others complained about buried threads or hints that did not help.

### 5. In production
- In each case's data table (`HintTable.json`), create a required record for every deduction, an ID plus four fields: `{clue_id, required_discovered_flags, hint_tier1_where, hint_tier2_compare, hint_tier3_bridge}`.
- Write the hints *after* the first two rounds of playtesting, based literally on the points where real testers got stuck and not on your predictions.

### 6. Limits
An assistant that pops up after two minutes of silence ("You seem stuck! Want a hint?") ruins quiet thinking and makes the player feel stupid. Keep hints silent, in a corner of the notebook, on explicit request only. Never push them.

### 7. Taste test
> **Ask:** Can a stuck player use only step 1, then solve the puzzle on their own and keep the full pleasure of "Got it!"?
>
> **Reject if:** a single-step hint reveals the answer directly, or an automatic hint window interrupts the player's thinking without being asked.

## 27. End the game with its first tool

**Use when:** you are designing the final case or the last scene of the game.

### 1. Human core
You spend 8 hours mastering passport checks, and the last 10 minutes throw in a shooting fight, a `QTE`, or a hacking system you never practiced. A strong climax takes the simple tool learned in the first hour and flips its meaning.

### 2. In practice
- Allow no new tool, control, or combat system in the last `15%` of the game. The final chapter reuses and condenses what the player has mastered.
- Build a `Tool Inversion`:
  - In a passport game, the leader's own passport arrives, or your family's, or an agent asks you to use the same stamp and arrest button to settle the fate of the revolution.
  - In a game about matching three fragments in a notebook, the last case reassembles the "missing chapter" that reinterprets every earlier case, in the same notebook, with no new screen.
- Raise tension by overlapping familiar rules instead of inventing strange ones. Make three skills or tools from the early chapters work together.
- Let the player perform the final act with the game's signature physical action (a last stamp, a last name in the notebook, the file closed), never in a passive cutscene that takes the mouse away.

### 3. Dead vs alive
- **Dead:** in its last chapter a quiet desk game becomes a 3D street chase with crude shooting and a `QTE` to dodge the killer's knife. The player dies four times and the ending loses its weight.
- **Alive:** on the last day at the border, rebels storm the wall and the regime's guards close in. No combat mechanic appears. With the same booth window, safe keys, and forged passports collected all month, you decide by hand whether to flee with your family, protect the crossing, or fall with the regime.

### 4. In real games
- In *Papers, Please* (observed in play), the peak moments land because the fateful decision uses desk movements already in the player's fingers. Attention stays on what they are doing with their life.
- From outside the genre, Kim Swift and Erik Wolpaw say in [the GDC 2008 Portal talk](https://www.youtube.com/watch?v=c2YRVWZupwo&t=1440) ([written coverage](https://www.gamedeveloper.com/pc/best-of-gdc-the-secrets-of-i-portal-i-s-huge-success)) that the *GLaDOS* fight failed as a complicated puzzle that ruined the pace. It worked once built on a situation testers had liked: time pressure, a strong visual effect, and an easy puzzle, with a tool already learned (the incinerator).

### 5. In production
- On the first planning page, fix one sentence under `Final_Mechanic_Pledge`: "The last action that ends the game will be performed with [tool from the first 10 minutes]." Check it before producing the final chapter.
- In Godot, reuse the tool scenes (`DeskStamp`, `DeductionBook`, `InterrogationUI`) in the finale and change only their sound, visuals, and dramatic context. That saves weeks and keeps out new `Bugs` that spoil endings.

### 6. Limits
Reuse does not excuse a pale copy of case four. Raise the emotional stakes and flip how the familiar tool is used (from strangers to your own partner, for example), or the ending will feel flat.

### 7. Taste test
> **Ask:** Does the player carry out the climax and the last fateful actions with tools mastered in the first hour, without a new `Tutorial` screen?
>
> **Reject if:** the last 15% of the game shows instructions for a new mechanic (shooting, sudden stealth, `QTE`) that interrupts the player's mastery of the investigation tools.

## 28. Separate a hard puzzle from an unclear start

**Use when:** you are reading tester feedback and need to tell a smart puzzle from a confusing design.

### 1. Human core
"The tester got stuck because the puzzle is smart" is how confusing cases get defended. In a fair hard deduction, players know the question and the evidence and work on the link. In an unclear start, they wonder what is being asked and what can be clicked. That is a design error.

### 2. In practice
- Split your `Playtest Log` into two opposite columns:
  - **`Start-Clarity Friction`:** the player asks aloud "What do I do now?", "Did I miss something invisible?", or "Does this word mean this or that?" Fix 100% of these.
  - **`Valid Deduction Friction`:** the player, deep in comparison, says "Wait... if the guard was here at seven, who closed the gate?" Do not touch these or make them easier.
- Watch the first 90 seconds of every new case. The player should pick up, without confusion, (1) the mysterious event, (2) two clear first places to dig, (3) the question they are trying to answer.
- Keep your mouth shut during tests. If you have to say "Oh, you can click the jacket pocket too", the interface failed. Log the failure and make the pocket readable in the next build.
- Use testers from outside your close circle who never played earlier versions. Old testers know the designer's language and hide an unclear start.

### 3. Dead vs alive
- **Dead:** four testers in a row are stuck for 15 minutes because nobody realized that clicking the photo flips it. The designer decides the game is "for smart people" and ships it. Negative reviews arrive within two days.
- **Alive:** three testers miss the hidden letter in the first two minutes and get lost before the puzzle starts. The envelope's edge gets a contrasting color, the board's title says what is wanted, and the deduction stays exactly as hard.

### 4. In real games
- In [Game Developer's article of reflections on playtesting and Puzzledorf](https://www.gamedeveloper.com/game-platforms/reflections-on-playtesting-and-puzzledorf), the designer draws a firm line, when observing testers, between a puzzle that needs thought and one where the player cannot understand the rules or the starting point.
- The *Golden Idol* developers say in [Game Developer's report on frequent testing](https://www.gamedeveloper.com/business/-the-case-of-the-golden-idol-i-used-frequent-testing-to-improve-its-mystery-solving) that they brought testers in as early as possible, with a regular group of four or five people per scenario, and did not call a scenario finished until its last tests ran smoothly.

### 5. In production
- After each session, use a short form with only 3 questions: (1) "When did you not know *what was wanted*?" (2) "When did you feel smartest?" (3) "Did you find anything interactive by accident?"
- Record screen and microphone (`Think-Aloud Protocol`) in Godot or OBS, so you can tell a lost sigh from an absorbed hum.

### 6. Limits
Answering every complaint leads to `Over-Smoothing`. If one tester is stuck for two minutes on two clear facts, add no giant arrow and no revealing hint. Change the start and the interface when two testers or more are confused, and protect the fair struggle.

### 7. Taste test
> **Ask:** Do 4 out of 5 new testers understand within the first 90 seconds *where to start* and *what they are trying to prove*, without one word from the developer?
>
> **Reject if:** more than one tester gets lost at the start because they missed an interactive element or did not understand the question.

## 29. Freeze the facts of a generated crime

**Use when:** you are mixing procedural generation or live simulation into crimes and evidence.

### 1. Human core
Deduction rests on a contract: a type `B` fingerprint on the weapon and a size `44` shoe print in the mud mean the culprit has both. One print that changes after a save, or a body the simulation simply spawned, breaks trust in the whole game.

### 2. In practice
- Make the crime happen inside the simulation, or generate it with a deterministic event simulator before the case starts. The culprit buys the weapon in a real shop (sales book), walks to the victim's home (street cameras), touches the handle (a fixed fingerprint), and leaves traces of their real blood type and handwriting.
- Enforce an `Immutable Fact Contract`. Freeze a generated case's physical facts in a `Read-Only Case Ledger` that scene reloads, city routines, and character `Despawn` cannot affect.
- Run an `Automated Solvability Solver` on every generated case before the player gets it. It verifies a connected, readable chain of physical evidence from the scene to the real culprit's name through at least two independent routes. On failure, regenerate silently in a fraction of a second.
- Ban `Schrödinger's Killer`. Do not change the killer mid-game in response to player choices unless all earlier physical evidence honestly supports the new reading.

### 3. Dead vs alive
- **Dead:** the game spawns a body with a random fingerprint. After an hour of tracing, the print turns out to belong to no citizen, or the killer named in the code was asleep at home according to the cameras.
- **Alive:** the lobby camera catches a tall person in a green coat at 2:15 a.m. The apartment has a 9mm casing and a thumbprint. The gun seller's book shows the victim's neighbor bought 9mm rounds two days ago, and the print on the neighbor's coffee cup matches.

### 4. In real games
- Cole Jefferies recounts in [the GamesIndustry.biz interview about Shadows of Doubt](https://www.gamesindustry.biz/making-a-true-detective-game-in-shadows-of-doubt) the long work on constraints and safety nets for the procedural generation so that every case can be solved. The killer always leaves fingerprints and kills again if the player is slow, and an in-game newspaper lists everything found at the scene.
- Mark Brown stresses in [the GMTK article on detective games](https://gmtk.substack.com/p/what-makes-a-great-detective-game) that knowing how the world is built and organized is a detective's tool, such as knowing that every home in *Shadows of Doubt* has a box with its resident's birth certificate. Consistent rules give players the nerve to deduce.

### 5. In production
- In any procedural or semi-open system (Godot/C#), write a unit test, `CaseIntegrityTest`, that generates 100 cases in a row and checks 4 constants: (1) the culprit exists and is alive in the city record, (2) every physical clue matches the culprit, (3) no clue points to a deleted object (`Null Ref`), (4) at least two independent routes reach the culprit.
- Store a `CaseFactSnapshot` in the save file itself. Never recompute a physical trace at random on load.

### 6. Limits
Absolute realism can create unsolvable crimes: gloves, a street without cameras, a gun bought for cash a year ago. Solvability comes first. Make the generated culprit leave at least 3 clear physical traces within the world's rules.

### 7. Taste test
> **Ask:** Is every physical trace at the scene (fingerprint, time, invoice, camera) fixed, consistent with the culprit's record, and unchanged by a scene reload?
>
> **Reject if:** one physical clue contradicts the solution in the code, or the generation check fails to prove a verifiable route to the solution.

## 30. Test the logic on strangers before the art

**Use when:** you are checking that every chain of deduction is fair before you approve a case for good.

### 1. Human core
You have known the truth from the first minute, so you step over the logical gaps like someone at home stepping over a broken stair in the dark. What looks obvious may be an impossible leap for a first-time player. Early blind tests break this `Author Bias`.

### 2. In practice
- Run a `Paper/Text Blind Test` before drawing any art or building the 3D scene. Print the clue texts, the documents, and a crude sketch, and hand them to three people who have never heard of the case. If the logic collapses on paper, no noir art will save it.
- After every successful solution, ask: "Tell me aloud *how* you got to this answer." This exposes `False Positives`: testers who got there by luck, linguistic elimination, or a wrong reading that happened to match the right name.
- Test early and often in small groups (`3–5` new testers per version). The first 3 testers usually expose the worst logic gaps, before audio and art make changes expensive.
- Write down the alternative readings smart testers offer. If two testers propose a coherent account that *fits all your evidence* and is not your solution, the fault is in your case. Plant a decisive clue that excludes it, or accept it if it is equivalent.

### 3. Dead vs alive
- **Dead:** a developer spends a year writing, drawing, and voicing 8 cases without showing a stranger. One test runs a week before launch. The tester "finished the case", and nobody asks how.
- **Alive:** case three goes to 4 strangers as raw text and draft drawings. Two name the killer "because he's the only one with a creepy smile". The developer plants a real timing clue in the kitchen letter and tests on 3 new people until everyone gets there by evidence.

### 4. In real games
- The developers of *The Case of the Golden Idol* describe in [Game Developer's report on frequent testing](https://www.gamedeveloper.com/business/-the-case-of-the-golden-idol-i-used-frequent-testing-to-improve-its-mystery-solving) how they tested each scenario early, from prototypes with temporary art or even Excel tables, to learn which parts needed simplifying and which needed hiding.
- [Wayline's article on avoiding false positives in player testing](https://www.wayline.io/blog/comparing-player-testing-avoid-false-positives) explains why measuring whether the tester succeeded is not enough: success through guessing or misunderstanding hides serious design flaws that only show when you hear the player's full chain of thought.

### 5. In production
- Add a mandatory `Pipeline Gate` before final art or voice acting, the `Blind Logic Sign-Off`. No background is drawn and no line recorded until 3 strangers in a row have solved the case and each has explained the correct chain of deduction in their own words.
- Keep a `playtest_bias_log.md` per case: leaps where players stumbled, false positives found, and the change made to close each gap.

### 6. Limits
Friends who played the first draft carry prior knowledge, so retesting on them gives false safety. Every substantial revision needs people who have never seen the case.

### 7. Taste test
> **Ask:** Before final art, has the case passed a blind test with at least 3 strangers who explained their correct deduction in their own words, with no guessing and no spoken help?
>
> **Reject if:** a case is approved on the writer's confidence alone, or a tester's lucky success (`False Positive`) is accepted without checking the steps of their thinking.
