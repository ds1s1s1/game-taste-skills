# Action roguelite with story: dialogue

30 entries. Read the index, then only the entries you need.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Make hub characters react to the last run](#01-make-hub-characters-react-to-the-last-run) | You are building the dialogue system for a hub, or for characters who return after every death and run. |
| 02 | [Let players interrupt a speaker in real time](#02-let-players-interrupt-a-speaker-in-real-time) | You worry that story scenes will become passive breaks that cut the player off from the fight. |
| 03 | [Cut lines down to combat tempo](#03-cut-lines-down-to-combat-tempo) | You are reviewing the length of text boxes between combat rooms or just before a boss door. |
| 04 | [Test every voice with the names removed](#04-test-every-voice-with-the-names-removed) | You suspect that all your characters talk with one writer's mind and tone. |
| 05 | [Write around the feeling](#05-write-around-the-feeling) | You are writing anger, guilt, or betrayal and want to avoid characters announcing their emotions. |
| 06 | [Perform the line with pauses, speed, and shake](#06-perform-the-line-with-pauses-speed-and-shake) | Your game is silent or uses synthetic voices, and the text itself has to carry the tension. |
| 07 | [Escalate boss banter with every rematch](#07-escalate-boss-banter-with-every-rematch) | You are writing boss entrance lines for players who will die to that boss many times. |
| 08 | [Put combat barks on strict cooldowns](#08-put-combat-barks-on-strict-cooldowns) | You are writing quick combat and exploration lines and setting the rules that stop them repeating. |
| 09 | [Use gallows humor as a pressure valve](#09-use-gallows-humor-as-a-pressure-valve) | The game's tone has become so grim that the hero is losing their charm. |
| 10 | [Build solemn speech from concrete nouns](#10-build-solemn-speech-from-concrete-nouns) | You are writing dark fantasy, churches, or fallen kingdoms and want gravity without cliché. |
| 11 | [Change how they address the hero](#11-change-how-they-address-the-hero) | You are building a long emotional arc between the hero and allies or rivals without direct speeches. |
| 12 | [Write closed-room scenes as duels](#12-write-closed-room-scenes-as-duels) | You are writing an interrogation, a therapy session, or a verbal confrontation between two characters. |
| 13 | [Let the hub cast talk without the hero](#13-let-the-hub-cast-talk-without-the-hero) | You want hub and world characters to have lives and relationships that do not depend on the player. |
| 14 | [Cut lines that describe what players see](#14-cut-lines-that-describe-what-players-see) | You are doing the final edit and cutting lines that repeat what the screen or the play already shows. |
| 15 | [Give the silent hero a body in conversation](#15-give-the-silent-hero-a-body-in-conversation) | Your hero is mute or silent and you want the player to feel their presence in a conversation. |
| 16 | [Let ancient speech be only partly understood](#16-let-ancient-speech-be-only-partly-understood) | You are designing ancient beings or relic texts that the player should enjoy deciphering. |
| 17 | [Write choices as attitudes](#17-write-choices-as-attitudes) | You are designing a choice tree that should express the hero's mood and resistance. |
| 18 | [Hide the painful line inside small talk](#18-hide-the-painful-line-inside-small-talk) | You are preparing an emotional break or shock and want it to land without melodrama. |
| 19 | [Strip machine-written patterns from your drafts](#19-strip-machine-written-patterns-from-your-drafts) | You are cleaning drafts of matching rhetorical templates and lifeless synthetic language. |
| 20 | [Record whole lines and direct every actor](#20-record-whole-lines-and-direct-every-actor) | You are preparing voice sessions and want to avoid audible seams in assembled sentences. |
| 21 | [Earn the line players will quote](#21-earn-the-line-players-will-quote) | You are writing the climax line before a fateful boss or a reveal, and want players to remember it. |
| 22 | [Let a dying boss drop the mask](#22-let-a-dying-boss-drop-the-mask) | You are writing a defeated boss's last line and want victory to turn into reflection. |
| 23 | [Make dialogue survive any exploration order](#23-make-dialogue-survive-any-exploration-order) | Your metroidvania or roguelite is open enough that players can reach bosses and areas in any order. |
| 24 | [Have characters notice what the hero wears](#24-have-characters-notice-what-the-hero-wears) | You are writing reactions to charms, weapons, and scars that the player chose or earned. |
| 25 | [Localize into living Standard Arabic](#25-localize-into-living-standard-arabic) | You are choosing the Arabic tone of your game, between stiff news-anchor language and narrow local dialects. |
| 26 | [Recreate jokes and idioms for Arabic players](#26-recreate-jokes-and-idioms-for-arabic-players) | You are localizing dark jokes, biting replies, and English idioms into Arabic. |
| 27 | [Tag gender and number for Arabic strings](#27-tag-gender-and-number-for-arabic-strings) | You are building the string table and variables, before anything goes to an Arabic translator. |
| 28 | [Give each archetype its own Arabic register](#28-give-each-archetype-its-own-arabic-register) | You are setting the Arabic voice of each character type: the god, the killer, the sage, the child. |
| 29 | [Rebuild the dialogue box for Arabic reading](#29-rebuild-the-dialogue-box-for-arabic-reading) | You are setting Arabic fonts, right-to-left layout, and interrupt timers in a fast game's interface. |
| 30 | [Keep one context bible for all dialogue](#30-keep-one-context-bible-for-all-dialogue) | You are setting up the shared database for writers, actors, and localizers. |

## 01. Make hub characters react to the last run

**Use when:** you are building the dialogue system for a hub, or for characters who return after every death and run.

### 1. Human core
A player walks back into the hub still annoyed by the weapon that failed them or the boss that landed the last hit. When someone there mentions that exact hit, the hub becomes a place where people were watching, and the player wants to hear what they will say about the next disaster.

### 2. In practice
- **Five-tier priority queue:** on each return, rank the available lines strictly: (1) a new major story event, (2) a reaction to the last cause of death or a specific boss, (3) a comment on the weapon or odd build just used, (4) a step in a personal relationship, (5) a generic `Fallback`, only when every tier above is empty.
- **Run memory:** store up to 8 precise variables per run, starting with `last_killer_id`, `last_weapon_id`, `run_duration`, `hp_on_boss_entry`, `streak_losses_to_same_boss`, and `first_time_biome`. Build conditions from at least two of them.
- **3:1 specific to generic:** for every `Fallback` line, write 3 lines conditioned on real play events, so nobody runs out in the first 20 hours.
- **No condition twice in a row:** mark first-time comments `consumed_once`, and put `cooldown_runs = 5` on repeatable comments about the same cause of death.

### 3. Dead vs alive
The player just died to poison in the factory, holding a spear.
- **Dead:** "Welcome back, warrior! I'm sorry you fell on your last run. Don't give up. Try again with more strength!"
- **Alive:** "I could smell the mercury before you got to the door. Let me guess. You thought the spear gave you enough reach."

### 4. In real games
- *Hades* has more than 22,000 spoken lines that respond to your relationships, how Zagreus died, and what he carries. If the dog kills you or you fall in the lava in Asphodel, Hypnos jokes innocently about that death, which takes the edge off. [Dive Into the Dialogue of Hades at GDC 2021](https://www.gamedeveloper.com/audio/dive-into-the-dialogue-of-i-hades-i-at-gdc-2021) notes that all of this dialogue is voiced.
- Greg Kasavin explains in [ScreenHub — Supergiant's Unique Approach to Narrative](https://www.screenhub.com.au/news/features/hades-greg-kasavin-breaks-down-supergiants-unique-approach-to-narrative-262459-1429512/) that players attach to the cast because characters notice small, changing details of their play, more than because of the epic plot.

### 5. In production
In Godot 4 or elsewhere, replace the `if/else` tree in each character script with a `DialogueRule` `Resource` (or a row in an auto-imported CSV/JSON table) with `priority: int`, `conditions: Dictionary`, `once_only: bool`, and `cooldown_runs: int`. When a run ends, `RunTelemetry` sends a flat dictionary of facts (`RunFacts`) to `DialogueDirector`, which sorts the eligible lines for each hub character once, during the loading screen.

### 6. Limits
Reacting to trivia, such as opening an ordinary chest, buries the story in chatter and inflates writing and voice costs. If a crowded queue delays a comment by 6 runs, the character seems to have just remembered an old death.

### 7. Taste test
> **Ask:** If the player dies three times in a row, three different ways, will the same character seem to have seen each one?
>
> **Reject if:** a character uses a generic line that fits any run and any death ("Better luck next time") twice within the first 5 runs. Rebuild the conditions and priorities.

## 02. Let players interrupt a speaker in real time

**Use when:** you worry that story scenes will become passive breaks that cut the player off from the fight.

### 1. Human core
Someone who has just left a fight at 60 frames per second is still wound up, and will mash through a long scene with only a "Next" button. Let them cut off a liar mid-sentence, or hear a slip of the tongue only if they hold their temper, and the scene keeps the fight's tension.

### 2. In practice
- **Red interrupt window:** show the aggressive option while the line is still typing, on a bar that shrinks over 2.2 to 3.5 seconds. Calm or revealing replies open only after the full line has been heard.
- **Both choices cost something:** interrupting gives momentary control, exposes the hero's impatience, or starts the fight sooner. Waiting may reveal hidden information, a boss's weak point, or the opponent's mistake.
- **Mid-syllable cutoff:** on interrupt, stop the line dead with a dash mid-word, play a faint stumble or caught breath, and change the speaker's expression, so the rudeness registers.
- **Charged scenes only:** use the timer for interrogations, threats, and confrontations, never for friendly chat with the hub blacksmith.

### 3. Dead vs alive
- **Dead:** the enemy delivers two full paragraphs with no input, then a static menu appears: "1. I will kill you. 2. Tell me more about your plan. 3. Goodbye."
- **Alive:** the line types out: "Listen, I didn't know the kid was in the warehouse when I gave the burn ord-" A red bar burns down for 2.5 seconds beside **[INTERRUPT: "You lied on the first word."]** If the player waits, he finishes and names who really gave the order.

### 4. In real games
- In *Katana ZERO*, Justin Stander put a timed bar under the scene that fills with red first and lets Zero cut off his psychiatrist or his victims. [How Katana ZERO Brought Action Into Cutscenes](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes) explains how this carries combat tension into talking scenes and exposes the hero's disturbed state.
- [Katana ZERO and the Metalanguage of Violence](https://medium.com/@jpnogueira/katana-zero-and-the-metalanguage-of-violence-675929b4547e) analyzes how fast interruption makes the player complicit in Zero's aggression: they often cut off a frightened victim out of action rhythm, then learn too late that they silenced a detail that would have changed how they saw the massacre.

### 5. In production
Add a separate `interrupt_timer` to `DialogueBox` that runs alongside the text reveal in `RichTextLabel` (`visible_characters`). Give each line two optional fields: `interrupt_choice_id` and `interrupt_window_sec`. In Arabic (RTL), drain the bar toward the right or the center. Ignore presses for the first 0.45 seconds (`input_grace_sec`), so the player reads two clear words and a late press from the previous room does not cut the line.

### 6. Limits
If an average reader, in Arabic or any language, cannot finish the option before the bar ends, the system is a lottery that players disable or resent. If every line can be interrupted, quiet emotional ones included, the mechanic loses its threat and tires people.

### 7. Taste test
> **Ask:** In playtests, did the player feel torn between shutting the speaker up now and hearing the rest?
>
> **Reject if:** the player can always interrupt everyone without losing information or an emotional note, or is made to wait although both options lead to the same canned reply. Redesign the consequences.

## 03. Cut lines down to combat tempo

**Use when:** you are reviewing the length of text boxes between combat rooms or just before a boss door.

### 1. Human core
In a fast action game the eye picks up text the way it picks up a sword glint. More than three lines in a combat room or at a boss gate feels like a handbrake at full sprint. A two-second line that carries tone, history, and threat can last the player through two minutes of fighting.

### 2. In practice
- **Two-line ceiling:** in active play areas, no bubble exceeds 18 to 22 English words per screen (12 to 16 in Arabic, about 14 as a target). If the meaning needs more, split it into a quick exchange.
- **Enter late, leave early:** delete greetings ("Hello, how are you today?") and sign-offs ("Well, see you later, my friend"). Start inside the tension and end on an open note that sends the player moving.
- **Double load:** every line reveals character and moves the stakes of the scene. Strike any line that does only one job, whether dry information or decoration.
- **Stopwatch pass:** read every box aloud and aim for 3 seconds. If a line right before a fight takes more than 3.5, cut 30% of its words. This is stricter than the word ceiling, and before a fight it wins.

### 3. Dead vs alive
At the boss door, a prisoner speaks.
- **Dead:** "Welcome, stranger, to the ancient Temple of Ash. It has been a long time since anyone dared enter, and I must warn you that the guardian behind this door is very strong and will show you no mercy."
- **Alive:** "Hear the chains? He hasn't eaten since the king fell."

### 4. In real games
- In *Hades*, talk during a run is a short exchange when you pick up a boon. The god appears, shows a flash of personality or family jealousy in seconds, and the fight resumes before your hands cool. [Hades' Fast-Paced Storytelling — Game Developer](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) observes that the first boon teaches the player from the start that talking to the gods pays.
- The rules on brevity in [8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue) match the text boxes in *Celeste* and *Hollow Knight*, where Theo and Quirrel deliver their warmest moments in a handful of words.

### 5. In production
Set a hard limit in your dialogue table linter (`lint_dialogue.py`): `MAX_CHARS_COMBAT_BOX = 95` characters for Arabic and `110` for English. Have it warn about any text past two lines at 1080p in the real dialogue box. Tag every scene with a `pacing_zone`: `hub_relaxed`, `pre_boss_tight`, or `mid_run_flash`. The hub allows 4 to 6 quick exchanges. `pre_boss_tight` allows 2 at most.

### 6. Limits
Compress too far and people sound like military telegrams, or like riddles with no answer. After a great boss, in a camp or a quiet hub, let the dialogue breathe. The change of rhythm makes the warmth noticeable.

### 7. Taste test
> **Ask:** Mid-run, can a player read the whole box in one glance without lifting a finger off movement or wanting to mash skip?
>
> **Reject if:** more than 20% of dialogue boxes outside the hub run past 3 consecutive lines, or the opening line contains an empty formal greeting. Cut it now.

## 04. Test every voice with the names removed

**Use when:** you suspect that all your characters talk with one writer's mind and tone.

### 1. Human core
If five characters share the same sentence length, politeness, and rhythm, the player hears one author in five hats. A fighter who measures everything by the weight of a weapon, or an old woman who dodges questions with a sarcastic proverb, can be heard even in a game with no voice acting.

### 2. In practice
- **Voice DNA card:** before writing a line, fix four limits for each main character: (1) average sentence length (clipped, 4 to 6 words, or flowing, 12+), (2) source of metaphors (smithing, ritual, trade, anatomy, the street), (3) handling of questions (dodge, answer with a question, interrupt), (4) one quiet grammatical habit (opening with a correction, dropping the subject).
- **Blackout test:** paste 3 lines from each of 5 characters into one document, strip names and portraits, and shuffle. If a colleague who did not write it cannot place 80% of the lines right away, the voices have failed.
- **Contrast inside the scene:** never pair two characters with the same verbal rhythm. Give a dry, terse hero a theatrical chatterbox, or someone cautious who talks in circles.
- **Forbidden words:** list 5 words each character would never say because of upbringing and class: no "strategically speaking" from a wounded fighter, no modern jokes from a strict monk.

### 3. Dead vs alive
Three characters warn about the corridor ahead.
- **Dead:** Commander: "We must be very careful, the path ahead is full of danger." / Thief: "You're right, there's danger all around us." / Scholar: "Yes, caution is needed. The coming threats are very serious."
- **Alive:** Commander: "Shield first. A neck that goes round that corner stays there." / Thief: "You smell the traps, or is your nose still blocked from the last room?" / Scholar: "Three gears, one turn every four seconds. If you are fond of your fingers, wait for the second click."

### 4. In real games
- In *Hades*, Dionysus (unhurried, overfriendly, full of "man") cannot be confused with curt, dry Thanatos or stiff, grand Hades, which fits the principle of distinct voices in [(301) Game Writing — GDC Vault](<https://gdcvault.com/play/1015167/(301)-Game-Writing>). In *Nine Sols*, Yi's cold sentences carry guilt and scientific calculation, while Shuanshuan's innocent open questions crack his hardness.
- [8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue) shows the effect of a distinct vocabulary. In *Hollow Knight*, two words from arrogant Zote separate him from sharp, composed Hornet or humming Cornifer.

### 5. In production
Give each character half a page at most in `character_voice_sheet.md`: one anchor line, 6 favorite words, 5 forbidden words. Run the blackout test first on every new scene, especially with several writers or a translator. Require localizers to keep the contrast in rhythm instead of melting everyone into one translation style.

### 6. Limits
A character who ends every sentence with the same tic, or speaks incomprehensibly to be different, becomes a running joke with no credibility when tragedy arrives. Build the voice from how they think.

### 7. Taste test
> **Ask:** With names and portraits removed from a scene of three characters, can you identify each speaker from sentence rhythm and vocabulary alone?
>
> **Reject if:** you can swap two characters' lines without hearing something wrong at once. Rewrite the scene starting from who those two people are.

## 05. Write around the feeling

**Use when:** you are writing anger, guilt, or betrayal and want to avoid characters announcing their emotions.

### 1. Human core
People who are afraid, betrayed, or guilty rarely describe it with a therapist's precision. They change the subject, pick at a trivial detail, get rude, or turn very polite while planning harm. When the line says one thing and the wound is somewhere else, the player finds the wound alone and believes it.

### 2. In practice
- **Two-pass draft:** first write what the character means ("You betrayed me and I'm afraid you'll die"). Delete all of it, then rewrite through a substitute action or physical subject: the broken weapon, the undressed wound, the dinner that went cold.
- **No named emotions:** ban direct statements such as "I'm so sad," "You make me feel guilty," `"I feel betrayed"`, and `"I am angry right now"`. The one rare exception is a character lying to themselves.
- **Body against words:** pair the line with a small movement or object that contradicts it: "Leave, I don't care," from someone tightening a bowstring until it nearly snaps.
- **Oblique answer:** answer a wounding question ("Did you know she would fall?") without a yes or no, in words that expose more than a confession: "The gate closed on schedule. That was my job."

### 3. Dead vs alive
A sister meets the climber who let her brother fall and came home wearing his ring.
- **Dead:** "I feel so angry and betrayed right now because you left my brother to die there! I will never forgive you!"
- **Alive:** "Still wearing his ring. No, keep it. A hand that let go of his rope shouldn't have to be empty."

### 4. In real games
- On the surface, Zero's sessions with his psychiatrist in *Katana ZERO* are about reports, doses, and the plan. Underneath are distrust and buried guilt. [How Katana ZERO Brought Action Into Cutscenes](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes) explains that interrupts keep you thinking about what cutting someone off might cause, so a session plays like a duel of nerves.
- [8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue) asks for implied meaning beneath the literal line. In *Celeste*, Madeline hides her fear of failure behind her stubborn claim that she is simply climbing a mountain. In *Nine Sols*, Yi hides late tenderness for his sister and the child behind dry science, and his actions give him away.

### 5. In production
Add a required `subtext_intent` column beside `dialogue_text` in the dialogue table. The two must never match. If the intent says "wants her to stay, too proud to ask" and the line says "Please don't go," reject it and write something like "The storm will have your bridge by dawn. Do what you like." It also tells voice actors and localizers which hidden tone to play.

### 6. Limits
Disguise everything and the player no longer knows what the character wants or what the conflict is. A rare moment, such as the climax of the last act after hours of holding back, deserves one open outburst.

### 7. Taste test
> **Ask:** Does every important emotional scene have at least one line that says one thing while the player immediately understands something deeper or opposite?
>
> **Reject if:** a character explains their state to the player with lines like "I feel..." or "The reason I'm angry is..." Strike it and rebuild on an action or a concrete object.

## 06. Perform the line with pauses, speed, and shake

**Use when:** your game is silent or uses synthetic voices, and the text itself has to carry the tension.

### 1. Human core
Most indie metroidvanias cannot afford to record thousands of lines, yet in *Celeste* or *Katana ZERO* you feel you heard the gasp and the hesitation before a lie. Text that appears over time can act. A 0.45 second pause before one word, or a slight shake with a shift in synth pitch, can beat an average voice performance.

### 2. In practice
- **Five tags, no more:** `[pause=0.35]` for hesitation or a breath, `[speed=0.4]` for a whisper or weakness, `[speed=2.2]` for a rush or panic, `[shake]` for anger or trembling, `[wave]` for mockery, hallucination, or sorcery. Tune the numbers per line. Do not add tags.
- **Synth voice blips:** give each character a base pitch, a narrow random range (`±6%`), and a different waveform. Silence the blips completely on punctuation and pauses. Players should tell child, elder, and machine apart in under two seconds.
- **One shaking word per sentence:** never shake or redden the whole sentence. Put the effect on the single word that wounds: the forbidden name, the threat, the lie.
- **Arabic shakes by the word:** if your engine breaks the joins between Arabic letters (ligatures) when it moves them singly, apply `[shake]` and `[wave]` at `word-level`, or use a text shaper with full HarfBuzz support such as Godot 4's `TextServerAdvanced`.

### 3. Dead vs alive
- **Dead:** the whole line appears at once, or types at one flat speed with the same beep every character uses: "You... are not... who I was waiting for! Get out of here right now!"
- **Alive:** `"You're... [pause=0.45][speed=0.55]not him. [pause=0.6][speed=1.4]Get away from that [shake]door[/shake]."` The blip pitch drops on "not him," then sharpens suddenly on "Get away."

### 4. In real games
- [How Katana ZERO Brought Action Into Cutscenes](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes) shows how the game colors and moves its text (wavy purple for a condescending or frightened speaker, trembling red for an angry one) and shakes the screen to convey emotion, panic attacks under the drug Chronos, and killers' sarcasm, with no human voice.
- In *Celeste*, the text trembles and slows in time with rhythmic breathing and a distinctive blip when Madeline has a panic attack on the gondola. *Hollow Knight* plays short unintelligible vocalizations as text appears, such as Cornifer's humming or Hornet's sharp "Shaw!", which fix each character in the player's ear.

### 5. In production
In Godot 4, use `RichTextLabel` with a custom `RichTextEffect` for `shake`/`wave`, and a small parser that pulls `[pause=x]` and `[speed=x]` into an array of events tied to a word or letter index before display. The first confirm press completes the line (`instant_reveal`), so replays never wait on slow pauses. Only a second press advances, so nobody loses a sentence.

### 6. Limits
Text that jumps, changes color, and shakes in every ordinary line tires the eye and hurts readability, above all for players sensitive to motion. Very slow text (`[speed=0.3]`) with no instant skip kills patience on repeated runs.

### 7. Taste test
> **Ask:** With the sound off, can you tell from the letters alone where the character hesitated and where they exploded?
>
> **Reject if:** every line runs at the same fixed speed like an old typewriter, or joined Arabic letters come apart under shake or color. Fix it before you ship.

## 07. Escalate boss banter with every rematch

**Use when:** you are writing boss entrance lines for players who will die to that boss many times.

### 1. Human core
A player may lose to one boss five or ten times. If attempt seven opens with the same speech about defiling his hall, he is a recording to skip. If he mocks the stubbornness, changes tone when he nearly loses, and later admits the player's skill, the defeats build a feud.

### 2. In practice
- **Five-stage rematch arc:** write each major boss 5 sets of very short lines (one line, plus a quick reply or silence): (1) first meeting: dread and identity; (2) early loss: mockery; (3) reached phase two: wary respect; (4) beaten in an earlier run: rivalry or bitterness; (5) a weapon or odd state (`Low HP`, or gear that was his).
- **Three-second rematch rule:** the first introduction may run 8 to 12 seconds. From the second attempt on, the exchange takes 2.5 to 3.5 seconds, spoken while the hero walks in or the boss raises his weapon, without taking control away.
- **Notice new tactics:** if the player swapped weapons or parried a lot last time, write a line that says so.
- **Closing reserve:** after those, rotate 3 extra lines of 3 to 5 words at random, never the same one twice running.

### 3. Dead vs alive
- **Dead:** attempts 1 and 8 are identical: "Foolish intruder! You made a grave mistake entering the Flame Sanctum, and I shall make you regret it!"
- **Alive:** Attempt 1: "New sword. It hasn't met real steel yet." / Attempt 3, after a close loss: "One more second and you'd have had my shoulder. Show me what you learned." / Attempt 6, after the player beat him in an earlier run: "You brought the iron collar back. Good. I wasn't going to let that be our last word."

### 4. In real games
- In *Hades*, the openers of Megaera and of Theseus and Asterius move from surprise and contempt to personal irritation and family sniping once you beat them, bring a certain weapon, or return after defeating Hades. Kasavin says responsiveness is a constant goal of their narrative design ([How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death)). [Dive Into the Dialogue of Hades at GDC 2021](https://www.gamedeveloper.com/audio/dive-into-the-dialogue-of-i-hades-i-at-gdc-2021) covers how that huge script was optimized for voice production.
- In *Hollow Knight*, Hornet's rematch entrance is a confident stance and a sharp cry. In *Nine Sols*, a second meeting carries what you now know of the boss's tragedy and ideology, and puts you straight back into the parry rhythm.

### 5. In production
Keep a permanent save record per boss (`boss_history[boss_id]`): `attempts`, `wins`, `reached_phase_2`, `last_death_phase`, `last_player_weapon`. In `enter_arena()`, if `attempts > 1`, play `fast_intro`: the hero keeps moving while a speech bubble sits over the boss, with no camera lock or repeated cinematic.

### 6. Limits
Lock control for 10 seconds on every attempt and the player will curse the best dialogue ever written. Never make a solemn, silent boss (such as the Hollow Knight) joke on every attempt.

### 7. Taste test
> **Ask:** After 4 straight losses to one boss, do his words keep up with the history without adding one second of waiting?
>
> **Reject if:** the boss repeats his opening on the second and third attempt, or the player must skip the scene by hand on every return.

## 08. Put combat barks on strict cooldowns

**Use when:** you are writing quick combat and exploration lines and setting the rules that stop them repeating.

### 1. Human core
A short remark as the hero clears a trap or finds a secret door keeps the character present without freezing the screen. Hear it on every critical hit or coin and players mute the whole game. The cooldown matters as much as the writing.

### 2. In practice
- **Five-word limit:** a combat bark is 2 to 5 words (up to 6 in Arabic). Eyes and ears are busy with parries and positioning.
- **Two cooldowns:** leave at least 14 to 20 seconds between any two barks, and at least 90 to 120 seconds between barks for the same event, such as surviving at low health or killing a certain enemy. Keep an `LRU` log that blocks a line until at least 8 different lines have played and 5 minutes have passed.
- **Probability gate:** fire at 100% only for rare events with dramatic weight, such as entering a new area for the first time or finishing a boss on your last breath. Common events (critical hits, loot) fire at 15% to 25%.
- **Combat audio comes first:** if an enemy is playing a dangerous telegraph (`telegraph_sfx`), delay or cancel the bark at once. A charming line must never cover a warning.

### 3. Dead vs alive
- **Dead:** every 5 seconds: "Take that! That was a really strong hit! I will defeat you all!"
- **Alive:** after surviving on 5% health, at most once every 3 minutes and never the same line inside 5: "Closer than I'd like." On breaking a heavy enemy's armor: "There. Rust gives eventually."

### 4. In real games
- In *Hades*, combat lines from Zagreus and the gods are short and spaced out, so they add flavor without competing with projectiles or grating after 50 hours. They belong to a huge script optimized for voice production, according to [Dive Into the Dialogue of Hades at GDC 2021](https://www.gamedeveloper.com/audio/dive-into-the-dialogue-of-i-hades-i-at-gdc-2021), and to the bickering between gods that [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) says draws players in.
- In *Dead Cells*, the silent Beheaded comments sparingly. A small bubble flashes over his head as he examines a corpse or a sarcastic sign, and it does not stop his run or repeat in ordinary combat rooms.

### 5. In production
Build one central `BarkManager` that receives signals (`on_low_hp`, `on_parry_streak`, `on_secret_found`) and passes them through three checks: `global_cooldown_ready && category_cooldown_ready && !boss_telegraph_active`. Show the text in a small, high-contrast `WorldSpaceLabel` over the character for 1.8 to 2.4 seconds, then fade it. Add accessibility options for a larger font and a semi-transparent backing.

### 6. Limits
Barks that tell players what they just did ("I found a key!", "My health is low!") insult them, and they ruin forests and ruins that depend on silence and isolation. In areas built on exploration horror or quiet tension, switch combat barks off completely.

### 7. Taste test
> **Ask:** Over 45 straight minutes of combat, does each bark land as a smile or a light presence, without the tester having to tune out a line they heard minutes ago?
>
> **Reject if:** any combat bark plays twice within 5 minutes, a bubble hides an enemy projectile, or a bark's audio covers a parry cue. Tighten the cooldowns at once.

## 09. Use gallows humor as a pressure valve

**Use when:** the game's tone has become so grim that the hero is losing their charm.

### 1. Human core
Constant gloom goes numb, then becomes funny by accident. Someone who laughs bitterly at dying again and again shows courage and takes nothing from the tragedy. When that person later stops joking, the player knows something has broken.

### 2. In practice
- **Mock the ordeal, never the stakes:** the hero can mock their own pain, the stupidity of their last death, or an opponent's vanity. They never wink at the camera over a real loss or a companion's death.
- **Deadpan and dry:** one short sentence, straight face, no exclamation marks, no explanation. The laugh comes from the gap between the situation and the flat comment.
- **80/20 split:** in a dark or tense game, keep wit to 15% to 20% of the dialogue, so it gives room to breathe and does not turn into superhero quips.
- **Dignity while bleeding:** for each joke, decide whether it comes from a person trying to keep their mind together or a writer showing off at the scene's expense. Delete the second kind.

### 3. Dead vs alive
- **Dead:** "Whoa! A giant demon from hell? Well... THAT just happened! There goes my Tuesday!"
- **Alive:** the hero climbs out of the blood pool in the hub for the sixth time: "Upside of dying six times: the headache leaves before I get used to it. I can still taste the spear, though."

### 4. In real games
- In *Hades*, Supergiant humanizes the Greek underworld with Zagreus's calm sarcasm, Hades's dry bureaucracy, and Hypnos's naivety. The pain of the broken family stays intact, and players grow fond of a world they keep failing in. The summary of the talk [Breathing Life into Greek Myth — GDC Vault](https://www.gdcvault.com/play/1026975/Breathing-Life-into-Greek-Myth) says the team began by finding a distinct voice for each character.
- In *Katana ZERO*, absurd, darkly sarcastic scenes with the neighbors and poisonous conversations balance Zero's addiction and bloody missions. Justin Stander counts the mix of frantic killing missions and quiet narrative moments among the game's strengths ([Katana ZERO Developer Justin Stander Interview — Red Bull](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)). In *Dead Cells*, the Beheaded's mocking gestures, such as kicking corpses or shrugging, lighten its repeated gloomy prisons.

### 5. In production
Put a red line in the tone guide: no breaking the fourth wall with contemporary pop culture jokes (`"Well, that just happened"`) in fantasy or serious noir, unless the whole game is a comedy. Place dark jokes after repeated deaths or when the player examines something absurd in the environment. Remove them completely at the peak of an emotional loss, so the missing jokes alone tell the player this is serious.

### 6. Limits
A clever line right after the death of someone the player loves, or in the middle of rising horror, drains the tension and shows the writing is afraid of sincerity. Sarcasm about everything teaches the player not to care who lives or dies.

### 7. Taste test
> **Ask:** Does the joke come from an exhausted character facing a cruel world, and is the danger still frightening after it?
>
> **Reject if:** the line sounds like a commercial superhero movie looking down on its own world ("Oh great, another monster!") or spoils a sincere moment of grief. Delete it immediately.

## 10. Build solemn speech from concrete nouns

**Use when:** you are writing dark fantasy, churches, or fallen kingdoms and want gravity without cliché.

### 1. Human core
Gothic fantasy often mistakes solemnity for a pile of huge adjectives. The reader laughs, or senses a writer shouting ornament over an empty line. Real ritual language, whether Andalusian religious tradition, old Arabic, or tragic literature, is harsh and brief, and it uses things you can touch: salt, ash, wax, iron, a broken knee.

### 2. In practice
- **Concrete nouns over abstract adjectives:** delete 70% of the inflating adjectives (*eternal, tremendous, legendary, pitch-black, infinite*) and replace them with heavy physical nouns: nail, shroud, ember, rust, oil, bell, bone.
- **Ritual cadence:** use quiet grammatical parallels in short, firmly closed sentences, 8 to 12 words at most. Aim for a carving on temple stone and avoid the essay.
- **Clear on first reading:** the player must grasp the tragic meaning at once. History and fate may stay obscure. Vocabulary may not, because nobody opens a dictionary in an action game.
- **No costume-drama openers:** in English, cut "O thou" and "Lo." In Arabic, cut repeated «يا أيها» ("O you who...") and «ألا إنّ» ("Verily, lo"), the stock phrases of cartoonish historical TV. Arabic gravity comes from an exact verb, firm syntax, and brevity.

### 3. Dead vs alive
A gatekeeper stops the player at a cathedral door.
- **Dead:** "O cursed knight who treads the shadowed paths of eternal dark! Infinite torment and supreme sin shall devour thy shattered soul in this desolate chasm of doom!"
- **Alive:** "Wax still runs down your helm. The sins of those who sent you have not cooled. Kneel, or raise your edge."

### 4. In real games
- Two interviews about *Blasphemous*, [How Language Barriers and Cultural Influences Led to Blasphemous 2 — Epic Games](https://store.epicgames.com/news/how-language-barriers-and-cultural-influences-led-to-the-creation-of-blasphemous-2) and [Interview with The Game Kitchen — DarkRPGs](https://darkrpgs.home.blog/2019/09/20/interview-with-the-game-kitchen-the-spanish-team-behind-the-dark-metroidvania-blasphemous/), show how the team drew its ritual language from a specific cultural root, Seville's heritage and the Andalusian Baroque. Its lines are heavy with thorns, tears, ash, and penance, where a copy of generic English fantasy would have been dull.
- In *Hollow Knight*, the Seer and the fallen rulers of Hallownest reduce a kingdom's tragedy to a few sensory words about light, dream, void, and broken shells, without one grand speech.

### 5. In production
Write a closed World Material Lexicon for each ritual world: 20 to 30 sensory words from its environment and cultural root. For a world of salt, pottery, and oil, that could be salt, crack, lamp, clay, and staff. Every writer and localizer builds from it. Add a ban list of 15 worn-out fantasy words in each language: `abyss`, `eternal darkness`, `destiny`, and in Arabic «الهاوية الأبدية» ("the eternal abyss"), «الظلام الدامس» ("pitch darkness"), «القدر المحتوم» ("inescapable fate").

### 6. Limits
If every baker and blacksmith speaks like a priest, class differences vanish and the world becomes a stiff play with no warmth. Keep the ritual register for priests, kings, inscriptions, and oaths. Give common people and fighters a language closer to dirt and blood.

### 7. Taste test
> **Ask:** Delete every adjective from the line. Do the nouns and verbs that remain still give the reader a solemn picture?
>
> **Reject if:** the line collapses once words like *eternal*, *dark*, *great*, or *cursed* are gone, or it sounds like a stilted dubbed historical series. Recarve it from solid, physical images.

## 11. Change how they address the hero

**Use when:** you are building a long emotional arc between the hero and allies or rivals without direct speeches.

### 1. Human core
Friends do not announce that their trust reached 4 out of 5. You notice when "stranger" becomes your first name, or a nickname only a friend would dare use, and you notice harder when the cold title returns after a betrayal. Over dozens of short runs, the form of address is a relationship meter the player hears in one word.

### 2. In practice
- **Four-stage ladder:** write four forms of address in advance for each key relationship: (1) professional or hostile distance ("intruder," "you there"), (2) conditional respect ("new blade," "kid"), (3) warmth (first name, or a nickname from a shared event), (4) a rift: a deliberate return to the first cold title.
- **Earn every step:** tie each move to a real play event (sharing a weapon, surviving a brutal fight, handing over a keepsake), never to a counter of three chats.
- **Use what Arabic offers:** a bare title is cold: «أيها القاتل» ("you, killer"). Dropping the vocative particle is warm: «سالم، اجلس» ("Salem, sit"). So is a measured possessive: «يا صاحبي» ("my friend"), «يا ولدي» ("my boy"). A sharp nickname can carry mockery and affection together.
- **Let the first change slip by:** said casually, or after one second of hesitation, with no explanation.

### 3. Dead vs alive
- **Dead:** "We were strangers at first, hero, but now I consider you a dear friend and trust you very much!"
- **Alive:** Run 1: "Keep your blade off my counter, killer." / Run 12, after you survive a fight together: "Sit down, Rami. Tea's still hot, and your shoulder is dripping on my floor." / After a later betrayal: "Keep your blade off my counter... killer."

### 4. In real games
- Greg Kasavin explains in [ScreenHub — Supergiant's Unique Approach to Narrative](https://www.screenhub.com.au/news/features/hades-greg-kasavin-breaks-down-supergiants-unique-approach-to-narrative-262459-1429512/) that their games aim for the moment when someone notices a small change in you. In *Hades*, warmth shows in how people address Zagreus, from his father's harsh `"Boy"` to the shifting tone of Achilles, Megaera, and Thanatos after gifts and fights.
- In *Nine Sols*, Yi's way of addressing the child Shuanshuan thaws from cold dismissal and a functional label (the human) to cautious tenderness. Shihwei Yang says their characters share their inner lives openly, unlike silent soulslike heroes ([Nine Sols Interview — PCGamesN](https://www.pcgamesn.com/nine-sols/interview)).

### 5. In production
Never insert the address by joining strings (`"Hello " + title`). It breaks Arabic, where definiteness, vocative particles, and gender all change around the name, and it makes voice acting choppy. Tie each relationship level (`rel_tier: 0..3`) to a set of complete lines written with that stage's address. Keep an `Address Evolution` table in the character file, so no writer or localizer uses an old name in a late chapter.

### 6. Limits
A character who calls you "brother" in minute ten makes the bond cheap. A heavy invented title ("Bearer of the Celestial Scar") in every sentence becomes noise.

### 7. Taste test
> **Ask:** Between hour one and hour ten, does the name the main characters use for you clearly change to reflect what you went through together?
>
> **Reject if:** everyone still uses the same cold title ("traveler," "hero") after you have saved their lives repeatedly, or friendship is declared in a speech instead of a change in address.

## 12. Write closed-room scenes as duels

**Use when:** you are writing an interrogation, a therapy session, or a verbal confrontation between two characters.

### 1. Human core
Two people at a narrow table, each holding a secret that could kill the other, can be as tense as a boss arena. A question is a trap, silence is a parry, a partial confession is bait, and anger is a tactical error. Players who enjoy reading a windup will enjoy reading a lie.

### 2. In practice
- **Clashing hidden agendas:** before the scene, write each side's secret goal in two lines. A wants a confession or control. B wants to test loyalty or hide a crime. Never write a closed room where both sides agree on everything.
- **Probe -> Deflect -> Snap:** build 6 to 9 short exchanges in three beats: a calm probe under cold courtesy, evasion and colliding interests, then a revealing blow with a lasting effect on play or on the relationship.
- **Small physical moves:** light a cigarette, push a teacup, put a file or a weapon on the table, or bring the camera 5% closer with each lie caught.
- **Pay off outside the door:** the result changes the next room. An ally suspects you, a boss starts angry with a faster pattern, or a secret key goes only to someone who did not take the bait.

### 3. Dead vs alive
- **Dead:** Doctor: "Tell me about your last mission, Zaid." / Hero: "I went to the docks, killed the target, and took the file." / Doctor: "Great. Here is your dose and the next mission."
- **Alive:** Doctor (turning pages, eyes down): "You reached the docks four minutes late." / Hero: "Doors were bolted from the inside." / Doctor (finally looking up): "Strange. The guard who lived says you stood and talked to the target first. What about, Zaid?"

### 4. In real games
- In *Katana ZERO*, the ritual of talk, dose, and file between Zero and his psychiatrist becomes an escalating fight of suspicion. The doctor manipulates the hero's memory while the player lies and interrupts. You can cut off any spoken line, even by hanging up on him, as described in [How Katana ZERO Brought Action Into Cutscenes](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes) and [Katana ZERO Developer Justin Stander Interview — Red Bull](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview).
- In *Celeste*, Badeline's confrontations with Madeline, in the mirror and the hotel, go straight for her weak points. In *Nine Sols*, Yi faces the older Sols in charged conversations before each fight, so ideologies clash before swords do.

### 5. In production
Give each closed-room scene two variables, `tension_level: int` and `lies_caught: int`. Let them drive the dim lighting, the clock or musical pulse in the background (an `AudioBus` with a low-pass filter), and the portrait expressions. Skip the giant tree. Three local turning points and two clear endings (conditional trust, or an open crack) are enough.

### 6. Limits
After two minutes of static reading with no decision, escalation, or change in light or camera, an action player feels locked in a visual novel. Duels forced onto minor characters drain the technique of its weight.

### 7. Taste test
> **Ask:** Does the player leave the room as wired and suspicious as after surviving an ambush?
>
> **Reject if:** the scene is a cooperative question and answer that delivers information ("Go to area B and pull the lever") with no hidden agenda and no verbal trap.

## 13. Let the hub cast talk without the hero

**Use when:** you want hub and world characters to have lives and relationships that do not depend on the player.

### 1. Human core
Characters who stand like wax figures until someone presses the talk button tell the player that the world is a set. Walk in on two of them bickering in whispers about a past that has nothing to do with you, see them stop as you approach, and you feel like a guest in a community with its own wounds.

### 2. In practice
- **Distance trigger:** start the side conversation automatically when the player comes within 350 to 450 pixels. Float text bubbles over the speakers and dip the music slightly. Play never pauses, so the player can stop to listen or keep running.
- **Not about the hero:** at least 60% of side conversations concern the two speakers: short supplies, old jealousy, a shared fear, an unpaid debt. No praise for the hero's exploits.
- **Short enough to catch in passing:** 3 to 4 quick exchanges, finished in 10 to 14 seconds, so a player heading for the run gate hears all of it.
- **Optional "we saw you":** if the player talks to either speaker right after eavesdropping, play a small awkward or sarcastic line that acknowledges it.

### 3. Dead vs alive
- **Dead:** Guard 1: "Did you hear? The chosen hero has finally arrived to free our kingdom from the cruel king!" / Guard 2: "Yes, and they say he needs three ancient keys to open the East Gate!"
- **Alive:** Smith (hammering): "Not the fine file. You still owe me for the last knife you snapped." / Scout (quiet laugh): "I paid that off when I pulled your brother out of the bog." / Smith (the hammer stops for a second): "...Take it. Back before dawn."

### 4. In real games
- In the House of Hades, Zagreus keeps walking past conversations between Achilles and Nyx, Dusa and Megaera, or Hades and Cerberus. They make the household a family whose relationships move on without the player. All are voiced, according to [Dive Into the Dialogue of Hades at GDC 2021](https://www.gamedeveloper.com/audio/dive-into-the-dialogue-of-i-hades-i-at-gdc-2021).
- In the Four Seasons Pavilion of *Nine Sols*, Ruyi, Kuafu, and Shuanshuan show their bonds through passing interactions and daily habits, which makes the hub a warm refuge from the harsh world outside. The team says every part of that world, characters included, was built to balance Taoism and cyberpunk ([Nine Sols: How We Brought a Taopunk World to Life — Xbox Wire](https://news.xbox.com/en-us/2024/09/27/nine-sols-how-we-brought-a-taopunk-world-to-life/)).

### 5. In production
Add an `AmbientPairTrigger` node to the hub scene. It links two IDs (`actor_a`, `actor_b`) to an ordered array of side scenes (`pair_id_01`, `pair_id_02`), each with a `played_once` flag. On every return, `HubDirector` picks one pair per room and poses them `facing_each_other`. Three overlapping conversations cannot be heard or read.

### 6. Limits
Bubbles over a main dialogue window or an open shop are clutter. Never hide information required to finish the game in a side conversation, which punishes normal running speed.

### 7. Taste test
> **Ask:** Has the player seen two hub characters discuss something that concerns only them, without naming the hero or the mission?
>
> **Reject if:** everyone stands silent like a cash machine waiting for the `E` key, or they talk to each other only to praise the hero and dictate the level's objectives.

## 14. Cut lines that describe what players see

**Use when:** you are doing the final edit and cutting lines that repeat what the screen or the play already shows.

### 1. Human core
"Look, the bridge is broken! We must find another way!" tells the player the developer does not trust their eyes, and it takes away a discovery they were about to make. If the image, the sound, or the mechanic already says it, the line only slows them down.

### 2. In practice
- **Visual redundancy pass:** before approving a scene, put the screenshot or room layout beside the text. Strike every sentence that describes a visible physical state: "the door is locked," "it's dark in here," "that monster is huge," "I'm cold" while snow falls.
- **From what we see to what it means:** replace "The door is smashed, something big came through here" with a personal reaction or a history: "Three scratches. So the guard dog didn't die."
- **0% mechanics in characters' mouths:** no temple sage says "Press L1 to parry red attacks!" Put technical hints in silent icons or a separate interface manual.
- **A scar instead of a history lesson:** if the city burned in a civil war, show a sign scorched on the inner side of the wall. The guard says four words: "The fire started inside."

### 3. Dead vs alive
The player is looking at a broken statue beside a locked gate.
- **Dead:** "Oh no! Look at this huge broken statue! This fortress was once the seat of a mighty empire before the plague destroyed it a hundred years ago. Now the gate is locked and we must find the lever!"
- **Alive:** "They left the face alone. They only broke the hands. Whatever he was holding scared them."

### 4. In real games
- In the City of Tears, *Hollow Knight* shows endless blue rain falling on the Hollow Knight memorial and trusts your eyes. No companion explains that the city is sad or that a lake sits above it. The inscription says a few words, and you find the source of the rain yourself hours later. The post [Hollow Knight, Metroidvanias, and Storytelling (Mechanics of Magic)](https://mechanicsofmagic.com/2023/05/29/hollow-knight-metroidvanias-and-storytelling/) describes how the game makes you wonder what happened here.
- [8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue) warns that barks are no crutch to replace visual storytelling. In *Katana ZERO* and *Celeste*, lines go to the inner conflict, which the camera cannot show, and leave obvious obstacles undescribed.

### 5. In production
Add a fixed item to the `Scene Review Checklist`: the Mute-Play Test. Play the room without reading a single line, then write down what the player understood from the environment. Anything that came through the image alone may not be repeated in the text. Point the text at intention, memory, or a hidden contradiction.

### 6. Limits
Cutting exposition does not excuse a confusing space. If players wander for 20 minutes because they do not understand a basic mechanism, a voiced explanation is the wrong fix. Repair the visual design and the light cues in the level.

### 7. Taste test
> **Ask:** Delete every sentence that describes something the player can see right now or knows from direct experience. How many lines are left?
>
> **Reject if:** the game contains a line like "Look, the bridge collapsed!" or "It seems I need a key to open this locked door." Strike it immediately.

## 15. Give the silent hero a body in conversation

**Use when:** your hero is mute or silent and you want the player to feel their presence in a conversation.

### 1. Human core
A silent hero leaves room for the player, until they stand like a post through someone's monologue. Two things fix it: a few small gestures, and a speaker who reacts to the look, the hesitation, or the hand on the hilt.

### 2. In practice
- **Six-beat body kit:** give the hero six quick movements (0.3 to 0.6 seconds each) that the dialogue tree can call: (1) a curious head tilt, (2) a step back or a hand on the sword, (3) a slow nod, (4) a shrug or dismissive head turn, (5) a hand held out to take something, (6) a lowered head or a heavy stillness.
- **Mirrored lines:** let characters answer the body language: "Don't look at me like that." "Your grip on that sword answered before you could." "That's all you have to say? Fine."
- **Silence as a choice:** offer physical actions in the dialogue, such as `[Nod in silence]` against `[Raise your weapon]` or `[Turn your back]`. The movement becomes a line with a consequence.
- **Body before the line:** play the gesture about 0.25 seconds before the reply appears, so the player reads cause and effect.

### 3. Dead vs alive
- **Dead:** the merchant talks while the hero stands frozen: "Welcome. I have sold charms for twenty years. This one increases attack, this one defense. Buy what you want and leave."
- **Alive:** the hero tilts their head at the cracked charm (`tilt_head`). Merchant (dry laugh): "Went straight to that one, didn't you?" The hero holds out an open hand (`offer_palm`). Merchant (stepping back): "Don't try that empty stare on me. Not for gold. Bring me what's at the bottom of the well."

### 4. In real games
- In *Dead Cells*, the Beheaded is rude and memorable without a voice. He kicks a door, wags a sarcastic finger, and shrugs at what others say. In *Hollow Knight*, Hornet, Cloth, and Quirrel pick up on the Knight's silence and stillness, which matches the principle of live interaction in [8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue).
- In *Blasphemous*, the Penitent One's vow of silence contrasts with bosses and witnesses who pour out their pain, and his ritual gestures (kneeling, raising the Mea Culpa sword) act as his replies. Esdras speaks to you about your journey three times before he fights you, as [Boss Design ft. Blasphemous — Snouk Design Notes](https://snoukdesignnotes.blog/2021/06/30/boss-design-ft-blasphemous/) notes.

### 5. In production
Add simple commands to your dialogue lines, such as `@hero_anim(hand_on_hilt)` and `@wait(0.25)`, which the scene player runs directly on the hero's `AnimationPlayer`. Six short movements are cheap (3 to 5 frames each in pixel art, or a simple wrist or head motion in 2D/3D), and every conversation reuses them.

### 6. Limits
Comic jumps or cartoon faces break a serious tragedy. Having others translate every thought ("You're trying to tell me the king betrayed us?") sounds naive and contrived. Leave some of the silence unexplained.

### 7. Taste test
> **Ask:** In a conversation with the silent hero, do their silence and movement steer the scene, or are they a camera listening to a speech?
>
> **Reject if:** the hero stays in the default `idle` pose for 100% of conversations, and no character ever comments on their look, movement, or silence.

## 16. Let ancient speech be only partly understood

**Use when:** you are designing ancient beings or relic texts that the player should enjoy deciphering.

### 1. Human core
Understanding about 30% of an inscription is enough to guess at it from tone and symbols, and to want to come back. When the player returns hours later with a cultural or linguistic key and the whole sentence opens, reading has become exploration. If every extinct civilization speaks the hero's language fluently, the world feels small.

### 2. In practice
- **Partial clarity:** in strange or broken speech, keep 30% to 40% of the signals readable (familiar names, spatial cues, emotional tone, pictograms) and let the other 60% to 70% stay strange. Pure noise only frustrates.
- **A real, solvable cipher:** if you use invented letters or repeated foreign words, give them a fixed structure (`Root + Pattern`), so an attentive player spots the word for light or death recurring across inscriptions.
- **Gradual, incomplete translation:** tie understanding to play (a translation charm, meeting a historian, collecting lexicon fragments). Even after translation, leave a slight grammatical strangeness that shows this being does not think like a human.
- **Strange without errors:** do not fake strangeness with random grammar mistakes, which read as funny (in Arabic above all). Use odd word order, truncated phrases with embedded symbols, or inhuman sensory metaphors: insects describe time as molting, machines describe grief as wires oxidizing.

### 3. Dead vs alive
- **Dead:** "Hello, visitor. I am an ancient being from the seventh dimension. Our generator broke and I need your help." The opposite failure is `#$%@&!`, symbols nobody can ever read.
- **Alive:** a creature half plant, half machine: "...Root... walks... without soil? [GLYPH: BROKEN SUN] Rust eats the song under the stone. Snuff... no. Wake... the third pulse."

### 4. In real games
- In *Hollow Knight*, each tribe has distinctive sounds (the Mantis language, the hums of the Grubs, the mutters of the Mosskin), and the inscriptions are cut short. The post [Hollow Knight, Metroidvanias, and Storytelling (Mechanics of Magic)](https://mechanicsofmagic.com/2023/05/29/hollow-knight-metroidvanias-and-storytelling/) describes its world as complex and hidden for those who dig. *Tunic* turned the drawn language of its in-game manual into a huge exploration puzzle that opens as the player's understanding grows.
- [Hyper Light Drifter and a World Without Words — Medium](https://medium.com/@thepirakaslayer/hyper-light-drifter-and-a-world-without-words-1920ea8148d6) shows how that game tells a whole tragedy through silent sequences of pictograms, which leave the player's imagination to fill the gaps.

### 5. In production
A small team does not need a full invented font. Build a simple `GlyphInline` system in `RichTextLabel` (`[img=24]res://ui/glyphs/sun.png[/img]`) that shows consistent symbols inside sentences in any language. Give each coded text a `comprehension_flag`. Before the player owns the key, show the partial, symbolic version. Afterward, show a more exact translation that keeps the strange metaphor.

### 6. Limits
Never hide vital combat or survival instructions behind a language the player can read only three hours later. Keep it for wonder, history, and optional secrets. If half the cast speaks in tiring fragments, players stop caring what they say.

### 7. Taste test
> **Ask:** After meeting the strange being or reading the inscription, does the player feel they understood half of it and badly want the rest?
>
> **Reject if:** the ancient creature speaks smooth modern language like everyone in town, or the coded text is random letters that offer no clue and never develop as the player explores.

## 17. Write choices as attitudes

**Use when:** you are designing a choice tree that should express the hero's mood and resistance.

### 1. Human core
"Agree / Refuse / Tell me more about the history" is a survey form. A person under threat lies coldly, dodges with a joke, spits defiance, or swallows the insult to get what they want. Let the player pick that stance, and the conversation becomes an extension of how they play.

### 2. In practice
- **Delete the survey trio:** ban literal `yes / no / tell me more` options. Replace each with a short line of 3 to 7 words that carries a position and a tone.
- **Attitude palette:** at key moments offer 2 to 3 options at most, each a different flavor: sharp defiance, a cold lie or dodge, wounded honesty, deliberate silence.
- **The option matches the spoken line:** never write a calm option ("I'll think about it") that makes the hero scream insults. In fast games, have the hero say the chosen line word for word, or a slightly sharper version.
- **Catch the lie sometimes:** when the player lies to a smart character, let them occasionally see through it, smile coldly, or bring it up three hours later. Once players know the game remembers, they weigh every reply.

### 3. Dead vs alive
A jailer asks about a missing key.
- **Dead:** "1. Yes, I took the key." / "2. No, I didn't take the key." / "3. What is this key?"
- **Alive:** Dodge: "You lock cages on dead men?" / Defiance: "Took it. Reach in and get it." / Cold lie: "Ask the guard with the limp."

### 4. In real games
- *Katana ZERO* offers rude, lying, and rebellious options with the psychiatrist, the receptionist, and the killers. You can lie about the nightmares, insult the doctor, or stay cold, and reactions change. [How Katana ZERO Brought Action Into Cutscenes](https://www.rockpapershotgun.com/how-katana-zero-brought-action-into-cutscenes) says Stander kept the choices small on purpose so they would not exhaust the player. [Katana ZERO and the Metalanguage of Violence](https://medium.com/@jpnogueira/katana-zero-and-the-metalanguage-of-violence-675929b4547e) also covers the theme.
- In *Nine Sols*, Yi is a defined character. His limited choices at critical moments (the fate of certain Sols, his promises to the child) still carry moral weight, between cold revenge and what mercy he has left.

### 5. In production
Skip the karma meter that adds `+10` good or `-10` evil, because players start farming points and stop meaning their answers. Store small, specific story tags (`lied_to_warden = true`, `provoked_captain = true`), 12 to 15 at most in the whole game. Recall them in 2 to 3 strong later scenes. The player feels watched, and the writing scope stays under control.

### 6. Limits
If all three options get the same literal reply ("Well, anyway..."), players spot the trick within minutes and stop trusting the whole system. At minimum, the very next line must acknowledge the stance, even if the path then rejoins the main route.

### 7. Taste test
> **Ask:** Reading the options, do you feel you are choosing how the hero holds up and what mood they are in, or pressing navigation buttons in an information menu?
>
> **Reject if:** more than 25% of choice menus contain "Tell me more about X" or a dry "yes / no" with no tone. Rewrite them as positions.

## 18. Hide the painful line inside small talk

**Use when:** you are preparing an emotional break or shock and want it to land without melodrama.

### 1. Human core
If every scene is screaming and weeping over the ruins, players are numb by the time the real disaster arrives. Two people grumbling about the soup, or fighting over who took the coat, give the player someone to lose. Then one honest sentence, said just as quietly, carries the loss.

### 2. In practice
- **3 warm beats -> 1 fracture:** in quiet scenes between raids, open with three small physical exchanges (mending a boot, the taste of coffee, a joke about the weather). Then say one short sentence that touches the wound, with no loud music and no theatrical setup.
- **Go quieter at the break:** no exclamation marks and no grand metaphors. A bare line: "His name wasn't on the list of who came back."
- **Return to the everyday:** after the line, hold a second of silence (`[pause=0.6]` or longer), then go straight back: "Anyway. Soup's getting cold. Eat before you go." The restraint makes it hurt more.
- **No early violin:** keep the calm hub music, the fire, or the hammering as it was until the fracture, then remove one rhythmic layer.

### 3. Dead vs alive
- **Dead:** "Oh, my friend! Our lives are full of pain and loss! I fear I will never see you again after this cruel battle, and my heart is breaking for everyone we lost!"
- **Alive:** Ally (stitching a strap): "Fixed your belt. Next time, don't land on spikes belly first." / Hero: "It barely scratched me." / Ally: "It scratched the belt. That's good leather." (The needle stops for one second.) "I'm running out of cloth to cover the ones who don't come back." / "Here. Be home before the coals die."

### 4. In real games
- In *Hades*, daily life in the palace (Dusa's cleaning, the bureaucracy of records, Achilles' quiet complaint) makes the breaking points, such as the story of Orpheus and Eurydice or the confrontation with Persephone, hurt more. Kasavin says he focused the writing on the characters and gave each a clear personality and interests ([ScreenHub — Supergiant's Unique Approach to Narrative](https://www.screenhub.com.au/news/features/hades-greg-kasavin-breaks-down-supergiants-unique-approach-to-narrative-262459-1429512/)), and that he wants you to feel the game is paying attention ([How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death)).
- In *Celeste*, Madeline and Theo's campfire scene starts with a funny selfie and jokes about social media, then slides into a confession of depression and panic attacks. In *Nine Sols*, board games and simple drawing with Shuanshuan make every later tragedy hurt more.

### 5. In production
Build a `Hub Pacing Table` with one ordinary warm scene after every two combat runs, 20 seconds at most: food, gear repair, everyday jokes. Start the big emotional scenes in the same visual setup and place, without cutting to a dark cinematic, so nothing warns the player.

### 6. Limits
Small talk with nothing underneath, such as 5 minutes on types of tea, bores people. Use "ordinary chat, then painful confession" at every meeting and it stops surprising anyone.

### 7. Taste test
> **Ask:** Do your fighters have small everyday things to talk about between runs, so that the quiet painful moment catches the player off guard?
>
> **Reject if:** characters only ever talk about fate, battle, darkness, and pain in one tragic tone from start to finish.

## 19. Strip machine-written patterns from your drafts

**Use when:** you are cleaning drafts of matching rhetorical templates and lifeless synthetic language.

### 1. Human core
Players spot generated writing within thirty seconds: suspiciously equal sentences, groups of three abstractions, characters who state their feelings, a polished moral at the end. People interrupt themselves, leave sentences unfinished, and misjudge things, because they are not trying to please everyone.

### 2. In practice
- **Kill list:** run `grep` over English and Arabic drafts and delete:
  - The denial followed by an upgrade: `not\s+just .* it's`, and in Arabic «ليست مجرد ... بل» ("no mere ..., but rather").
  - Artificial triplets: "strength, courage, and hope," "a world full of secrets, shadows, and dangers."
  - Swollen words: `echoes`, `whispers`, `shattered`, `tapestr(y|ies)`, `testaments? to`, `delv(e|es|ing)`, and in Arabic «أصداء الماضي» ("echoes of the past"), «همسات القدر» ("whispers of fate").
- **Asymmetric rhythm:** when four sentences in a row run 10 to 14 words, break them on purpose: a two-word sentence, one cut off in the middle, a quick one, then silence.
- **Cut the thesis line:** anxious writers and language models close scenes with the lesson ("And so we learn that revenge does not bring back the dead"). Delete the last line from 70% of your drafts and see how much sharper they get.
- **Add a flaw and a specific detail:** replace "I feel the weight of the past" with "That door still wakes me at three in the morning."

### 3. Dead vs alive
- **Dead:** "This battle is more than a fight for survival. It carries the echoes of the past and the whispers of fate. I feel the weight of betrayal, yet hope, courage, and sacrifice will light our path!"
- **Alive:** "Save the speech for the city. I told him I wouldn't leave him for the crows. After that, I'm shutting this door."

### 4. In real games
- The talk [(301) Game Writing — GDC Vault](<https://gdcvault.com/play/1015167/(301)-Game-Writing>) counts finding a distinct voice for each character as a core challenge, and [8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue) asks for brevity and distinct characters. In *Katana ZERO*, speech is broken up by nerves, rudeness, and unexpected swerves. In *Hades*, the Olympians talk in moody, jealous fragments without rhetorical polish.
- In *Celeste*, when Madeline falls apart she gives no balanced speech about healing. Her sentences are short, confused, and contradictory, and they expose her panic.

### 5. In production
Add a small `check_ai_slop.py` to the text review pipeline. It flags the patterns above, plus Arabic `أصداء` ("echoes") and `أشعر بـ` ("I feel ..."), for a human editor. The table read matters more than the script. Read the dialogue aloud with another person, and the machine-made sentence shows itself when someone stumbles or gives an embarrassed smile.

### 6. Limits
Chop and roughen everything and the text loses clarity. A judge or an educated king may well speak in balanced sentences. Balanced rhetoric is acceptable as one character's trait, which others can mock. It must not be the voice of the whole game.

### 7. Taste test
> **Ask:** If you read 10 random lines of your dialogue aloud without naming the source, would an expert listener be sure that a person who knew the character wrote them?
>
> **Reject if:** the denial-and-upgrade template, artificial triplets, or summarizing morals appear in more than one scene. The text then needs a full human rewrite.

## 20. Record whole lines and direct every actor

**Use when:** you are preparing voice sessions and want to avoid audible seams in assembled sentences.

### 1. Human core
A sentence starts warm, then a weapon name recorded on another day, louder and with a different breath, is stuck to it, and the character sounds like a train station announcement.

### 2. In practice
- **No variables inside a spoken sentence:** never record "You were defeated by [boss] using [weapon]" as pasted segments. Arabic exposes it at once, because case endings, intonation, and the links between words change. Record each sentence whole, or separate two phrases with a real dramatic pause (`0.35–0.5s`) that justifies the change of tone.
- **Three-field script:** beside every line in `VO_Script.csv`, require (1) the physical context ("panting after a sprint," "whispering through a closed door"), (2) the previous line it answers, (3) a duration limit (`Max Sec`), so nobody stretches a quick combat line to 6 seconds.
- **Write for the noise:** combat lines use short, sharp, open syllables and end firmly. A soft fade disappears under swords and explosions.
- **Partial voice for small teams:** if you cannot afford 15,000 full lines, record 8 to 12 short, high-quality expressions per character (dry laugh, sigh, angry hum, battle call) and play one at the start of each text box, as *Hollow Knight* does. That keeps most of the effect for a small part of the cost.

### 3. Dead vs alive
- **Dead:** "You fell again in " + `[Ash_Forest.wav]` + " because of " + `[Poison_Arrow.wav]`, in a flat announcer cadence, with no direction for the actor.
- **Alive:** Context: tired, warm sarcasm, to a hero brushing ash off their shoulders. Max 3.2 seconds. Line: "Still got forest in your hair. And their archers still can't take a joke."

### 4. In real games
- [Dive Into the Dialogue of Hades at GDC 2021](https://www.gamedeveloper.com/audio/dive-into-the-dialogue-of-i-hades-i-at-gdc-2021) announced that Greg Kasavin and Darren Korb would cover how the huge script was optimized for voice production. In the game, a conversation spread over dozens of runs stays smooth, and two voices never overlap.
- In *Blasphemous*, voice acting, especially the Spanish dub that arrived later, adds weight to the ritual lines through articulation and pauses. For the cultural influences behind the series, see [How Language Barriers and Cultural Influences Led to Blasphemous 2 — Epic Games](https://store.epicgames.com/news/how-language-barriers-and-cultural-influences-led-to-the-creation-of-blasphemous-2).

### 5. In production
Give every voice line in `AudioStreamPlayer` a channel ID (`VoiceChannel`) and an `Interrupt Priority`. Story dialogue cuts a combat bark with `fade_out = 0.08s`, so one actor's lines never overlap. A new bark does not play over a higher-priority line. Hold Arabic voice at a consistent level from line to line. Measure the loudness of the whole mix against your platform's recommendation (Sony's ASWG-R001 asks for `-24 LUFS` on home consoles and `-18 LUFS` on portables). Apply `Ducking` of `-3.5 dB` to the music during each line, so the throat and emphatic consonants (ع، ح، ق، ص، ط) stay clear.

### 6. Limits
Weak actors or cheap flat AI voices are worse than a silent game with lively text rhythm, and players hear it in three seconds. Different `Room Tone` and `EQ` between sessions move a character from a palace to an echoing bathroom mid-scene.

### 7. Taste test
> **Ask:** With your eyes closed, do five reactive lines in a row, in the hub and in combat, sound like one person breathing in one place, with no seam?
>
> **Reject if:** you hear a variable word pasted into a sentence, or a calm reading over an urgent death. Record again, or switch to short, focused vocal expressions.

## 21. Earn the line players will quote

**Use when:** you are writing the climax line before a fateful boss or a reveal, and want players to remember it.

### 1. Human core
"Death is only the beginning!" in the first minute is a poster. A line lasts when the player has already paid for it with hours of struggle. Build the moment that deserves the line first.

### 2. In practice
- **3 to 7 words:** the lines people remember are short. Every extra word around the core weakens the hit.
- **Twice at most:** the line is spoken no more than two times in the whole game: once early, when it sounds ordinary or obscure, and once at the climax, when what the player has discovered changes its meaning completely.
- **Silent runway:** deliver it only after a real physical or moral test: a hard defeat, a betrayal exposed, an abyss crossed. A line from the trailer, before the player cares about the character, is empty.
- **One week later:** check whether people would quote the line because it sums up the painful paradox at the heart of this game, or because it would suit a phone wallpaper or a sports ad. Delete any line that fits more than one game.

### 3. Dead vs alive
- **Dead:** "When the light falls, I will rise from the ashes! Because true heroes never die!"
- **Alive:** early on, a companion wipes a knife and mutters: "Nobody leaves here with clean hands." Hours later, the player has kept that companion alive only so they can open the last gate. They hold up their palms and say it again.

### 4. In real games
- `"No cost too great"` in *Hollow Knight* is four words. It still shakes players because it sits among the bodies of the rejected children in the Abyss and exposes the Pale King's whole tragedy. `"Do you like hurting other people?"` in *Hotline Miami* stings because it targets the player's own pleasure while playing. [Katana ZERO and the Metalanguage of Violence](https://medium.com/@jpnogueira/katana-zero-and-the-metalanguage-of-violence-675929b4547e) deals with that game's legacy.
- [8 Key Principles of Writing Effective Game Dialogue](https://www.gamedeveloper.com/game-platforms/8-key-principles-of-writing-effective-game-dialogue) reminds writers that most players will not remember a line of theirs after a week. What survives usually comes from built-up tension: Hades' terse words after Zagreus first defeats him, or "There is no escape," which turns from a threat into a challenge. (That one repeats as a refrain, a rare exception to the limit of two.)

### 5. In production
In narrative planning, choose only two or three pivotal lines for the whole game and pin them at the top of the story document as `Anchor Lines`. Direct the moment around each one: a short pause (`0.4s` of musical silence), a color contrast or a slight camera push, and no `HUD` element covering the screen while the line is up.

### 6. Limits
If every line tries to be quotable, characters become statues trading philosophy in every room. The big line stands out because 95% of the dialogue before it is simple and ordinary.

### 7. Taste test
> **Ask:** Does your climax line belong only to this world and its specific wound, so that it would lose its meaning in another action game?
>
> **Reject if:** it sounds like a motivational slogan for any fantasy poster ("Darkness is coming, but my hope is stronger!"). Strike it.

## 22. Let a dying boss drop the mask

**Use when:** you are writing a defeated boss's last line and want victory to turn into reflection.

### 1. Human core
When a boss who beat you ten times finally falls, you feel raw triumph. In the few seconds while he sinks to his knees, one line can change the taste of it: a small fear, something he was protecting, relief that it is over. The player stays in the room a little longer.

### 2. In practice
- **Drop the mask:** the last line shows the face he hid during the fight. The arrogant executioner admits exhaustion, the savage guard names the person he swore to protect, the fanatic doubts for one second whoever sent him.
- **No opera:** a man breathing blood does not give a three-paragraph lecture. Allow two broken lines, 10 to 18 words in total, with heavy breath pauses (`[pause=0.55]`, `[speed=0.45]`).
- **Silence after the kill:** after the final blow and its big hit-stop, drop the battle music at once to a faint layer or wind for 3 to 5 seconds before the line appears.
- **Keep his guilt:** do not turn every boss into a helpless victim for cheap tears. His crime stands, and the player's sympathy stays bitter and complicated.

### 3. Dead vs alive
The commander who silently held the bridge falls.
- **Dead:** "Impossible! How could you defeat me when I am the strongest?! Curse you, fool! My master will avenge me and destroy you! Aargh!"
- **Alive:** "You'll cross the gate now. `[pause=0.55]` Don't open the third room. `[pause=0.6]` I promised her nobody would look."

### 4. In real games
- *Blasphemous* builds fights such as Esdras and Crisanta from their tragedy and broken faith. When the opponent collapses, or the fight stops as the truth about his sister comes out, the blows you just traded become shared pain. [Boss Design ft. Blasphemous — Snouk Design Notes](https://snoukdesignnotes.blog/2021/06/30/boss-design-ft-blasphemous/) notes that a companion's arrival in the last phase overturns the rhythm of the Esdras fight.
- In *Nine Sols*, the Sols are Yi's old companions, each carrying a tragic choice, and their last words echo back at the hub. The writer of the [Nine Sols Interview — PCGamesN](https://www.pcgamesn.com/nine-sols/interview) describes the game's opponents as villains with a captivating presence. In *Hollow Knight*, the Hollow Knight's faint moans and the moment it starts stabbing itself mid-fight turn excitement into grief.

### 5. In production
Split the end of the fight in `BossStateMachine` into three states: `STATE_DEATH_BLOW` (the final impact), `STATE_DYING_RECKONING` (the boss kneels for a few seconds, minor enemies are disabled, the last line plays), and `STATE_REWARD_DROP` (loot or ability). Shining loot and flying numbers over his face would steal the player's eye from his last words.

### 6. Limits
If every boss weeps on the way out, it becomes predictable emotional blackmail. Give some opponents a quick dry death, a cold silence, or a mocking laugh, so the human farewells stay rare.

### 7. Taste test
> **Ask:** After a major boss, did the player stop for two seconds to think about what he said, instead of running to the coins?
>
> **Reject if:** he dies shouting a cartoon threat ("Impossible! How did you beat me!"), or gives a long monologue about the bigger villain's plan while loot spins and shines beside him.

## 23. Make dialogue survive any exploration order

**Use when:** your metroidvania or roguelite is open enough that players can reach bosses and areas in any order.

### 1. Human core
One player beats the mountain boss before the forest. Another reaches the final boss before talking to the blacksmith twice. If a hub character speaks as though you have never seen the castle while you are wearing its king's crown, the world stops being believable.

### 2. In practice
- **Facts, not chapters:** never tie a line to `if chapter == 3`. Tie it to what the player has done (`has_defeated_warden && !met_oracle`), so it works in any order.
- **Branch-safe framing:** when two areas or bosses can come in either order, build the main dialogue on motive and relationship. Put the single line that mentions the other boss in its own condition (`if boss_b_dead -> variant_after`, else `variant_before`).
- **Stale lines expire:** give every line an `invalidate_if` field. "Watch out for the guard on the bridge" leaves the queue the moment that guard dies, so nobody says it three runs later.
- **Reverse-order QA:** before launch, always test three extreme routes: (1) an expert who beats the final boss on the second attempt, (2) a player who fails 25 times in the first area, (3) the areas in reverse order.

### 3. Dead vs alive
The player returns to the hub holding the Tower captain's sword.
- **Dead:** "If you ever go to the Tower, watch out for its captain. Nobody has beaten him yet!"
- **Alive:** `invalidate_if: captain_dead` removes the warning and enables the reverse-order line: "I was going to warn you about the Tower captain. Then I saw whose sword that is. I'm late, aren't I?"

### 4. In real games
- In *Hades*, the story holds together whether Zagreus reaches the surface on attempt ten or seventy, and whether he befriends Achilles or Megaera first. [Dive Into the Dialogue of Hades at GDC 2021](https://www.gamedeveloper.com/audio/dive-into-the-dialogue-of-i-hades-i-at-gdc-2021) mentions that Early Access helped shape the narrative. [How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death) reports that prewritten events are selected by the player's circumstances.
- In *Hollow Knight*, you can meet Hornet and open Deepnest, the City of Tears, and Crystal Peak in very different orders without breaking what Elderbug or Quirrel say, because their replies depend on what is actually open on the map.

### 5. In production
Add a mandatory rule to `validate_dialogue_graph.py`: any line that names a future boss or area must have an `invalidate_if` condition, or the validator rejects it before the merge. Add a quick tool to the Godot editor (`DebugWorldStatePreset`) that lets a writer flip story flags with one click ("boss 3 dead, boss 1 alive") and read every available hub line within two minutes.

### 6. Limits
Do not write 16 variants of every minor line to cover each combination of 4 living or dead bosses, let alone all `4! = 24` orders. Expire stale lines automatically, and write 2 to 3 short acknowledgments for the big surprises only, such as an early win or a famous sequence break.

### 7. Taste test
> **Ask:** If the player breaks the expected order or beats a late boss early, do characters avoid every contradiction, and do some of them acknowledge it?
>
> **Reject if:** a character tells you to prepare for a boss you killed ten minutes ago, or introduces a friend you have already met.

## 24. Have characters notice what the hero wears

**Use when:** you are writing reactions to charms, weapons, and scars that the player chose or earned.

### 1. Human core
Players pick weapons and charms to fit how they see themselves. When a character stops at the ring their sister once wore, or mocks the huge axe on your back, a choice made in the equipment menu gains a place in the story, and the player feels seen.

### 2. In practice
- **1-1-1 budget:** skip the hundreds of reactions. Write 3 short lines for each important hub character: (1) to their own charm or a rival's keepsake, (2) to a weapon with a history for them, (3) to a visible state (a scar or curse, very low health, unusual wealth).
- **In passing:** the comment is half a natural sentence in the greeting, or a side bark. It never explains stats ("The Thunder Sword increases damage by 20%!").
- **Inherited charms and bosses:** the strongest reaction comes when the player wears something that belonged to a boss's relative or old ally. One line before the fight, noticing it, is enough.
- **Once only:** show each gear comment a single time (`once_only = true`), at the first meeting with that item, so it stays a surprise.

### 3. Dead vs alive
The blacksmith's daughter is missing. The player walks in wearing her ring.
- **Dead:** "I see you are now equipping the [Frost Ring]! That is a very useful item that reduces cold damage!"
- **Alive:** "Wait. Show me your left hand. `[pause=0.45]` The engraving hasn't even worn down. Where did you get this ring?"

### 4. In real games
- [ScreenHub — Supergiant's Unique Approach to Narrative](https://www.screenhub.com.au/news/features/hades-greg-kasavin-breaks-down-supergiants-unique-approach-to-narrative-262459-1429512/) reports that in *Hades* Dionysus comments happily on your stock of nectar and Ares may take an interest in your weapon. Kasavin says this responsiveness makes the characters more alive. Reactions to the Keepsakes and Infernal Arms that Zagreus carries do the same for small choices.
- In *Hollow Knight*, the Dung Defender, the White Lady, and Leg Eater react differently when you visit wearing charms such as Defender's Crest or Kingsoul, which rewards curiosity and ties the charm system to the story. These are the kind of details hidden in characters that [Hollow Knight, Metroidvanias, and Storytelling (Mechanics of Magic)](https://mechanicsofmagic.com/2023/05/29/hollow-knight-metroidvanias-and-storytelling/) talks about.

### 5. In production
Have `PlayerLoadout` export a simple set of fixed tags (`equipped_tags: Array[StringName]`, such as `"charm_sister_ring"`, `"weapon_heavy_axe"`, `"status_cursed"`) to `DialogueDirector`. Characters never have to search the inventory. The line's condition needs only `requires_tag: "charm_sister_ring"`, with `priority: 75` and `once_only: true`.

### 6. Limits
Comments on every ordinary weapon or shop armor bury the strong reactions in chatter. Keep this for items with an emotional history and distinctive charms, 10 to 15 in the whole game, so that finding a reaction is something players tell each other about.

### 7. Taste test
> **Ask:** Are there at least 5 moments in your game where a character notices a charm or weapon you wear and reveals a hidden side of their past you would otherwise have missed?
>
> **Reject if:** characters are blind to what the hero carries, or comment on gear by explaining its stats like a shop menu.

## 25. Localize into living Standard Arabic

**Use when:** you are choosing the Arabic tone of your game, between stiff news-anchor language and narrow local dialects.

### 1. Human core
Arabic has a gap between the written standard (MSA) and the dialects people speak. Translate a sarcastic line into news-bulletin Arabic and players laugh for the wrong reason, because nobody talks like that. Write a fantasy epic in one narrow dialect and it stumbles outside that region. The working answer is living MSA: correct, understood from Morocco to the Gulf, trimmed, and close to the rhythm of speech.

### 2. In practice
- **Kill calque verbs:** ban phrases that expose a literal translation from English: «أقوم بـ» ("I perform the act of...", use the plain verb), «في الواقع» ("actually"), «بكل تأكيد» ("certainly"), «لقد حان الوقت لكي» ("the time has come to"), «دعني أخبرك شيئاً» ("let me tell you something").
- **Rebuild from the verb:** for `"I am going to make sure you pay for this"`, a literal «سوف أتأكد من أنك ستدفع ثمن هذا!» is dead. Write «ستدفع ثمنها... مضاعفاً.» ("You'll pay for it... double.").
- **Bare questions:** fast speech often drops the question word «هل»: «تظن أنني سأصدقك؟» ("You think I'll believe you?"). In serious scenes, use the one-letter prefix: `أجئتَ وحدك؟` ("Did you come alone?").
- **Decide on dialect early:** living MSA is the default for fantasy, science fiction, and metroidvanias. Use a dialect only for a specific, realistic, contemporary Arab setting, or as a light, widely understood flavor for one working-class character.

### 3. Dead vs alive
English: "Look, I don't care what they told you. You're not walking out of here alive."
- **Dead:** «انظر، أنا لا أهتم بما أخبروك به. أنت لن تخرج من هنا على قيد الحياة.» (word for word, starting with a literal command to look at something)
- **Alive:** «لا يعنيني ما باعوه لك من وعود... لن تعبر هذا الباب حيّاً.» ("Whatever promises they sold you mean nothing to me... you won't cross this door alive.")

### 4. In real games
- [Arabic Game Localization: Dialects, Directionality, and Cultural Sensitivity — LocPick](https://locpick.com/blog/arabic-game-localization-dialects-directionality-cultural-sensitivity) breaks down why Arab players reject dry, machine-translated MSA, and how story games need a balance that is understood across the Arab world without reading like official documents.
- [Arabic Game Localization Guide — LocalizeDirect](https://www.localizedirect.com/posts/arabic-game-localization/) warns that MSA can sound too formal in places to carry the intended meaning. Fast character games such as *Hades*, *Katana ZERO*, and *Nine Sols* are where that hurts most.

### 5. In production
Add one page to `ar_style_guide.md`: a ban list of 20 literal templates, such as «انظر» for `Look,`, «أقصد» for `I mean,`, and «قمتُ بـ» ("I performed..."). Require the Arabic reviewer to read every scene aloud without seeing the English. Any sentence that feels like it was English two minutes ago gets rewritten from zero.

### 6. Limits
Do not flee stiffness by mixing dialects in one character's mouth (an Egyptian sentence, a Gulf one, then MSA). It reads as amateur. Archaic curses such as «ثكلتك أمك» ("may your mother mourn you") in a neon noir like *Katana ZERO* are unintentionally funny.

### 7. Taste test
> **Ask:** Would a player in Riyadh, Cairo, or Casablanca, not knowing the game's original language, believe the dialogue was written in Arabic?
>
> **Reject if:** phrases like «انظر، أنا أشعر بـ» ("Look, I feel..."), «لقد قمتُ بتدمير» ("I have performed the destruction of..."), or «هل أنت جاد؟» ("Are you serious?") keep appearing.

## 26. Recreate jokes and idioms for Arabic players

**Use when:** you are localizing dark jokes, biting replies, and English idioms into Arabic.

### 1. Human core
Jokes die first in literal translation. "Break a leg" in word-for-word Arabic is a threat. In *Hades*, *Dead Cells*, or *Katana ZERO*, half of a character's charm is speed and sting. Transcreation asks what this person would throw at the opponent if they spoke Arabic in the same mess.

### 2. In practice
- **Carry the spark:** first reduce the line to its function (bitter mockery, a pun on death, a jab at vanity). Then build an Arabic image that does the same job in no more words than the original.
- **Use living Arabic idioms:** «عاد بخفّي حنين» ("came back with Hunayn's slippers," empty-handed), «لا ناقة لي فيها» ("I have no camel in this," not my business), «كمن يشتري الهواء» ("like someone buying air"). Or invent one from the game's own materials: ash, rust, bone, blood.
- **Punchline last:** in dry jokes, the killing word comes at the very end, after a light pause. Moving it to the middle to satisfy textbook grammar kills the laugh.
- **Replace impossible puns:** when a skill name or bark depends on an English pun, never explain it in brackets. Make a new Arabic pun from the character's weapon or element (fire, shadow, poison).

### 3. Dead vs alive
English: "Well, look what the cat dragged in. Still allergic to dodging?"
- **Dead:** «حسناً، انظر ماذا جرّت القطة إلى الداخل. هل ما زلتَ تعاني من حساسية تجاه المراوغة؟» (a real cat and a medical allergy)
- **Alive:** «أهلاً بمن لفظه النهر مجدداً... ما زلتَ تصدّ السهام بوجهك؟» ("Welcome to the one the river spat out again... still blocking arrows with your face?")

For "bit off more than you could chew," the literal «قضمتَ أكثر مما تستطيع مضغه» falls flat. «بلعتَ لقمةً أوسع من حلقك» ("you swallowed a bite wider than your throat") stings.

### 4. In real games
- [Of Games Localization into Arabic — Saudisoft](https://localization.saudisoft.com/of-games-localization-into-arabic/) explains that jokes, idioms, and cultural expressions in modern games are recreated to match their effect on the Arab player. It warns against translating proverbs word for word, since the text should read as if written in Arabic.
- [A Step-by-Step Guide to Game Localization — Keywords Studios](https://www.keywordsstudios.com/en/about-us/news-events/news/a-step-by-step-guide-to-game-localization/) counts understandable references and living humor among localization's goals. For banter-heavy games like the three above, that means letting the translator rephrase sarcasm and swap metaphors to protect the speaker's personality.

### 5. In production
Add a small `transcreation_ok` column to the localization table (`YES` on sarcastic lines, barks, and comic signs), with a short note on the implied meaning and the intended laugh (`Intent: teasing player for dying to arrows repeatedly`). The localizer need not fear an automatic check that wants a literal match. Judge those lines by whether they are funny in Arabic.

### 6. Limits
Transcreation gives no license to change story facts or add internet memes that break a fantasy world and age within two years. Stay in the setting: dry and Olympian in *Hades*, harsh noir in *Katana ZERO*, and no modern street jokes in an ancient temple.

### 7. Taste test
> **Ask:** Reading only the Arabic line, do you laugh or smirk the way an English reader does at the original?
>
> **Reject if:** it reads like a deformed English idiom ("the cat dragged," "bit more than you chew," "break the ice") that the player must translate back into English to get the joke.

## 27. Tag gender and number for Arabic strings

**Use when:** you are building the string table and variables, before anything goes to an Arabic translator.

### 1. Human core
English "you" covers a man, a woman, two people, and a crowd, and "ready" never changes. In Arabic, verbs, adjectives, and pronouns all change, and there is a separate dual form for exactly two. Send bare strings and a heroine gets addressed as a man. To an Arab player that reads as a game that was not made for them.

### 2. In practice
- **Four required columns:** never export dialogue without `speaker_id` (and gender), `listener_id` (gender and number), `scene_context`, and `variable_types`.
- **Six plural forms (CLDR):** any text with a count needs all six: `zero`, `one` («جولة واحدة», one run), `two` («جولتان», two runs, no digit), `few` for `3–10` («5 جولات»), `many` for `11–99` («15 جولةً»), `other` («100 جولة»).
- **No joining mid-sentence:** never code `"You defeated " + boss_name + " with " + weapon_name`. The article, gender, and prepositions break. Put the variable in its own slot (`الخصم: {boss}`, "Opponent: {boss}") or write full templates for both genders (`{gender:m:جاهز|f:جاهزة}`, "ready") if the player chooses the hero's gender.
- **Genderless heroes:** for a being like the Knight in *Hollow Knight*, fix one form for the whole game, such as the masculine title «الفارس» ("the knight") or «الشبح» ("the ghost"). Never drift between scenes.

### 3. Dead vs alive
A heroine has just beaten two bosses and has one run left.
- **Dead:** «أنتَ كنتَ شجاعاً جداً! لقد هزمتَ 2 زعماء وتبقى لك 1 جولات!» (she is addressed as a man, "2" takes the wrong plural instead of the dual, and "1" takes a plural noun) The source was `"You were brave! Defeated {n} bosses, {m} runs left!"` with no `CLDR plural` and no `gender_branch`.
- **Alive:** «كنتِ أشجع مما توقعتُ... أسقطتِ زعيمَين، ولم يبقَ أمامكِ سوى جولة واحدة.» ("You were braver than I expected... you took down two bosses, and only one run is left.") With `listener_gender=F`, `ICU MessageFormat` nests the count inside the gender: `{listener_gender, select, female{{boss_count, plural, zero{لم تُسقطي زعيماً} one{أسقطتِ زعيماً واحداً} two{أسقطتِ زعيمَين} few{أسقطتِ # زعماء} many{أسقطتِ # زعيماً} other{أسقطتِ # زعيم}}} other{...}}`

### 4. In real games
- [Arabic Game Localization: Dialects, Directionality, and Cultural Sensitivity — LocPick](https://locpick.com/blog/arabic-game-localization-dialects-directionality-cultural-sensitivity) details why gender, the dual, and multiple plurals must be supported in the pipeline. Ignoring them throws the player out at the first reward screen.
- [A Step-by-Step Guide to Game Localization — Game Developer](https://www.gamedeveloper.com/business/a-step-by-step-guide-to-game-localization) stresses that a string without context has several readings. Supply screenshots, comments on who speaks and where, a style guide, and a glossary.

### 5. In production
In Godot 4, use standard `.po` files with the header `Plural-Forms: nplurals=6; plural=(n==0 ? 0 : n==1 ? 1 : n==2 ? 2 : n%100>=3 && n%100<=10 ? 3 : n%100>=11 ? 4 : 5);` and call `tr_n()` for every string with a counter. If players choose the hero's gender, write a small `tr_gender(key, gender)` helper that picks `KEY_M` / `KEY_F`.

### 6. Limits
If the hero's gender is fixed (Zagreus, Yi, Madeline), skip the switch and document everyone's gender in the export table.

### 7. Taste test
> **Ask:** With the numbers `0, 1, 2, 3, 11, 100` and listeners of both genders, is every Arabic line grammatically correct?
>
> **Reject if:** you find one heroine addressed as a man, one «1 جولات» or «2 زعماء» (digit plus wrong plural), or one variable glued to a broken article («سيف الـالرماد», "sword of the the-ash").

## 28. Give each archetype its own Arabic register

**Use when:** you are setting the Arabic voice of each character type: the god, the killer, the sage, the child.

### 1. Human core
A god, a sarcastic killer, a broken sage, and a curious child can each sound different in English, then all come out in the same polite, middling MSA. Arabic has a wide range of registers, and a flat translation throws it away.

### 2. In practice
- **Five registers:** assign one to every character before localization starts.
  1. **High liturgical:** brief, firmly built sentences, weighty verbs such as «توطّأ» ("trod"), «أقسم» ("swore") and «ارتدّ» ("turned back"), heavy sensory images. For great gods and the priests of *Blasphemous* or *Hades*.
  2. **Sharp living MSA:** clipped sentences, questions without «هل» (the question word), biting images, fast rhythm. For Zagreus or the killers of *Katana ZERO*.
  3. **Cold analytical:** exact terms, deliberate neutrality, cold conditional sentences. For Yi in *Nine Sols* or facility scientists.
  4. **Intimate, weary:** many pauses, warm everyday words, soft sentences without oratory. For wounded companions and hub allies.
  5. **Innocent, curious:** simple concrete words, questions one after another, open wonder. For Shuanshuan or small creatures.
- **Length marks register:** a terse fighter stays within 6 Arabic words. An arrogant noble stretches a sentence with a condescending conditional.
- **Break register only on purpose:** at his defeat, the haughty god says one broken three-word sentence.

### 3. Dead vs alive
Three characters warn the player away from the same hall.
- **Dead:** God: «أنتَ لن تنجح في عبور هذه القاعة لأن قوتي أكبر من قوتك.» ("You will not succeed in crossing this hall because my power is greater than yours.") The killer and the child say the same sentence with a different ending.
- **Alive:**
  - God: «ما خُلقتْ هذه العتبة لتطأها قدمٌ فانية... ارتدّ، أو صِرْ رماداً.» ("This threshold was not made for mortal feet. Turn back, or be ash.")
  - Killer: «تتحدى حظك مجدداً؟ راهنتُ مع الحارس أنك لن تصل حتى العمود الثاني.» ("Pushing your luck again? I bet the guard you wouldn't make the second pillar.")
  - Child: «لا تدخل هناك! سمعتُه يأكل الحديد بأسنانه... أرجوك لا تذهب!» ("Don't go in there! I heard it eating iron with its teeth... please don't go!")

### 4. In real games
- [Of Games Localization into Arabic — Saudisoft](https://localization.saudisoft.com/of-games-localization-into-arabic/) explains that a translator needs to know, for every line, who says it to whom, how, where, and when, and that each character's tone must stay consistent in voice acting.
- [A Step-by-Step Guide to Game Localization — Keywords Studios](https://www.keywordsstudios.com/en/about-us/news-events/news/a-step-by-step-guide-to-game-localization/) stresses giving translators the tone, character descriptions, and a map of relationships before they start. That is what protects contrasts like those in the *Hades* cast.

### 5. In production
Add an `ar_register` column to the localization table with an explicit code for each character: `LITURGICAL` / `SHARP_MSA` / `ANALYTICAL` / `INTIMATE` / `INNOCENT`. Assign one Arabic reviewer per main character. Never split one character among three translators.

### 6. Limits
Royal language so ornate that young players cannot follow it has failed. So has a child who speaks in deliberate grammar mistakes. Every register must be readable at action speed, with the difference in verb choice, breath length, and metaphor.

### 7. Taste test
> **Ask:** With names hidden, can you tell the god's Arabic line from the thief's and the child's by vocabulary and rhythm alone?
>
> **Reject if:** everyone in the Arabic version speaks one translator's polite, average MSA.

## 29. Rebuild the dialogue box for Arabic reading

**Use when:** you are setting Arabic fonts, right-to-left layout, and interrupt timers in a fast game's interface.

### 1. Human core
Arabic runs right to left in joined letters. A font that splits them, a question mark on the wrong side, or a timer tuned to English can ruin a good line before the player reaches the third word.

### 2. In practice
- **Mirror the whole box:** move the portrait to the right, where the Arabic reader's eye starts. Text flow, the "next" icon, and the choice cursor all run right to left.
- **Readable fonts:** no tangled Ruqʿah or ornamental Diwani styles in action boxes. Use a clear modern face (*Cairo*, *IBM Plex Sans Arabic*) or a hand-made Arabic pixel font at 16px+.
- **More size and air:** raise the Arabic font size by +12% to +18% over the Latin and set `line_height` to 1.45–1.6×, because dots, ascenders, descenders, and vowel marks need vertical room.
- **Arabic timing:** time barks and interrupt windows from the real Arabic word count (`base 1.2s + 0.32s per word`), plus a `+15%` margin for text with vowel marks or rare terms. Never copy the English timer.
- **Isolate mixed text (`BiDi`):** wrap numbers and button names (`[R1]`, `+25%`) in direction isolates (`RLI ... PDI`), so punctuation does not flip and words keep their order.
- **Light vowel marks only:** add them where they prevent confusion: `قُتِلَ` ("was killed") against `قَتَلَ` ("killed"), `عُدْ` ("come back") against `عَدّ` ("counted"). Marking every letter slows reading.

### 3. Dead vs alive
- **Dead:** portrait on the left, text left-aligned at 11px with lines touching, the question mark jumping to the right of the sentence (`؟أنت هنا ماذا تفعل`, "?you here what are doing"), and an interrupt timer that ends in 1.5 seconds, before the option can be read.
- **Alive:** portrait on the right, facing the text. A clean font 15% larger, `line_height: 1.55`, two lines at most. `[L1]` sits correctly inside «اضغط [L1] للصدّ» ("press [L1] to parry"). Letters stay joined through `HarfBuzz`, and the timer follows the Arabic word count.

### 4. In real games
[Arabic Game Localization Guide — LocalizeDirect](https://www.localizedirect.com/posts/arabic-game-localization/) and [Arabic Game Localization: Dialects, Directionality, and Cultural Sensitivity — LocPick](https://locpick.com/blog/arabic-game-localization-dialects-directionality-cultural-sensitivity) list the problems: joined letters (ligatures), UI mirroring, and Arabic text length against English. LocalizeDirect cites the Arabic version of *Minecraft Legends*, which translation and layout errors made unplayable. The risk is higher in fast-reading games such as *Katana ZERO*, *Hades*, and *Celeste*.

### 5. In production
In Godot 4, enable `TextServerAdvanced` (built on ICU and HarfBuzz by default) and set `layout_direction = LAYOUT_DIRECTION_APPLICATION_LOCALE` on root `Control` nodes, so `HBoxContainer` mirrors by itself. Build a test scene (`rtl_stress_test.tscn`) with the 10 longest Arabic lines, numbers, button icons, and the `shake` and `typewriter` effects. Check it at `1080p` and `720p` (close to the Steam Deck's 1280x800 screen) before any release build.

### 6. Limits
Mirror reading flow, menus, and dialogue boxes only. Never mirror the physical game, character movement, or the D-pad. Left stays left on a controller. Avoid thin weights, which vanish over bright battle backgrounds.

### 7. Taste test
> **Ask:** On a `720p` screen, can an Arab player read a quick box or interrupt option in 2.5 seconds, as comfortably as an English reader?
>
> **Reject if:** one letter separates during the typewriter effect, dots from one line touch the next, a question or exclamation mark jumps to the start of the sentence, or the timer ends before the Arabic options can be read.

## 30. Keep one context bible for all dialogue

**Use when:** you are setting up the shared database for writers, actors, and localizers.

### 1. Human core
The director writes chapter one dry, a second writer makes the side quests sentimental, and the actor and the Arabic localizer receive 3,000 bare rows where sarcasm, tears, and lies look the same. A context bible carries tone and subtext through every hand.

### 2. In practice
- **Seven column groups:** keep one source of truth, `dialogue_master.csv`. Every line has:
  1. `string_id`: stable and meaningful, such as `HUB_SMITH_DEATH_POISON_01`.
  2. `speaker_id` and `listener_id`, with gender and number.
  3. `scene_trigger`: when and where it appears, and the player's mechanical state.
  4. `subtext_and_tone`: what the character really feels ("hides panic behind cold sarcasm").
  5. `max_chars / max_sec`: box and time limits.
  6. `en_text` and `ar_text`, with `ar_register` and `transcreation_ok`.
  7. `vo_direction`: physical direction for the actor, and the line being answered.
- **Red lines on page one:** in half a page, list 5 things this game forbids (modern meta sarcasm, mechanics explained by characters, direct emotional statements, breaking the chosen Arabic register), plus 3 dead and alive examples from your own game.
- **Closed glossary:** approve a `World_Glossary` of areas, bosses, abilities, and titles before translating the first line. Otherwise the ability *Soul* becomes «روح» ("spirit") in one scene, «نفس» ("self") in another, and «جوهر» ("essence") in the menu.
- **Keep it alive:** update it with every change to a character or boss arc.

### 3. Dead vs alive
- **Dead:** `LINE_402 | "Fine. Take it."` No speaker, listener, or context. The actor reads it kindly, the localizer writes «جيد. خذه.» ("Good. Take it."), and the climax is ruined.
- **Alive:** `ID: BOSS2_RECKON_04 | Speaker: WARDEN (M, LITURGICAL) -> Listener: HERO (M) | Trigger: Post-defeat, Hero wears Sister's Ring | Subtext: Broken pride; realizes Hero earned the ring, speaking through blood | MaxChars: 45 | VO: Whispered, exhaling, bitter peace`. The same English line now becomes «ليكن... خذه. أنتَ أولى به.» ("So be it... take it. You have the better claim.")

### 4. In real games
- Both [A Step-by-Step Guide to Game Localization — Game Developer](https://www.gamedeveloper.com/business/a-step-by-step-guide-to-game-localization) and [A Step-by-Step Guide to Game Localization — Keywords Studios](https://www.keywordsstudios.com/en/about-us/news-events/news/a-step-by-step-guide-to-game-localization/) name missing context as a frequent source of localization errors and recommend a style guide and a glossary. Combine them with character descriptions in one `Localization & Narrative Bible`, above all when a small team hands over to several actors and localizers.
- *Hades*, *Nine Sols*, and even the sparse narration of *Ori and the Will of the Wisps* show the consistency to aim for: each character keeps their tone, relationships, and terms from the first scene to the secret ending.

### 5. In production
Keep `dialogue_master.csv`, `world_glossary.csv`, and `voice_bible.md` in the game's own Git repository (`res://data/narrative/`). Build one import tool that turns the CSV into Godot resources and exports the localizer and actor versions with every context column. No files travel by email, and a change to subtext or a term reaches every team at once.

### 6. Limits
A 120-page encyclopedia that nobody reads is worthless. Keep the bible compact, searchable in 5 seconds, and tied directly to the real line table.

### 7. Taste test
> **Ask:** Hand an actor or an Arabic localizer one random line ("You're right.") before they have seen the game. Does the file tell them at once whether it is sarcastic, broken, or a lie, in which register, and to which gender?
>
> **Reject if:** the localization or recording table holds bare text without `speaker_id`, `listener_id`, and `subtext_and_tone`, or has no `World_Glossary` behind it. Build the bible before any recording or translation.
