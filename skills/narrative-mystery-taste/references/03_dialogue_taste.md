# Narrative mystery: dialogue

30 entries. Read the index, then only the entries you need.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Let the player interrupt mid-sentence](#01-let-the-player-interrupt-mid-sentence) | You are designing walk-and-talk or group conversations that must not freeze play. |
| 02 | [Put the fact first, the filler last](#02-put-the-fact-first-the-filler-last) | You are writing interruptible lines that carry plot information. |
| 03 | [Treat silence as an answer](#03-treat-silence-as-an-answer) | You are designing reply timers and how characters react to being ignored. |
| 04 | [Put distance and delay in the channel](#04-put-distance-and-delay-in-the-channel) | You are writing radio, phone, or message contact between people in different places. |
| 05 | [Make characters dodge the feeling](#05-make-characters-dodge-the-feeling) | A scene of panic, loss, or guilt tempts characters to confess what they feel. |
| 06 | [Cut prose until the player hears it](#06-cut-prose-until-the-player-hears-it) | Your game is text only, or uses static portraits with no voice acting. |
| 07 | [Write body language into the script](#07-write-body-language-into-the-script) | You are connecting the dialogue script to animation, facial expressions, and pauses. |
| 08 | [Make voices recognizable without name tags](#08-make-voices-recognizable-without-name-tags) | You are reviewing group dialogue and suspect that everyone sounds like one writer. |
| 09 | [Let the guilty narrator explain it away](#09-let-the-guilty-narrator-explain-it-away) | You are writing an unreliable narrator or a narcissist who hides a crime. |
| 10 | [Break the quips into ordinary speech](#10-break-the-quips-into-ordinary-speech) | You are cleaning a draft of polished movie comebacks and artificial perfection. |
| 11 | [Cut every "as you know" line](#11-cut-every-as-you-know-line) | An opening scene has to introduce a shared past or a strange world. |
| 12 | [Answer human panic in HR language](#12-answer-human-panic-in-hr-language) | You are writing company manuals or automated messages in the middle of a psychological disaster. |
| 13 | [Pay off small choices days later](#13-pay-off-small-choices-days-later) | You want day-one decisions to come back as casual remarks in later chapters. |
| 14 | [Let the player's gaze trigger the comment](#14-let-the-players-gaze-trigger-the-comment) | You are designing companion remarks about objects the player examines. |
| 15 | [Direct text speed like an actor's delivery](#15-direct-text-speed-like-an-actors-delivery) | You are setting typing speed, pauses, and letter shake in text-only dialogue. |
| 16 | [Make ancient logs tease each other](#16-make-ancient-logs-tease-each-other) | You are writing lost letters or records of a dead civilization for the player to read. |
| 17 | [Kill a joke with something wrong](#17-kill-a-joke-with-something-wrong) | You are balancing psychological horror with nervous humor so players do not go numb. |
| 18 | [Offer three stances, never good and evil](#18-offer-three-stances-never-good-and-evil) | You are writing player choices and deciding how they build a relationship. |
| 19 | [Slip one wrong line into small talk](#19-slip-one-wrong-line-into-small-talk) | You are writing residents of a mysterious town or harbor who should quietly disturb the player. |
| 20 | [Replace fake depth with an object](#20-replace-fake-depth-with-an-object) | You are doing the final edit and hunting for clichés and fake philosophy. |
| 21 | [Split lines by breath, not paragraph](#21-split-lines-by-breath-not-paragraph) | You are turning narrative text into bubbles or boxes that read at a glance. |
| 22 | [Let conversations break off without a goodbye](#22-let-conversations-break-off-without-a-goodbye) | A conversation is cut short by exploration, embarrassment, or a lost signal. |
| 23 | [Give each trade one or two words](#23-give-each-trade-one-or-two-words) | Characters with specific jobs should sound like they do them, without complicating the text. |
| 24 | [Hide the confession in small talk](#24-hide-the-confession-in-small-talk) | You are building a harsh emotional reveal and want no theatrical speech. |
| 25 | [Make important words cost a resource](#25-make-important-words-cost-a-resource) | You are combining survival, dice, or time systems with dialogue choices. |
| 26 | [Choose one living register of Arabic](#26-choose-one-living-register-of-arabic) | You are deciding the base level of Arabic for a game before writing starts. |
| 27 | [Split Arabic into three register tiers](#27-split-arabic-into-three-register-tiers) | You are separating the Arabic of menus and official documents from everyday dialogue. |
| 28 | [Translate Arabic irony by its effect](#28-translate-arabic-irony-by-its-effect) | You are adapting sarcasm, hesitation, or idiom from English into Arabic. |
| 29 | [Size Arabic lines for timed bubbles](#29-size-arabic-lines-for-timed-bubbles) | You are setting up Arabic dialogue UI, fast bubbles, or lines that mix in numbers. |
| 30 | [Separate Arabic voices by rhythm, never dialect](#30-separate-arabic-voices-by-rhythm-never-dialect) | You are building a varied Arabic-speaking cast and want no lazy dialect caricature. |

## 01. Let the player interrupt mid-sentence

**Use when:** you are designing walk-and-talk or group conversations that must not freeze play.

### 1. Human core
Tense people and close friends do not wait for a green light to speak. They jump in halfway through a thought when they lose patience or think of a joke. Polite turn-taking ("I have finished, now pick from the menu") feels like a vending machine. Interrupting while still moving makes the conversation part of play.

### 2. In practice
- Detach the choice window from the end of the voice line. Show the three bubbles **1.2 to 2.5 seconds** before the companion finishes, so the player decides whether to wait or cut in.
- Protect plot information by putting it in the **first 60% of the sentence**. Leave the last 40% open to interruption.
- Let the voices overlap for **180 to 350 milliseconds** when the player cuts in, and give the interrupted speaker a 0.25-second `fade-out`. A hard cut sounds like a fault.
- Write a short cumulative reaction for a player who interrupts the same character twice in a row ("Hey, let me finish!"), so the other person has nerves.

### 3. Dead vs alive
- **Dead:** the companion stops walking, the camera locks, and he says at full length: "I believe the sound coming from the cave is very alarming, and perhaps we should return. What is your opinion?" Then he stands like a statue until you click.
- **Alive:** they are climbing the slope and the choice appears while he talks. Companion: "Look, last time we chased a signal like this it was just some busted relay and-" / Player, cutting in: "Busted relays don't call my name."

### 4. In real games
- In *Oxenfree*, Night School Studio replaced the rigid dialogue tree with bubbles that float over Alex's head while the teenagers keep walking, climbing, and chatting. The conversation flows without taking control away from the player ([Game Developer](https://www.gamedeveloper.com/design/how-i-oxenfree-i-s-narrative-unfolds-like-a-free-flowing-conversation)).
- An analysis of the system says that being able to break in on Ren or Jonas while they are flustered is a large part of what makes the cast convincing ([Rock Paper Shotgun](https://www.rockpapershotgun.com/the-joy-of-oxenfrees-natural-dialogue-system)).

### 5. In production
- In Godot 4, do not run dialogue under `SceneTree.paused = true`. Build a non-blocking `DialogueRunner` that reads a time marker such as `[window_open=0.65]` from the line file, then shows the bubbles over the character's head with a `Control` that follows the `Camera2D/3D` projection.
- Give each speaker a separate `AudioStreamPlayer`. When a reply is picked, use a `Tween` to drop the previous speaker by `-18 dB` over 0.25 seconds instead of calling a raw `stop()`.

### 6. Limits
If interruption is open during a key reveal or complicated survival instructions, players will cut the line by accident and be angry that they missed what to do. Frequent interruptions also strip a quiet, sad scene of its dignity. Slow the rhythm and close the window for a while when a character needs to be heard to the last breath.

### 7. Taste test
> **Ask:** Can the player reply or interrupt while everyone keeps walking, without characters freezing like dolls to wait for their turn?
>
> **Reject if:** the companion stops talking completely and stares into space until the player clicks, in every ordinary exchange. Take that system apart.

## 02. Put the fact first, the filler last

**Use when:** you are writing interruptible lines that carry plot information.

### 1. Human core
Interruption code alone creates an editing problem. If a line is built like written prose, its key word sits at the end, and an interrupting player never hears it. People tend to say the important part first, then trail off into hesitation, excuses, or small talk. The line then sounds natural whether the player cuts in or lets it fade.

### 2. In practice
- **Core first, tail second.** Put the story fact or main feeling in the first five to eight words, then add an optional tail of **4 to 8 words** with no important new information.
- Build tails from hedges that suit the character: "...I mean, if you even still care," "...I don't know, maybe I'm overreacting," "...at least, that's what I heard."
- Mark the start of the tail in the script with a clear separator such as `|`, so the audio engineer or the text system knows where the safe window opens.
- Read every interruptible line aloud twice, once to the period and once stopping at `|`. Both versions must make sense and have a sound rhythm.

### 3. Dead vs alive
- **Dead:** "We must go to the north tower now, because I saw something terrifying there, which is the key to the secret cellar." If the player cuts in after "north tower," the cellar key is never mentioned.
- **Alive:** "The cellar key's on the north tower desk | I mean, unless somebody's moved it since."

### 4. In real games
[Rock Paper Shotgun's](https://www.rockpapershotgun.com/the-joy-of-oxenfrees-natural-dialogue-system) analysis of *Oxenfree* points out that the Night School Studio writers deliberately put familiar filler at the ends of lines (`trailing conversational filler`) as an unspoken invitation to interrupt. Cut in and the talk feels spontaneous and sharp. Stay quiet and the character finishes. The same article calls these lines a large part of what makes the characters convincing. [Game Developer](https://www.gamedeveloper.com/design/how-i-oxenfree-i-s-narrative-unfolds-like-a-free-flowing-conversation) describes the game's conversation as one that hardly ever stops.

### 5. In production
- Add a column or simple tag to the script sheet (CSV or Yarn Spinner) that gives the safe point, either `safe_cut_sec` or a `[cut]` mark inside the line, in every language you ship.
- In Godot, do not let the player's choice timer close before `[cut]`. If the player presses earlier, queue the decision for a fraction of a second and fire it as soon as the core of the line has passed. The meaning is protected and you record no extra takes.

### 6. Limits
Give the whole cast hesitant tails and everyone becomes the same flustered teenager. A firm or harsh character does not say "I don't know, honestly." Their tail is a dry confirmation or a sideways jab: "...that's if we ever bother to move." Too much filler also slows the pace for players who rarely interrupt.

### 7. Taste test
> **Ask:** If you cut every interruptible line at two thirds, is the puzzle information still complete, and does the cut sound like everyday talk?
>
> **Reject if:** a mid-line interruption loses an important clue, or leaves a sentence with no verb that confuses the player. Turn the structure of the line around.

## 03. Treat silence as an answer

**Use when:** you are designing reply timers and how characters react to being ignored.

### 1. Human core
When someone you love asks "Are you okay?" and you look at the floor for four seconds, you have answered, and harshly. Games waste this when the timer waits forever or a missed input counts as nothing. A suspicious look or a sigh tells the player that saying nothing was a position they took.

### 2. In practice
- Run choice timers at **4.5 to 7 seconds** in ordinary dialogue (about **+15%** in Arabic for comfortable reading). Show time with a quiet fading bar or slowly dimming bubbles. A numeric countdown reads like a bomb.
- At every sensitive dialogue point, write an explicit fourth branch named `ON_SILENCE`, scaled to the context: mild awkwardness ("Okay... got it."), provocation ("Don't answer, fine, I'm talking to myself anyway."), or uneasy worry ("Hello? You still on the line?").
- Keep a hidden counter (`silence_streak`). One silence passes. After three in one scene the character changes tone and starts to doubt the player or withdraw.
- Never punish silence with a failed mission. Pay it back in drama: a different tension, or a character who fills the gap by blurting out what worries them.

### 3. Dead vs alive
- **Dead:** the timer runs out and the game picks the friendly first option ("Yes, I'm perfectly fine!"), or the character carries on as if they never asked: "Great! Let's proceed to the lighthouse."
- **Alive:** "Be honest. Did you read the file under his bunk?" Five seconds pass and the bubbles quietly dissolve. Then, lower: "...Right. Okay. You don't have to swear to it."

### 4. In real games
- *Oxenfree* treats letting the bubbles disappear as a dialogue decision of its own. Friends comment on it, with reactions that range from annoyance to worry ([Rock Paper Shotgun](https://www.rockpapershotgun.com/the-joy-of-oxenfrees-natural-dialogue-system)).
- In *Firewatch* you can leave Delilah without a reply and the game does not freeze. According to the [Firewatch GDC Talk](https://www.youtube.com/watch?v=wj-2vbiyHnI), what you leave unsaid also counts: if you do not tell Delilah something about your life, she guesses and fills the gap herself.

### 5. In production
- In your dialogue tool (Yarn Spinner, Dialogic, or JSON), give every choice block an optional `timeout_node` output, so a click is never the only way out.
- Store two light variables in scene state: `last_was_silent: bool` and `silent_count_scene: int`.
- You do not need 100 complex silence branches. Write dedicated ones for the pivotal scenes (20% of conversations). Everywhere else, use a good sigh or transitional remark and rejoin the main path.

### 6. Limits
If the timer is faster than an average reader (some people read Arabic text slowly and carefully), players feel punished for reading speed and never sense that they chose silence. Provide an `Accessibility` option that extends reading time or shows an explicit "Stay silent" button for people who want no time pressure.

### 7. Taste test
> **Ask:** If the player refuses every option in an emotional interrogation, does the character notice the silence and treat it as a stance with a psychological price?
>
> **Reject if:** the character keeps talking as if nothing happened, or the system waits forever with no end.

## 04. Put distance and delay in the channel

**Use when:** you are writing radio, phone, or message contact between people in different places.

### 1. Human core
When you cannot see who you are talking to, you fill the gap between "hello" and the reply with suspicion. Did the signal drop? Is he lying? Is someone standing behind him? A small delay, the click of the transmit button, and having to describe what only you can see create closeness mixed with doubt.

### 2. In practice
- Delay replies by **0.6 to 1.8 seconds**, rising to **3 to 5 seconds** in tense moments or bad signal, and mark the start and end of each transmission with a distinct mechanical click or tone.
- Write from mutual blindness. The far character cannot see what you see, so they ask concrete questions: "Describe it. Does it look old, or did someone just put it there?"
- Let the player start the call or answer later with a small physical action, such as raising the radio with one button while walking.
- Use interference for story. In a valley or cellar, let the voice break on one decisive word and recover, so the player has to reconstruct it.

### 3. Dead vs alive
- **Dead:** the radio speaks the second the player enters the room: "I see you found the blue notebook on the desk! That proves the guard has vanished."
- **Alive:** a click, then two seconds of static. Player, raising the radio: "Found his logbook, lying open. The last pages are blacked out." Two seconds of light static, a button click. Voice: "Blacked out? ...Wait. Is the ink wet or dry?"

### 4. In real games
- *Firewatch* puts Henry and Delilah in two distant towers. He describes what he finds and she answers by radio alone. In the [Firewatch GDC Talk](https://www.youtube.com/watch?v=wj-2vbiyHnI), William Armstrong and Patrick Ewing say the radio button was inspired by *Prince of Persia* (2008), where a dedicated button gets your companion to talk about what you see and where you are, whenever you like.
- The distance lets Henry's later doubts about Delilah work without a cutscene. [Game Developer](https://www.gamedeveloper.com/design/realism-in-games-what-makes-firewatch-feel-personal) credits the game's personal feel to its realism: an almost empty interface and characters who seem alive.

### 5. In production
- Add a light `RadioChannel` component that runs the voice through an `AudioEffectHighPassFilter` at 350 Hz and an `AudioEffectLowPassFilter` at 3200 Hz, with a white noise layer (`static_noise`) driven by `signal_strength`, which comes from the player's position on the map.
- Do not record silence into the audio files. Have the engine insert a dynamic `Timer` before the line, plus `squelch_in.wav` and `squelch_out.wav`, so you can retune the tension from scene data in seconds.

### 6. Limits
A long delay on every ordinary line turns into irritating lag. The player walks ahead of the conversation. Save delays of 3 seconds or more for doubt or shock, and never distort the voice until words are lost or the ear gets tired.

### 7. Taste test
> **Ask:** With your eyes closed, or reading the call as text, can you feel a real distance between the two and a device that does not see everything?
>
> **Reject if:** the far character comments on visual details the player never reported, or replies in 0 milliseconds with no channel rhythm.

## 05. Make characters dodge the feeling

**Use when:** a scene of panic, loss, or guilt tempts characters to confess what they feel.

### 1. Human core
Characters who describe their feelings with dictionary precision ("I feel fear and guilt because I let you down") expose dead writing fast. People at the peak of fear or shame avoid the truth. They fight over a broken coffee cup, mock something trivial, or insist everything is under control while their hands shake. The player has to find the pain in that gap.

### 2. In practice
- **Talk about the surface to expose what is under it.** Before writing a charged scene, put the forbidden truth in the script margin (*I think I caused her death*). Ban the character from saying it, and have them talk around it through an object or a trivial practical detail.
- Delete direct statements such as *I feel angry, scared, guilty, betrayed* or *this breaks my heart*. Replace them with a defense: denial, blame, a change of subject, or a cold practical question.
- Mismatch the size of the emotion. An outburst over a stove that will not light says the real bomb is buried elsewhere.
- Leave one small crack in the armor, a slip of the tongue or a sudden stop, so the player reads the dodge as muffled panic and does not mistake it for indifference.

### 3. Dead vs alive
- **Dead:** "I am terrified and consumed by guilt because we disabled the ship, and I'm afraid everyone will die because of me!"
- **Alive:** "All we've got left is cold beans? Six months of signing inventory sheets and nobody packed salt... Hey, don't look at me like that. The hatch was already open when I got there."

### 4. In real games
- In *Firewatch*, Henry runs from his wife Julia's illness to a lookout tower in Wyoming, but he rarely gives a tearful speech about it. He dodges with dry jokes and an obsession with a supposed conspiracy in the forest. Delilah dodges her loneliness with sarcasm, drink, and a change of subject when a question nears her past. [Game Developer](https://www.gamedeveloper.com/design/realism-in-games-what-makes-firewatch-feel-personal) sums up Henry's journey as an attempt to come to terms with his wife's dementia.
- In *Mouthwashing* the crew, Jimmy above all, buries the disaster under administrative chatter and staged panic about side issues, until the size of the crime shows through the cracks (further viewing: [MinnMax interview](https://www.youtube.com/watch?v=bSK8kWoAlD0)).

### 5. In production
Add a `subtext_intent` comment field to the dialogue sheet, hidden from the player (for example "hides his panic by blaming maintenance"). It stops writers and translators from explaining the evasion away, and tells the animator and sound artist to pick a tense tone or wandering look that contradicts the cool words.

### 6. Limits
Evasion with too few clues makes characters look shallow or indifferent. Give the player at least one contextual signal (an object in the room, a tremor in the text, a passing look) that shows the joke or petty argument is a thin mask.

### 7. Taste test
> **Ask:** Is there a real feeling under the words that the player works out without the character announcing it?
>
> **Reject if:** a line has the character explain their mental state like a report to a psychiatrist ("I feel lonely and regretful right now"). Delete it and rebuild it around a dodge or a concrete detail.

## 06. Cut prose until the player hears it

**Use when:** your game is text only, or uses static portraits with no voice acting.

### 1. Human core
Small teams often worry that a game without voice acting will feel less cinematic, so they make up for it with long paragraphs that explain every gesture. A short line with one sharp physical detail does more. The player supplies the rasp in the voice and the tremble of the lip, and that beats an average voice performance.

### 2. In practice
- **One sensory detail per click.** Do not describe the face, the room, and the past in one box. Land one hit ("He taps the metal table with broken nails") and go straight to speech.
- Cut **at least 30%** of the first draft of every text scene. Strike stacked adjectives ("dark, desolate, frightening": keep one concrete one) and adverbs that explain delivery ("he said furiously, shouting"). Let the sentence structure do the shouting.
- Cap each screen or click at **12 to 24 words**, and never pass 32 when a box joins an action line with speech. Any block over 4 lines looks like homework.
- Replace full voice-over with a cheap sound signature per character: a short hum or a distinct typing tone, built from only 2 or 3 samples.

### 3. Dead vs alive
- **Dead:** "The tired old mechanic looked at you with sad eyes full of sorrow and deep regret as his oil-stained hands trembled, then said in a broken voice: I cannot fix your engine because the parts ran out long ago, and it pains me."
- **Alive:** first click: He wipes his knuckles with a rag too black to clean anything. Second click: "No parts. If there were, I'd have fixed my own boat first."

### 4. In real games
- *Citizen Sleeper* has no voice-over. Its lean prose and static portraits leave room for the player's inner voice. In an interview with [Point'n Think](https://www.pointnthink.fr/en/interview-gareth-damian-martin-2/), Gareth Damian Martin explains that they write each character's scene first in order to discover that character's voice.
- *Mouthwashing* has no voice acting either: short, blunt lines, with the ship's silence and machine noise between them. In the [MinnMax interview](https://www.youtube.com/watch?v=bSK8kWoAlD0), Johanna Kasurinen says she took an axe to the script after watching a playtester click on and on through dialogue that would not end.

### 5. In production
- Write a simple Python linter for the dialogue files that warns about any paragraph over 32 words, or with more than three adjectives in a row.
- In Godot, give each character a static portrait with only 3 or 4 clearly different expressions (neutral, wary, broken, sarcastic) and a typing tone with its own `pitch_scale`. You get physical presence for a tenth of the cost of voice-over.

### 6. Limits
Cut too far and you get military telegrams ("He left. Opened. Screamed."), which are cold and mechanical and kill the emotional rhythm. Economy means every word that stays carries sensory or psychological weight worth its space on screen.

### 7. Taste test
> **Ask:** From two short lines, can you hear the character's tone and picture their movement without a narrator explaining how they feel?
>
> **Reject if:** the dialogue box is full of stacked adjectives and verbs that explain feelings ("she said with obvious tension, in a trembling voice..."). Stop and cut the weaker half.

## 07. Write body language into the script

**Use when:** you are connecting the dialogue script to animation, facial expressions, and pauses.

### 1. Human core
Much of what a person means shows in dropped shoulders or a one-second stop before a lie. When the writer finishes the text and an animator later drops "talk gesture 2" on top, the character becomes a ventriloquist's dummy. Small acting commands inside the line let the writer place the look or the sigh on the exact word.

### 2. In practice
- Define a small, ready-to-use set of `Inline Commands`, no more than **10 to 14 micro-actions**: `<<look_away>>`, `<<eyes_wide>>`, `<<slouch>>`, `<<pause 0.7>>`, `<<turn_to player>>`, `<<step_back>>`.
- Put the command **before** the revealing word or in the middle of the line, and avoid defaulting to the start. The eyes widen on the dangerous name. The speaker looks away right before the lie.
- Use the body against the words as a mystery tool. The character says "I've got no problem with him," and `<<arms_cross>>` or `<<glance_door>>` exposes them before the sentence ends.
- Limit yourself to **one or two gesture commands per two lines** (a pause is timing and does not count). Movement on every word makes a hyperactive cartoon, and the gestures that matter lose their force.

### 3. Dead vs alive
- **Dead:** the character holds a static `Idle` for 6 lines, then a generic `Talk_Loop` starts: "Honestly, I am very surprised by what I found here, and I feel suspicious!"
- **Alive:** "Nope. `<<glance_floor>>` Didn't hear a thing last night." / `<<pause 0.6>>` `<<eyes_narrow>>` "...Why the basement?"

### 4. In real games
- The makers of `Yarn Spinner` showed how *Night in the Woods* lets the dialogue script drive scene logic and physical acting directly. The writer slips commands for Mae's expression, her slouch, her turns, and small pauses into the middle of lines, so the text plays with the timing of a stage performance ([Secret Lab Blog](https://secretlab.games/blog/2017/11/14/how-night-in-the-woods-uses-yarn-spinner)). The characters are simple, expressive shapes, so one eye movement or shrug can replace a lot of explanation.
- For the game's design decisions in general, see the coverage of Scott Benson's talk on [80.lv](https://80.lv/articles/gdc18-the-design-of-night-in-the-woods).

### 5. In production
- In Godot 4, with `Yarn Spinner` or a custom BBCode parser, define a small dictionary that maps simple tags (`[act:look_away]`, `[wait:0.6]`) to `character.play_micro_pose(name)`. That function calls `AnimationPlayer` or changes the eye or face `frame` partway through the `visible_characters` flow.
- Make the tags optional and safe. If a minor character lacks the pose, ignore the tag silently and keep the scene running, or the script becomes a maintenance nightmare.

### 6. Limits
When writers start programming camera positions and lighting inside the dialogue file, the split between jobs collapses, and editing or translating the text becomes a fight with broken brackets. Keep commands to acting signals (a look, a pause, a posture) and leave technical detail to the scene engine.

### 7. Taste test
> **Ask:** With the sound off and the text box hidden for a few seconds, can you still read tension, lying, or relief from the timing of body and eyes?
>
> **Reject if:** the characters are statues all conversation long, moving their mouths in a loop that does not change at a shock or a lie.

## 08. Make voices recognizable without name tags

**Use when:** you are reviewing group dialogue and suspect that everyone sounds like one writer.

### 1. Human core
In many small mystery games the detective, the teenager, and the station manager share one sentence length, one level of sarcasm, and one elegant vocabulary. Real people are recognizable by how they think under pressure: one clips every sentence, one apologizes before asking for what they are owed, one buries the question in side details.

### 2. In practice
- Before the first line, give each main character a **rhythm card with 4 axes**:
  1. **Average sentence length:** clipped at 4 to 7 words, or rambling at 15+.
  2. **Defense under stress:** sarcasm, flat silence, over-explaining, or practical orders.
  3. **Banned words and pet words:** one never says "maybe," only "sure" or "no." Another keeps saying "I mean" or "let's be realistic."
  4. **How they open and close:** straight to the point, or an awkward courtesy first.
- Run the **name-erasure test.** Copy a group scene into a clean document, delete the speaker names, and give it to someone else (or read it yourself two days later). They must identify **at least 85%** of the lines without guessing.
- Build contrast into every pair. Avoid two eloquent, sarcastic characters in one scene. Dry brevity next to anxious chatter brings out both.

### 3. Dead vs alive
- **Dead:** A: "I think this place is unsafe and we should be very careful." / B: "I completely agree, the atmosphere is suspicious and we shouldn't take risks."
- **Alive:** no tags needed. "Door's open. Two steps back." / "Wait, maybe the draft did it? I mean, that latch was rusted through this morning, it doesn't automatically mean somebody's... God, please let it be the draft."

### 4. In real games
- In *Night in the Woods* you can tell Gregg's bruised, childlike impulsiveness, Bea's tired, clipped sarcasm, and Mae's chaotic evasions apart with the portraits removed. Each copes with the town's collapse differently. [Game Developer](https://www.gamedeveloper.com/design/narrativizing-night-in-the-woods) reads the characters through their minigames: Gregg's impulsiveness in smashing light bulbs, and the weight of Bea's responsibilities behind the shoplifting.
- In *Oxenfree*, voices overlap but stay distinct, from Ren's nervous chatter to Clarissa's sharp coldness. A [Game Developer](https://www.gamedeveloper.com/design/how-i-oxenfree-i-s-narrative-unfolds-like-a-free-flowing-conversation) interview mentions that every bubble is visually attached to its speaker, instead of a subtitle tucked away at the side.

### 5. In production
Prepare a single page (`voice_bibles.md`) with 3 untouchable sample lines per character and a column answering "What do they say when told the boat is sinking?" In every writing or localization session, read one character's lines alone with a `speaker_id` filter in the sheet. In two minutes it exposes any line that slipped into the wrong mouth.

### 6. Limits
Do not let the voice shrink into a cartoon catchphrase, such as a character who opens every line with "my friend" or ends each one with a fake laugh. Voice comes from **how someone thinks and builds a sentence.**

### 7. Taste test
> **Ask:** With names and portraits removed from a scene with three characters, can a reader tell them apart within the first three sentences?
>
> **Reject if:** you can swap two characters' lines and nobody notices anything wrong in tone or thinking. Recarve both voices.

## 09. Let the guilty narrator explain it away

**Use when:** you are writing an unreliable narrator or a narcissist who hides a crime.

### 1. Human core
A villain who laughs and says "I did it because I love chaos" belongs in a morning cartoon. A weak, ordinary person who does something terrible, then repaints it until they are the victim or the only responsible adult, disturbs more. Playing through their eyes, you notice the gap between the reasonable language and the damage yourself.

### 2. In practice
- Remove the agent when mistakes come up: "Things got out of hand," "This got blown out of proportion," never "I did this." Switch to a **heroic "I"** for any small act that helps their image: "I'm the only one here cleaning up this mess."
- Use `Minimizing` to turn a victim's call for help into drama or oversensitivity: "You're overreacting, we're all under pressure."
- Plant **two small contradictions, never pointed out,** between the narrator's account and silent physical evidence in the room, or another character's flinch. Let the player connect the two threads alone.
- Keep the tone calm and wrapped in false concern: "I'm only telling you this for your own good."

### 3. Dead vs alive
- **Dead:** "Haha! I deceived the entire crew and I'm the reason the ship crashed, but I will never let anyone uncover my dark secret!"
- **Alive:** "Just listen to me. What happened was a bad call in a bad moment, nobody saw it coming. And if you'd calm down a little instead of spooking the whole crew, we could fix this together. I'm here to take responsibility, right?"

### 4. In real games
- *Mouthwashing* does this with Jimmy. The script uses twisted justification, reworked versions of events, and constant claims of taking responsibility to keep the player complicit inside his point of view, before his lies come apart across the broken timeline (further viewing: [MinnMax interview](https://www.youtube.com/watch?v=bSK8kWoAlD0)). His cold sentences, his shrinking of Anya's pain, and the guilt he passes to Curly make the truth land as a moral slap.
- In her talk ["Unseen and Unsaid"](https://www.youtube.com/watch?v=ftU11EgP3yo), Kasurinen says she wanted every character to end at the wrong conclusion, the one you do not want them to reach.

### 5. In production
- Keep two layers in the narrative files for an unreliable narrator: `surface_claim` (what they write in the diary or say in dialogue choices) and `ground_truth` (what physical objects and dated records in the environment reveal).
- Sometimes trap the player's own options: three different ways to dodge or justify, and nothing else. The player feels the cage of denial.

### 6. Limits
If the manipulation is blatant from the first scene, the player hates the protagonist early and detaches before they can be fooled or disturbed. The writer must not seem to sympathize with the excuses or justify the crime either. By the end, the cold silence of the environment and the victims' faces must clearly condemn the lie.

### 7. Taste test
> **Ask:** Is the guilty narrator convincing enough at first to fool a player in a hurry, before the argument collapses against the physical facts?
>
> **Reject if:** the culprit plainly admits in an inner monologue to being evil and manipulative, or the arguments lack the self-defense logic guilty people use.

## 10. Break the quips into ordinary speech

**Use when:** you are cleaning a draft of polished movie comebacks and artificial perfection.

### 1. Human core
Superhero movie banter has damaged many writers' ears. A frightened kid in a dark forest throws a line polished by seven comedy writers, the danger evaporates, and the player remembers they are reading text written for applause. A joke that dies halfway, an unnecessary apology, or going back to fix a word shows that a person is talking.

### 2. In practice
- Allow **self-correction mid-sentence** in 15 to 20% of casual exchanges. The speaker starts a thought and revises it: "We saw something moving. No, not moving, it was like a still shadow, but leaning..."
- Replace polished jokes that wait for a laugh with **broken sarcasm or an odd everyday remark**. The other person may not laugh, and a second of mild, awkward silence follows.
- Read every line aloud at natural speed. If you hear yourself doing a TV commercial or a stage speech, break the rhythm.
- Leave some exchanges without a clever closer. Sometimes the talk ends on "Yeah... I don't know, let's just keep moving," and that modest fade is more honest than a polished truth at the end of every scene.

### 3. Dead vs alive
- **Dead:** "Great! Looks like the universe finally decided to throw space monsters at us before dinner. Just what I needed on my vacation!"
- **Alive:** "Okay, wait. What just came out of that radio was people, right? I mean... it's not me, my head's not messing with me? Tell me you heard that too."

### 4. In real games
- [Rock Paper Shotgun's](https://www.rockpapershotgun.com/the-joy-of-oxenfrees-natural-dialogue-system) analysis of *Oxenfree* argues that what brings the characters to life is less what they say than when they say it, along with the superfluous phrases we all use in everyday talk. The mess makes them familiar, like real school friends.
- In *Night in the Woods*, Mae and her friends get their warmth from clumsy daily chatter in a collapsing town: cold pizza, late rent, embarrassing memories. When the mystery creeps in later, it hits people the player already cares about ([Game Developer](https://www.gamedeveloper.com/design/narrativizing-night-in-the-woods)).

### 5. In production
- Make a `De-Quip Pass` a mandatory review step after every chapter. The director reads the dialogue, marks in red every line that is too clever for someone tired or scared, and replaces it with a simpler, less engineered reply.
- Do not write exaggerated stutters (`I-I-I`). They tire the eye. Show the stumble with an em dash and a natural change of thought.

### 6. Limits
Spontaneous does not mean lazy or aimless. Five minutes of chatter with no tension and no relationship building, and the average player starts skipping dialogue. Under its simplicity, every casual line must carry a thread of character, a beat in the relationship, or a quiet plant for the mystery.

### 7. Taste test
> **Ask:** Do the lines sound improvised in the moment by ordinary, nervous people, or like a writer winking at the player about how clever the replies are?
>
> **Reject if:** in a moment of real danger, the scene contains a tweet-ready sarcastic closer (a `Whedon-esque quip`) that drains the tension and turns the situation into a stale joke.

## 11. Cut every "as you know" line

**Use when:** an opening scene has to introduce a shared past or a strange world.

### 1. Human core
When one brother tells another, "As you know, since the factory burned down ten years ago and our father the engineer disappeared...", the player sees the writer behind the curtain. Nobody recites family history to family. The pleasure is being dropped among people with a past and decoding the names from context.

### 2. In practice
- Delete every line that contains "As you know," "Don't forget that we," "Remember, I've worked here for five years," or "Ever since the incident that led to..."
- Replace explanation with **live friction.** Have characters collide over the daily trace of the past: "You still keep the workshop key over the door? After what happened to Sami?"
- **Delay understanding by 3 to 5 minutes, on purpose.** The player may hear a name in the first scene and only grasp it when they see its effect in the third. This makes them curious, and it will not confuse them as long as the immediate goal is clear.
- Spread background over **three silent channels** before using dialogue: a photo turned face down on a desk, a date stamp on a ticket, a tense aside. Avoid the 60-word lecture.

### 3. Dead vs alive
- **Dead:** "As you know, friend, this Eye station is owned by a megacorp, and we escaped Sleepers depend on Stabilizer to survive!"
- **Alive:** "My hands have been shaking since this morning. Can you lend me half a dose of Stabilizer till the freight shift, or do I go sell scrap on Dock Four?"

### 4. In real games
- *Citizen Sleeper* drops you into the Eye and its everyday vocabulary with no encyclopedia. Residents mention the dock, debts, and Stabilizer as givens. Gareth Damian Martin tells [Point'n Think](https://www.pointnthink.fr/en/interview-gareth-damian-martin-2/) that they want an experience of atmosphere that surrounds the player, and not a vehicle for lessons.
- In *Outer Wilds*, the logs and messages were written for people living their own moment, never as a plot summary. Writer Kelsey Beachum stresses that the physical show-don't-tell moments, more than the text, are the biggest hook for curiosity ([Game Developer](https://www.gamedeveloper.com/business/explaining-the-value-of-show-don-t-tell-storytelling-in-i-outer-wilds-i-)).

### 5. In production
- Run an automatic search over the script files for suspicious phrases (`As you know`, `Remember when`, "for years now") and their equivalents in each language you ship.
- When `Playtesters` say "I didn't get who Sami is," do not add a paragraph. Ask whether they need to know *now*, or whether it is enough to feel the weight of the name and find his photo ten minutes later.

### 6. Limits
If every line in the first ten minutes carries three proper names and strange terms with no physical context, players feel they are sitting an exam they never studied for, and quit. Allow one unexplained term per scene, always tied to a visible object or a clear bodily need (hunger, fear, debt, a lock).

### 7. Taste test
> **Ask:** Does this line contain anything both speakers already know, said only to feed the player?
>
> **Reject if:** a character explains to a partner a fact they have shared for years. Turn it into a passing reference or an immediate clash.

## 12. Answer human panic in HR language

**Use when:** you are writing company manuals or automated messages in the middle of a psychological disaster.

### 1. Human core
Someone is suffocating, and the world replies: "We value your feedback. Please complete Form 4-B to document your injury within 48 business hours." That collision unsettles players more than a monster with fangs, because they know this sterile language from their own jobs and hate it.

### 2. In practice
- Give the company a completely separate voice: polished administrative prose, cold euphemisms ("restructuring," "cost reduction," "minor operational incident," "compliance challenge"), and no trace of regret or warmth.
- Build **collision pairs.** Beside every official document or cheerful automated message, put a short, shaky human reaction, or a pen scrawl on the same sheet.
- Keep automated messages falsely positive and polite even at the worst moment: "Friendly reminder: the cost of additional oxygen has been deducted from your monthly pay. Have a productive shift!"
- Stay short. 25 to 40 words of bureaucratic chill beside a 5-word cry for help hit harder than two pages of heavy satire.

### 3. Dead vs alive
- **Dead:** "We are an evil corporation that does not care about employee lives, and we will let you die in space because money matters more!"
- **Alive:** automated notice: "Quality alert: cargo crew productivity fell 14% following the operational incident. Please sign the safety acknowledgment before water rations are released. We are proud to have you as part of our family!" Scrawled below it in a shaking hand: "Salem's dead. Where's he sign?"

### 4. In real games
- In *Mouthwashing*, the Pony Express company meets the crew of a stricken ship with silly motivational posters, cold psychological evaluations, layoff notices, and pay deductions while the ship falls apart around them (further viewing: [MinnMax interview](https://www.youtube.com/watch?v=bSK8kWoAlD0)).
- *Citizen Sleeper* uses the language of contracts, mounting debt, and precarious `Gig Work` to turn bureaucratic anxiety into a tension the player lives through with every cycle of dice ([Game Developer](https://www.gamedeveloper.com/business/how-citizen-sleeper-was-inspired-by-tabletop-rpgs-and-gig-work)).

### 5. In production
- Separate the two registers in the localization sheet: `register_tier="CORP_MSA"` for company messages, posters, and manuals (`MSA` is Modern Standard Arabic, the formal written register), and `register_tier="VOICE_WARM"` for crew dialogue and scrawls.
- In the Godot UI, give system messages a cold geometric font in a sterile color (white or pale blue), and human text a warm or slanted one. The clash then shows in type and language together, with no extra engineering.

### 6. Limits
If every message is a joke about evil capitalist corporations, the player gets bored and feels they are scrolling the same satirical post. Bureaucratic coldness works when it is **realistic and entirely possible**, like an email that could reach you on Monday morning.

### 7. Taste test
> **Ask:** Is the company message polite and realistic enough to give a familiar chill, or is it a caricature of a villain confessing?
>
> **Reject if:** the company uses words that expose its malice ("We do not care about your lives, weaklings") in place of cold administrative euphemism ("optimizing human resource efficiency"). Rewrite it.

## 13. Pay off small choices days later

**Use when:** you want day-one decisions to come back as casual remarks in later chapters.

### 1. Human core
Players bond with a character on day four, when she jokes about something trivial they admitted on day one, and they realize she was listening. Memory turns separate scenes into a relationship, so betrayal or loss in the last chapters has something to break.

### 2. In practice
- Skip the giant branching tree. Plant only **8 to 12 small variables** (`Memory Seeds`) in the whole game: a name you gave something, a small lie, a preferred drink, a silent reaction, an object you took.
- Harvest each seed at least **two chapters or two days** later, never 30 seconds later. Use a passing line of 6 to 12 words inside a completely new scene. The delay hides the machinery.
- Vary the `Callback`:
  - **Warm:** a shared joke that eases tension. "Don't worry, we won't name this one 'Jinx Tower' too."
  - **Painful or accusing:** a reminder of an early lie once the truth is out. "But that day you swore you never went in the office..."
- Always write a coherent default line for players who never did the original action.

### 3. Dead vs alive
- **Dead:** a huge popup, `[Khalid will remember that!]`. Khalid then never mentions it again, or recites it word for word in the next scene.
- **Alive:** on day one she asked why you ran to the island, and you chose "Just needed some quiet." On day four the alarm is howling and a red light is flashing in the corridor. She lets out a broken laugh: "Remember coming out here for the quiet? ...Nailed it."

### 4. In real games
- *Firewatch* remembers what you chose and told, from your dog's name to what you said to Delilah about your wife Julia, and returns to it days later in a warm or reproachful tone. According to the [Firewatch GDC Talk](https://www.youtube.com/watch?v=wj-2vbiyHnI), whatever must carry over from day to day is stored as facts on a blackboard, and the conditions of each line read it before the line is chosen.
- *Night in the Woods* used `Yarn Spinner` to store dozens of small details from Mae's daily rounds and recall them on later nights. The [Secret Lab Blog](https://secretlab.games/blog/2017/11/14/how-night-in-the-woods-uses-yarn-spinner) explains that almost all the game's logic runs through Yarn Spinner, including whether a character is present in a given day's scene.

### 5. In production
Create a small `narrative_memory.gd` with one dictionary, `flags: Dictionary`, saved with `SaveData`. Hold writers to a balanced sheet: every variable written in chapter one or two gets its payoff in chapter three or four recorded beside it right away (`written_in` / `paid_off_in`).

### 6. Limits
Recall every trivial detail in every line and the character sounds like someone reading from an SQL database. Keep loud notifications ("Laila will remember this!") out of psychological mysteries. The callback works because nobody announced it.

### 7. Taste test
> **Ask:** Does the second half of the game have at least three casual moments where a character brings up something small the player said or did hours earlier?
>
> **Reject if:** characters' memories reset completely between scenes or after every night. Plant working memory seeds.

## 14. Let the player's gaze trigger the comment

**Use when:** you are designing companion remarks about objects the player examines.

### 1. Human core
In an exploration game, the camera is the player's silent voice. Someone who stares for three seconds at a child's toy in the mud is telling the game they noticed it. Constant silence feels fake. A companion who shouts "Look! We should check the toy for a key!" turns curiosity into a guided tour. Comment on what they noticed and ask nothing of them.

### 2. In practice
- Require **a real attention threshold.** The object must sit near the camera center (`dot product > 0.92`), at close range, for **1.0 to 1.8 seconds** without a break, so a fast mouse sweep triggers nothing.
- Keep **curiosity remarks** (optional, revealing character or a small piece of the past) strictly apart from **puzzle hints.** The companion is not a talking `Hint` button.
- Set a `Cooldown` of at least **25 to 40 seconds** between optional remarks. Main dialogue has absolute priority, so a trivial bark never cuts into an emotional conversation.
- Write the remark as an **incomplete reaction** of 4 to 10 words that invites thought or an optional reply.

### 3. Dead vs alive
- **Dead:** the moment the player enters the room, the companion shouts: "Look at that crooked painting on the right wall! Maybe there's a hidden safe behind it, let's check it now!"
- **Alive:** the player stops on their own and stares for a second and a half at a wall clock that stopped at ten past three. Companion, quietly: "Same clock as the manager's office... same minute, too."

### 4. In real games
- *Firewatch* ties the option to report by radio to Henry looking at optional details in the forest, such as a turtle, fireworks, or old notes in supply caches. The conversation starts only when you decide to share something with Delilah. The [Firewatch GDC Talk](https://www.youtube.com/watch?v=wj-2vbiyHnI) uses the turtle to explain it: what you target with your gaze fires an event that the dialogue system picks up when you start seeing the object or turn away.
- In *What Remains of Edith Finch*, narration written physically into the rooms responds to Edith's looks and her movement through each person's clutter, so the place seems to whisper its owners' secrets ([Vice](https://www.vice.com/en/article/what-remains-of-edith-finch-perfectly-illustrates-gamings-storytelling-power/)).

### 5. In production
- In Godot 4, add a small `LookTrigger` component (`Area3D`, or `VisibleOnScreenNotifier3D` plus a `RayCast3D` check from the camera center) with `dwell_time = 1.3`, `one_shot = true`, and a `bark_id`.
- When it fires, check `DialogueBus.is_busy()` and the global cooldown before showing anything. If dialogue is busy, drop the remark silently. Do not queue it, or it will play after the player has walked away.

### 6. Limits
A remark on every chair and table turns the companion into a sports commentator and kills the dread in the silence. Pick 3 to 5 objects per large area that shed light on a character or the mystery. Let the rest of the place speak visually.

### 7. Taste test
> **Ask:** Does the remark wait for the player's voluntary gaze, and add something human or uneasy without spoiling the discovery with directions?
>
> **Reject if:** it turns the companion into a quest guide who says what to do before the player tries alone, or fires on a quick random glance.

## 15. Direct text speed like an actor's delivery

**Use when:** you are setting typing speed, pauses, and letter shake in text-only dialogue.

### 1. Human core
Without voice acting, the text box is both stage and loudspeaker. Typing speed is the speaker's breathing. A 0.6-second stop before a word is a gasp or comic timing. If everything prints at 40 characters per second from start to finish, the characters sound like a receipt printer.

### 2. In practice
- Define **four typing speeds** in the script:
  - **Normal:** 35 to 42 characters per second.
  - **Rush or panic:** 60 to 75, with the long pauses removed.
  - **Hesitation or a frightening whisper:** 12 to 18, on the pivotal words only.
  - **`Instant Slam`:** one whole word at once (`0ms`) after 0.8 seconds of silence, for a shock or a scream.
- Add automatic micro-pauses at punctuation: **180ms** at a comma, **420ms** at a period or question mark, **550ms** between the dots of an ellipsis (`...`).
- Use motion effects (`shake`, `wave`, `jitter`) **sparingly**, on one to three words at the decisive moment. A whole shaking paragraph blinds the eye and wastes the effect.
- Arabic letters join inside a word, and a per-letter effect pulls them apart into broken shapes. Shake the **whole word or connected block**, through a shader or a `RichTextEffect` that keeps diacritics and ligatures together.

### 3. Dead vs alive
- **Dead:** constant speed, no pause, no tone: "I heard someone calling me from behind the locked door, but I know that I am alone in this house."
- **Alive:** "Someone called me from behind the door.`[wait=0.6]` Problem is?`[wait=0.5]` `[speed=0.4]`The house is empty...`[wait=0.7]` And it's locked `[shake=2]`from the outside.`[/shake]`"

### 4. In real games
- *Night in the Woods* used `Yarn Spinner` for fine control of word timing, comic pauses, and bubbles that shake and stretch when someone shouts. You seem to hear Mae's tone and Gregg's laugh with nothing recorded ([Secret Lab Blog](https://secretlab.games/blog/2017/11/14/how-night-in-the-woods-uses-yarn-spinner)).
- In *Mouthwashing*, broken typing rhythm, changes in text size, and cold stops among screens of static make the reader hold their breath for the next word (further viewing: [MinnMax interview](https://www.youtube.com/watch?v=bSK8kWoAlD0)).

### 5. In production
- In Godot 4, use `RichTextLabel` with a custom tag parser that handles the tags above, or shorter forms (`[p=0.5]`, `[spd=0.4]`, `[slam]`), as `visible_characters` advances in `_process`.
- Always let one click skip the typing and show the full line. The exception is a rare shock that blocks input for 0.4 seconds only. Respect a "no shake" switch in the accessibility settings.

### 6. Limits
A whole paragraph at 10 characters per second is torture, and the player will hammer the space bar. Slow speed and shake are spices. More than twice in one scene and they stop working and tire the reader, especially in Arabic.

### 7. Taste test
> **Ask:** Do speed and pauses change to show hesitation, rush, or shock in the scene's most important line, while Arabic text stays joined and easy to read?
>
> **Reject if:** the biggest shock and "good morning" print at the same mechanical speed, or the shake effect breaks Arabic letters apart.

## 16. Make ancient logs tease each other

**Use when:** you are writing lost letters or records of a dead civilization for the player to read.

### 1. Human core
Most players close ancient logs within seconds because writers carve the past in solemn stone: "In the third year of the Age of Ash, we raised this great edifice to glorify the eternal light..." Real people joked over coffee, got sums wrong, and worried about their children. Players who find that warmth on a wall go looking for the next one.

### 2. In practice
- Replace the formal monologue with **a two-person exchange or a cheeky margin note.** Someone writes something serious and a colleague answers below: "Update: the experiment worked. Second update, from Reem: it worked because I was holding the wire with my bare hand. You're welcome."
- Give each text **one small human moment and one puzzle thread.** About 60% carries the relationship or the humor, and 40% plants the scientific or spatial fact the player needs.
- Keep a wall to **3 to 5 short alternating lines**, 60 words at most in total.
- Let time do the work. A light joke by someone optimistic minutes before the disaster hurts more than "Woe to us, destruction has come!"

### 3. Dead vs alive
- **Dead:** "Ancient Log #47: We, children of the stars, built this grand observatory to fathom the depths of the cosmos, yet fate proved mightier than our ambition."
- **Alive:** Mazen: "The numbers finally add up! If the probe blows up again, I'm buying you dinner for a month." / Salma: "You still owe me dinner from the South Tower." / Mazen: "That was the wind." / Salma: "Then don't open the valve before sundown. I mean it this time."

### 4. In real games
- The walls of the vanished Nomai in *Outer Wilds* hold branching conversations full of childlike scientific curiosity, gentle jokes between scientists and children, and affection. Players chase every wall, then learn of the writers' sudden fate. [Game Developer](https://www.gamedeveloper.com/business/explaining-the-value-of-show-don-t-tell-storytelling-in-i-outer-wilds-i-) reports Kelsey Beachum saying that this text was meant to be interesting even though it is not the game's first hook.
- In *What Remains of Edith Finch*, forgotten family messages in the closed rooms celebrate odd personalities and small dreams instead of sinking into forced gloom ([Game Developer](https://www.gamedeveloper.com/design/why-i-loved-quot-edith-finch-quot-)).

### 5. In production
- Give the dead or absent writers **recurring names and distinct voices**, only 3 to 5 characters across the whole game, in place of "Unknown #1" and "Scientist #4."
- Give every log a `clue_tag` field that links its hidden fact to the idea map or notebook automatically, so the player collects plot and relationships together.

### 6. Limits
Teasing in a message written during an actual death is cheap and breaks the honesty. Use humor in the logs before the disaster to build attachment, then withdraw it as the dates approach the end. The new seriousness lands harder.

### 7. Taste test
> **Ask:** Does the player smile at the author, or feel for them as a person with moods and relationships, or is this a dry museum plaque?
>
> **Reject if:** the logs use hollow epic language with no names, relationships, or small daily whims. The player will press `Esc` without reading.

## 17. Kill a joke with something wrong

**Use when:** you are balancing psychological horror with nervous humor so players do not go numb.

### 1. Human core
Unbroken gloom numbs the player within about fifteen minutes. People facing something they cannot understand rarely behave with cinematic gravity. They complain about the cold or make a brittle joke as a shield. The most frightening moment is the one where the laughing stops.

### 2. In practice
- **Work in waves, 2 parts warm to 1 part uneasy.** Build familiarity and everyday banter first, then let the strangeness in through the cracks, with no loud horror music to give it away.
- Design **the moment the joke dies.** The companion makes a light remark to break the tension and runs into something strange. The sentence snaps in the middle and a heavy silence follows.
- Root the humor in **tension and fragility.** The character jokes because they are scared and trying to convince themselves this is normal.
- Ban jokes that hint the game knows it is a game, unless metafiction is its core, as in *Inscryption*.

### 3. Dead vs alive
- **Dead:** for 3 hours every line is grim: "The darkness consumes us... death lurks in every corner... all hope is lost..."
- **Alive:** walking down a dark corridor with a nervous laugh: "I swear, if all this noise turns out to be a trapped cat, I'm suing myself for-" She stops at a wet wall. Small handprints climb it all the way to the ceiling. Then, in a dry whisper: "...Cats don't reach the ceiling, right?"

### 4. In real games
- Much of the supernatural horror in *Oxenfree* comes from its overlap with natural teenage chatter and nervous jokes. You feel tenderness for the group when radio frequencies turn their laughter into broken screams. [Rock Paper Shotgun](https://www.rockpapershotgun.com/the-joy-of-oxenfrees-natural-dialogue-system) describes the foundation: crossing talk and gaps of silence like those between real friends.
- In *Night in the Woods*, the absurd autumn banter between Mae and her friends lays emotional ground that makes the surreal horror and the town's breakdown hurt more. A [Game Studies](https://gamestudies.org/2201/articles/fiorilli/index.html) paper reads how Mae's daily routine turns a decaying town into a place the player inhabits and feels hemmed in by.

### 5. In production
- Draw a tonal temperature curve for each chapter in the design document, from `1` (warm, ordinary) to `5` (acute panic).
- If three scenes in a row stay at `4` or `5` with no human breather, insert a short rest (45 to 90 seconds) of quiet interaction or awkward humor before the next climb.
- Tie the death of the joke to an immediate cut of the background music through `AudioServer`.

### 6. Limits
A joke one second after an honest tragedy or the death of someone close murders the wound and angers the player (cheap *bathos*). Nervous humor comes before the shock, or after it has been absorbed for a long time. It never mocks the pain of the climax itself.

### 7. Taste test
> **Ask:** Is there a clear contrast between the warm or nervous moments and the silent dread, so that each brings out the other?
>
> **Reject if:** the dialogue holds one strained, gloomy tone for a full hour, or a naive joke spoils a painful climax the moment it happens.

## 18. Offer three stances, never good and evil

**Use when:** you are writing player choices and deciding how they build a relationship.

### 1. Human core
Old role-playing games reduce choices to the angel ("Yes, I'll help you!"), the villain ("No, go to hell!"), and the curious one ("Tell me more"). In a psychological mystery, players want to express how they are coping: escape into sarcasm, admit fear, or face the other person with cold doubt. When all three are legitimate, they stop calculating and pick what feels like them.

### 2. In practice
- Build each set (usually **3 options**, sometimes 2 at the climax) on defense and empathy, away from a good and evil axis:
  1. **Confront or guard:** hold back emotion, ask the hard question, keep distance.
  2. **Deflect or joke dryly:** ease the tension, mock, change the angle.
  3. **Open up:** admit fear or fault, show honest weakness.
- Make the button text **match the tone of the line that will be spoken.** Do not label a button "Disagree gently" and then have the character say "You idiot, you ruined our lives!"
- Keep option text to **3 to 8 words**, so one glance takes it in.
- Avoid "Yes / No / Maybe" except for an urgent practical question, and even then color it: "Come on, we're out of time." / "No, that's suicide." / "Give me a minute to think."

### 3. Dead vs alive
- **Dead:** `[1]` "Yes, I trust you completely." `[2]` "No, you're a liar and I hate you." `[3]` "Tell me more about the island's history."
- **Alive:** your partner has just hinted that she hid a message that arrived this morning. "You had all morning to tell me." (cold reproach) / "Let me guess, you were protecting me?" (defensive sarcasm) / "Were you scared I'd leave if I knew?" (reaching for the wound)

### 4. In real games
- In *Oxenfree*, Alex rarely chooses between right and wrong. She chooses a sarcastic, kind, or dry and distant tone, which gradually shapes her social identity and how her friends remember her at the end ([Game Developer](https://www.gamedeveloper.com/design/how-i-oxenfree-i-s-narrative-unfolds-like-a-free-flowing-conversation)).
- *Citizen Sleeper* lets the player form a stance toward their borrowed body and other people through short, loaded wording, with no naive moral split. Martin confirms to [Point'n Think](https://www.pointnthink.fr/en/interview-gareth-damian-martin-2/) that they leave the player to draw their own interpretation.

### 5. In production
- Add an optional `stance` column to the choices sheet (`guarded`, `deflect`, `open`).
- Do not branch the story at every choice. Send each option to its own immediate reply (2 or 3 sentences that absorb the player's tone), and add `+1` to a hidden relationship or tone counter (`trust`, `guardedness`) that changes how the character talks in only 4 pivotal scenes later.

### 6. Limits
If all three options lead to **the same literal line** with no acknowledgment of your tone, players soon spot the `Illusion of Choice` and stop thinking before they click. Every stance needs at least one unique immediate reply.

### 7. Taste test
> **Ask:** Could two players with different temperaments pick different answers in every scene, and both feel they are playing a real person?
>
> **Reject if:** the options are a copy of "yes / no / explain," or one is obviously the only right answer. Rewrite them as equal stances.

## 19. Slip one wrong line into small talk

**Use when:** you are writing residents of a mysterious town or harbor who should quietly disturb the player.

### 1. Human core
An old man who screams "Run before the cursed fog devours you!" belongs in a cheap funfair ghost house. A fishmonger who chats about the weather and fuel prices, drops one terrifying detail in the tone of a grocery discount, and goes back to the weather is worse. He does not notice your shock.

### 2. In practice
- **Build a sandwich: ordinary, coldly wrong, ordinary.**
  - Open with two completely natural sentences about work, weather, or making a living.
  - Insert **one sentence only** that breaks human logic or reveals a frightening secret, in the same everyday tone.
  - Close at once with a practical line ("Anyway, want a bag of ice with the fish or not?"), with no explanation and no exclamation marks.
- Play no sudden horror `Stinger` on the wrong sentence. Silence, or the same rain and gulls, makes the player read the line twice: "Wait... what did he just say?"
- Never let the character admit that it was strange. If the player asks "What do you mean?", they ignore the question or change the subject with a cold practical excuse.

### 3. Dead vs alive
- **Dead:** the mayor: "Welcome to our cursed harbor! Beware the night sea, for ancient cosmic horrors stalk lost sailors and devour their minds!"
- **Alive:** a harbor trader: "Catch has been thin this week. Dock's getting by, though. If you're out after sunset and you see your own boat waiting in the fog, try not to turn around. Anyway... you selling that now or tomorrow?"

### 4. In real games
- In *Dredge*, the mayor, the fishmonger, and the dock trader talk in a calm daily tone about loans and engine repairs, then let slip a remark about lights in the deep, mutated fish, or the previous fisherman's disappearance. One team rule, reported by [Game Developer](https://www.gamedeveloper.com/design/dredge-wasn-t-originally-going-to-be-a-narrative-game-but-then-it-became-one-of-2023-s-best), is that every text must guide the player, advance the story, or unsettle, in boxes of no more than 3 to 4 lines.
- In *Night in the Woods*, some older residents of Possum Springs talk like kind, ordinary neighbors while dark hints about sacrifices that preserve the town leak through. [Game Developer](https://www.gamedeveloper.com/design/narrativizing-night-in-the-woods) sees talking to the townspeople as the most important thing in the game.

### 5. In production
- Give every minor local a 3-stage table tied to the passing days (`day_phase 1..3`). In the first stage, 90% of their talk is ordinary and practical, with a single wrong line. In later stages the strangeness slides a little closer to the surface.
- Keep the wrong line in the data file with no change of font, color, or sound. The technique depends on not highlighting it.

### 6. Limits
If everyone in town talks this way, it gets funny. Leave half the population completely normal and worried only about earning a living, so the wrong line from the three uneasy ones breaks something familiar.

### 7. Taste test
> **Ask:** Does the wrong line make the player stop and silently reread it, without the character raising their voice or explaining the horror?
>
> **Reject if:** the stranger shouts epic warnings about "the curse and the darkness," or ends with an exaggerated evil laugh.

## 20. Replace fake depth with an object

**Use when:** you are doing the final edit and hunting for clichés and fake philosophy.

### 1. Human core
Steam players spot fake philosophy within seconds. Symmetrical lines ("The truth is not what we see, but what we fear to remember... in the end, we are all prisoners of our ghosts") fail because nobody talks like that in a cold room with no power. Depth comes from one small, specific thing: the tea glass nobody has washed since she left, or a snapped shoelace.

### 2. In practice
- Enforce a **blacklist** in every text review. Delete these patterns on sight:
  - **The cliché symmetry (`Not X, but Y`):** "Darkness is not the absence of light, but the presence of fear."
  - **Empty adjective triples:** "A heavy, desolate, suffocating silence fell over the place."
  - **Worn-out abstract metaphors:** *shattered soul, abyss of oblivion, whispers of the past, echoes of guilt, wall of silence.*
  - **Clinic terms from an ordinary person:** "I have an unprocessed trauma that keeps me from moving on."
- Apply **the law of the touchable.** Replace each abstract idea (loss, guilt, loneliness) with something in the scene that can be seen, heard, or smelled.
- Test every monologue over 40 words: could it be a quote on a sunset photo on Instagram? If yes, delete it.

### 3. Dead vs alive
- **Dead:** "Memories are merely ghosts haunting the corridors of time. We think we are escaping the past, but the past dwells without mercy in the fragments of our broken souls."
- **Alive:** "I still can't throw out the cigarettes she left on top of the fridge. The pack's empty, there's nothing in it. I get as far as the trash, and then I put it back."

### 4. In real games
- *Firewatch* avoids philosophical speeches about grief and keeps to small, painful details of Julia's illness and Henry's flight from it. [Game Developer](https://www.gamedeveloper.com/design/realism-in-games-what-makes-firewatch-feel-personal) finds its strength in realism: no supernatural puzzles, and characters who seem alive.
- Fake ornate talk and empty routine tasks drive players away, because nobody's experience seems to be behind them. See the horror community's irritation with games that simulate household chores ([Reddit / HorrorGaming Critique](https://www.reddit.com/r/HorrorGaming/comments/1ndcjdh/why_are_most_indie_horror_games_just_becoming_a/)).

### 5. In production
- Add a small check script (`anti_slop_lint.py`) that scans narrative files in every language before merging and raises a yellow flag on banned abstractions. English patterns: `echoes of`, `tapestr*`, `it's not\s+just.*it's`. Arabic patterns: `أشباح الماضي` (ghosts of the past), `شظايا` (shards), `ليس مجرد... بل` (the Arabic "not X, but Y" frame).
- Never hand final dialogue to a generic template. Start from a draft that lists "3 physical things in the room" before any line of feeling.

### 6. Limits
If a character really is a pretentious poet, a fanatical preacher, or an ancient being imitating human speech, ornate prose can work **as a deliberate flaw** that another, normal character mocks or exposes: "Talk like a person, for God's sake. I didn't get a word of that." What is forbidden is the writer believing the prose is deep.

### 7. Taste test
> **Ask:** Can the reader point to a physical object inside every important emotional confession, instead of general philosophy that would fit any game?
>
> **Reject if:** the scene contains a polished symmetry like "the truth is not X, but Y," or talk of "shards of the soul and whispers of darkness." Cut the line.

## 21. Split lines by breath, not paragraph

**Use when:** you are turning narrative text into bubbles or boxes that read at a glance.

### 1. Human core
Nobody reads a monitor or a Steam Deck the way they read a novel on the sofa. Six packed lines in a dialogue box look like a reading exam, so players skim or hammer the skip button. One or two lines per click set a rhythm that carries them through thousands of words in a session.

### 2. In practice
- Cap each bubble or box at **12 to 24 words**, one or two lines. A box that joins an action line with speech may reach 32. A line holds at most **45 to 55 characters** in Arabic and **50 to 65** in English.
- Split a compound sentence into two clicks when it carries an **emotional turn.** The first sets up, the second drops the bomb. Click 1: "He always told me that door was locked for safety." Click 2: "He never said whose."
- In long narrative columns (as in *Citizen Sleeper*), leave an empty line every **2 to 3 sentences.** The white space rests the eye and builds anticipation.
- Watch line length between languages. A neat two-line English text can become four crowded lines in Arabic if the translation uses long formal constructions, so split the beats again for the Arabic version.

### 3. Dead vs alive
- **Dead:** one block, one click: "I have tried to contact the Coast Guard three times since six in the morning, but the transmitter only picks up strange static, and I believe the storm has destroyed the main antenna on the roof, so we have no choice but to climb up and check the wires ourselves before nightfall."
- **Alive:** three clicks. "Tried the Coast Guard three times since dawn. Nothing but static." / "I think the wind took the roof antenna." / "So one of us goes up before dark."

### 4. In real games
- *Citizen Sleeper* holds about 180 thousand words without feeling heavy, because Gareth Damian Martin cuts the narration into very short paragraphs with generous white space and a theatrical rhythm ([Point'n Think](https://www.pointnthink.fr/en/interview-gareth-damian-martin-2/)).
- *Night in the Woods* used very short bubbles over the characters' heads through `Yarn Spinner`, so each click is a comic beat or a measured shock. The [Secret Lab Blog](https://secretlab.games/blog/2017/11/14/how-night-in-the-woods-uses-yarn-spinner) explains that every bubble is attached to its speaker, and that text markup adds shake and changes of size and color.

### 5. In production
- Set a strict automatic limit in the script checker: `MAX_CHARS_PER_BEAT = 110` for overhead bubbles and `160` for bottom dialogue boxes. The editor refuses to export a longer line without a `[break]` mark.
- In Godot 4, use `autowrap_mode = TextServer.AUTOWRAP_WORD_SMART` and an inner `MarginContainer` of at least `16px`.

### 6. Limits
Two words per click ("Did..." click "you..." click "hear...") is an annoying finger exercise that breaks the thought. One beat holds a complete unit of meaning, read in one breath (2 to 4 seconds).

### 7. Taste test
> **Ask:** Can the player read every dialogue box in one comfortable glance, without a wall of more than three packed lines?
>
> **Reject if:** a box stacks 4 or more lines and puts three different ideas into one click. Split it by breath.

## 22. Let conversations break off without a goodbye

**Use when:** a conversation is cut short by exploration, embarrassment, or a lost signal.

### 1. Human core
Many games seal every conversation: "Okay, thank you for this valuable information, goodbye, my friend!" People only talk like that to their bank. Real talk scatters because someone heard a noise next door or the question got too awkward. A thread left hanging keeps the last line ringing in the player's head as they walk.

### 2. In practice
- Delete mechanical closers from 70% of short conversations ("Okay, I'll go now," "Talk to you later," "Thanks for your time").
- Design **three natural ways to drop a thread:**
  1. **Distraction:** the player walks away or opens a door, and the companion stops with "...never mind, you're busy. Later," without forcing them to hear the rest.
  2. **Awkward fade:** the talk reaches a painful truth, someone says half a sentence and goes quiet, and the player walks on down the corridor.
  3. **Technical or situational cut:** storm noise, a dead radio, or a third character breaks the story before its peak.
- Sometimes **pick the thread up again** minutes later: "Anyway, before we got cut off... I was going to ask you."

### 3. Dead vs alive
- **Dead:** after a sharp argument about their missing friend: "Well, I believe we have covered everything clearly now. See you at camp later, good luck on your mission!"
- **Alive:** "You actually believe he went down that tunnel alone? ...You know what? Forget it. I'm not doing this out here." No reply option and no goodbye. She looks down and keeps walking, and all you hear is gravel under boots.

### 4. In real games
- In the *Firewatch* team's GDC talk, William Armstrong and Patrick Ewing explain how the system handles interruption. Most dialogue can be cut at any moment, and if you walk away from the teenagers in the middle of the confrontation they shout about you running off. The few chains that game state depends on cannot be interrupted ([Firewatch GDC Talk](https://www.youtube.com/watch?v=wj-2vbiyHnI)).
- In *Oxenfree*, teenagers cut each other off, and silences stretch awkwardly until someone says "so..." and moves on, as real friends do ([Rock Paper Shotgun](https://www.rockpapershotgun.com/the-joy-of-oxenfrees-natural-dialogue-system)).

### 5. In production
- Add an `ABORT_GRACEFUL` state to the dialogue runner. It triggers when the player goes beyond `interrupt_radius` or starts a higher-priority interaction (`priority > current`).
- Every long dialogue node carries an optional quick exit, `bailout_line` (3 to 6 words, such as "Okay, looks like you found something"), and a `can_resume: bool` flag, so the thread can return without a huge state tree.

### 6. Limits
If the talk drops while **handing over vital puzzle information** because the player took two steps to the right, they get stuck without knowing why. Give threads that carry key clues a wider radius, plus a guaranteed resume line on return or an entry in the notebook.

### 7. Taste test
> **Ask:** Do short conversations end at their emotional peak or a natural distraction, with no "Okay, goodbye now" glued to the tail?
>
> **Reject if:** three conversations in a row close with a stiff farewell that seals the tension like a customer service call. Cut the tail.

## 23. Give each trade one or two words

**Use when:** characters with specific jobs should sound like they do them, without complicating the text.

### 1. Human core
People talk through their job and their tools. A sailor does not say "the place where I put the fish on the boat," and a forest ranger does not say "the tool that locates the fire." A few light working words give a place its smell of engine oil and wet wood. A lecture that needs a `Codex` drives the general player away.

### 2. In practice
- **Two words per scene.** Plant only **one or two trade terms**, where the action beside them explains the meaning: "Tighten the winch before the net snaps." "Recalibrate the compass from the east tower."
- Take vocabulary from **concrete work anyone can sense:** trawl nets, the rudder, boiler pressure, the shift schedule, a transmission cable, a relief valve, the cargo log.
- Use the trade word as a **psychological metaphor.** A mechanic calls his failing relationship "a gear grinding itself with no oil." A sailor calls a suspicious calm "a sea too still before the wave."
- Do not invent empty space science ("the eighth quantum compound of the Pleiades") where a familiar earthly work word (pump, boiler, backup generator) lets the player feel the weight of iron.

### 3. Dead vs alive
- **Dead:** "The hexagonal photon reactor's dual pyrometer must be recalibrated through the synchronous cooling protocol." Or the tourist version: "The big metal thing that runs the boat is broken and we have to fix it now!"
- **Alive:** "Pump's sucking air instead of diesel. If we don't bleed the line before the narrows, we stall in the fog and paddle with our hands."

### 4. In real games
- *Dredge* makes its cosmic fishing world credible with light, everyday sea vocabulary: trawling (`Trawling`), crab pots (`Crab Pots`), the hull (`Hull`), the anchor. Players pick it up by instinct within two minutes. Its developers stress to [Game Developer](https://www.gamedeveloper.com/design/trawling-in-the-deep-how-black-salt-games-made-spooky-fishing-rpg-i-dredge-i-) that fishing should stay accessible and free of frustration.
- In *Citizen Sleeper*, the language of temporary shifts, ship scrapping, data chips, and dock work (`Dock Shifts`) gives the world a rough texture drawn from daily work and debt ([Game Developer](https://www.gamedeveloper.com/business/how-citizen-sleeper-was-inspired-by-tabletop-rpgs-and-gig-work)).

### 5. In production
- Before writing chapter one, prepare a list of no more than **15 to 20 familiar working words** for your world (`world_lexicon.md`), each with its exact everyday equivalent in every language you ship. For Arabic, avoid dictionary coinages such as مرذاذ الوقود ("fuel atomizer") when people say المضخّة (pump) or البخاخ (injector).
- Share the sheet between writer, translator, and UI designer, so dialogue and item names use the same term.

### 6. Limits
Precise jargon that proves the writer read a nautical wiki drowns the player and breaks the tension. If they stop in a moment of danger to ask what a word means, the term has failed its job. Swap it for a clearer one.

### 7. Taste test
> **Ask:** Do the characters sound as if they have worked here for years, without the player opening a glossary or a single explanation window?
>
> **Reject if:** they describe their own tools like tourists ("the broken device"), or lecture like engineers in closed technical jargon.

## 24. Hide the confession in small talk

**Use when:** you are building a harsh emotional reveal and want no theatrical speech.

### 1. Human core
Cheap films announce a confession: sad violins, a slow push-in, "Sit down, there is a terrible secret I must tell you." The player raises their guard and half the shock is gone. In life the worst things slip out with frightening calm, inside a remark about dinner or an old object.

### 2. In practice
- Use an **emotional Trojan horse.** Open with something light (cleaning a desk, making coffee, a funny memory). Keep the music and lighting ordinary and warm, with no hint of danger.
- Push the wound into a **parenthesis or a quiet afterthought**, with no raised voice: "By the way...", "Actually, that day I didn't call the ambulance for half an hour." Then let the character try to go on as if nothing happened.
- Give the player **1.5 to 2.5 seconds of silence** after the line before reply options appear, for a `Double-Take`.
- Make the options reflect real confusion ("Wait... what did you just say?", or stunned silence). Do not jump to a long moral speech.

### 3. Dead vs alive
- **Dead:** sad music swells. "Listen to me closely, my friend. The time has come to confess the terrible truth I have hidden from you all these years: I locked the door on your brother the night of the fire!"
- **Alive:** the two are quietly sorting wet boxes in the storeroom. "Remember how he was always losing his keys? I used to laugh at him for it. Even the night of the fire, when he was banging on the door and I had the key in my pocket, I stood there a whole minute thinking he was joking. Anyway, this blue one's heavy. Give me a hand."

### 4. In real games
- In *Firewatch*, the most painful moments, such as Henry failing his wife or Delilah avoiding responsibility over Ned and Brian, are smuggled into warm or sarcastic radio talk, without fake melodrama ([Game Developer](https://www.gamedeveloper.com/design/realism-in-games-what-makes-firewatch-feel-personal)).
- In *Night in the Woods*, Mae's old violent incident, her reason for leaving college, and her friends' struggles come out during ordinary night chats on rooftops or over food. [Game Developer](https://www.gamedeveloper.com/design/narrativizing-night-in-the-woods) notes that Mae dropped out of college and has long-running psychological troubles, and that dialogue is the most important thing in the game.

### 5. In production
Tag smuggled confessions in the script with `[keep_ambience_flat]`, so the sound designer does not add a revealing `Boom/Stinger`. The most you may do is lower the background slightly (`-4 dB` over two seconds) *after* the line ends, never before, so the air seems to leave the room once the meaning has landed.

### 6. Limits
Smuggle it too casually, during fast movement or loud noise, and the general player will miss it. Place it in a quiet moment with little to do, and word it sharply enough that the meaning is unambiguous once the text settles on screen.

### 7. Taste test
> **Ask:** Does the confession catch the player inside warm, natural talk, with no "I have a terrible secret" and no music giving it away?
>
> **Reject if:** the character announces that they will now confess the big truth, and dramatic violins rise before the word is spoken.

## 25. Make important words cost a resource

**Use when:** you are combining survival, dice, or time systems with dialogue choices.

### 1. Human core
In most story games kindness and curiosity are free, so players click every sympathetic and investigative option. In life, staying with a friend who is falling apart can cost you a shift and the rent. Put a tangible price on a line and the player weighs it before clicking.

### 2. In practice
- Tie **20 to 30% of pivotal dialogue options** to a resource from the core loop: `[Costs 1 high die]`, `[Takes 2 hours before sunset]`, `[Give the last fuel can]`, `[Suspicion +1]`.
- Build **trades that hurt as a person as well as in the arithmetic.** Avoid "pay 10 coins to win 50." Ask instead whether they will give the last dose of medicine to an injured worker so he tells them what he saw in the cellar, and risk collapsing tonight.
- Show the cost clearly **beside the option text**, with a small silent icon, before the click. A hidden cost feels unfair. A visible one creates moral tension.
- Repay the sacrifice with something money cannot buy: a rare confession, a later sacrifice by that character, or a secret key that changes how the story is understood.

### 3. Dead vs alive
- **Dead:** a free menu of 5 questions: `[1] What's your name? [2] What happened to the station? [3] Can you help me? [4] Where's the key? [5] Goodbye.` The player clicks from top to bottom with no tension.
- **Alive:** you have one die left tonight and your body is about to give out.
  - "Sit with her until she calms down, then ask about that night." `[Uses your last die. No Stabilizer today]`
  - "Apologize and run. The dock shift closes soon." `[Stabilizer secured. You miss the truth tonight]`

### 4. In real games
- For *Citizen Sleeper*, Gareth Damian Martin took limited daily dice and `Clocks` from tabletop games (`TTRPG`), so listening to residents and building trust competes directly with your body's need for Stabilizer and food ([Game Developer](https://www.gamedeveloper.com/business/how-citizen-sleeper-was-inspired-by-tabletop-rpgs-and-gig-work)). Sitting down to tea with a stranger becomes a moral decision because it is paid for in survival.
- Martin tells [Point'n Think](https://www.pointnthink.fr/en/interview-gareth-damian-martin-2/) that they designed the characters so the player can choose to engage with them or ignore them.

### 5. In production
- Add two optional fields to the dialogue option data: `cost: { resource: String, amount: int }` and `tooltip_consequence: String`.
- In the Godot choice UI, draw a small badge beside the button (a clock or a die) that glows in a warm warning color when the resource would reach zero. Always keep one free option, a withdrawal or a cautious reply, so the player can never hit a `Soft-Lock`.

### 6. Limits
Charge for every casual chat and players stop talking to characters. The game becomes a survival spreadsheet (`Min-Maxing`). Reserve costs for turning points and secrets, and keep ordinary human talk free.

### 7. Taste test
> **Ask:** Are there dialogue decisions where the player hesitates for three real seconds, because speaking up or staying with someone costs time, energy, or a rare resource?
>
> **Reject if:** the player can exhaust every dialogue, empathy, and investigation option in every scene with no price or trade-off.

## 26. Choose one living register of Arabic

**Use when:** you are deciding the base level of Arabic for a game before writing starts.

### 1. Human core
Arabic readers live with two languages: a formal written standard (MSA) shared by everyone, and spoken dialects that change by country. In news-anchor MSA, a terrified teenager says, in effect, "O companion, I fear we are in a most grievous predicament," and players laugh. Narrow street dialect loses readers between Morocco and the Gulf. The target is short, flexible lines that sound like a person in Riyadh, Cairo, and Rabat.

### 2. In practice
- Fix the register before the first line and treat it as law. For contemporary, intimate worlds (like *Firewatch*, *Oxenfree*, *Night in the Woods*), use either **"white dialect"** (shared colloquial with no local-only words) or **very simple spoken MSA.** Write ما أدري or لا أعرف ("I don't know"), never لستُ على دراية البتة ("I possess no knowledge whatsoever").
- Delete wooden MSA from human dialogue: إنني (a stiff "verily I"), يا إلهي العظيم ("oh my great God"), تباً لك ("a curse upon you"), حسناً إذن ("very well then"). They expose machine translation.
- Replace قمت بفتح الباب ("I performed the opening of the door") with فتحت الباب ("I opened the door").
- Test lines on **two readers from different regions**, such as Gulf and Levantine, or Egyptian and Maghrebi. If either stops at a local word, swap in a shared one such as شوف ("look") or بس ("but/only").

### 3. Dead vs alive
The English source: "Damn it! I'm so mad right now, I tore the whole cabin apart and found nothing! Are you kidding me?"
- **Dead:** تباً! أنا أشعر بالغضب الشديد الآن لأنني قمتُ بالبحث في كافة أرجاء الكوخ ("A curse! I feel severe anger now because I performed a search in all parts of the cabin").
- **Alive:** white dialect: لا تقولي... قلبت الكوخ كله فوق تحت وما لقيت ولا شي! ("Don't tell me... I turned the whole cabin upside down and found nothing!"). Living MSA: مستحيل... قلبتُ الكوخ رأساً على عقب ولم أجد شيئاً. أتمزح معي؟ (the same, ending "Are you kidding me?").

### 4. In real games
- Stiff MSA in everyday mouths (the `Diglossia` problem) drains games built on spontaneity, such as *Oxenfree*. The [Transalien](https://transalien.com/arabic-game-localization-guide/) guide describes a common approach: MSA for interface and narration, a lighter register for character dialogue.
- [Terra Localizations](https://terralocalizations.com/2024/11/20/modern-standard-arabic-video-game-localization/) calls MSA an ideal choice because it unites Arabic speakers, and warns that its formality can sound stilted in colloquial dialogue.

### 5. In production
Put a one-page `arabic_style_guide.md` in the root of the localization project. It states:
1. Which register the game uses, light living MSA or shared white dialect.
2. A list of forbidden phrases (`قمت بـ`, `تباً`, `يا صاح`, and `إطلاقاً` in casual talk).
3. 5 real before/after examples from the game's own scenes.

### 6. Limits
Heavy street slang followed by archaic MSA from the same mouth throws the player out. Pick one register for dialogue and hold it for the whole game.

### 7. Taste test
> **Ask:** Read aloud to an Arab friend, does the dialogue sound like people, or like an official documentary dub or Google Translate?
>
> **Reject if:** phrases like أنا أشعر بـ ("I feel..."), قمتُ بـ ("I performed..."), or تباً لك يا صاح ("curse you, pal") recur, or a local word appears that a third of Arab players would not understand.

## 27. Split Arabic into three register tiers

**Use when:** you are separating the Arabic of menus and official documents from everyday dialogue.

### 1. Human core
Arabic speakers switch registers all day without noticing. They read street signs, work reports, and phone apps in clean, brief MSA (the formal written standard), then turn to a colleague and speak fast, warm dialect. Copy that split. Menus and company notices gain order and coldness, and voices keep their breath. A cold formal regulation with a frightened employee's whisper beneath it creates tension on its own.

### 2. In practice
- Divide all text in the database into **three tiers** (`Register Tiers`):
  1. **`UI / System`:** 100% concise modern MSA, such as متابعة ("Continue") or المخزون ممتلئ ("Inventory full"). No dialect in buttons or technical instructions, ever.
  2. **Official documents, company reports, old records (`Diegetic Docs`):** polished administrative or literary MSA that fits the source, such as محضر اختفاء ("Missing person report").
  3. **`Spoken Dialogue & Sticky Notes`:** warm, flowing speech (widely understood "white dialect" or very light spoken MSA) that carries the haste of the moment.
- Use a deliberate leak between tiers. A cold manager always speaks close to tier two. When he collapses in the last chapter, his language breaks into tier three and the mask falls.

### 3. Dead vs alive
- **Dead:** everything frozen, so a terrified young man whispers like a notice: يُرجى الانتباه، إن الباب مغلق بإحكام شديد! ("Attention please, the door is very securely closed!"). Or everything loose, so a menu button says كمّل اللعب يا بطل! ("Keep playing, champ!").
- **Alive:**
  - UI: مهمة جديدة: فحص غرفة المولّدات ("New objective: check the generator room")
  - Wall notice: يُمنع دخول غير المصرّح لهم. أي تلف يُخصم من الراتب الشهري. ("Authorized personnel only. Damage is deducted from monthly pay.")
  - Companion: طبعاً يخصمون من الراتب... السفينة تغرق ولسه همّهم الفواتير. ("Of course they're docking pay... ship's sinking and they're still on about invoices.")

### 4. In real games
- The [Transalien](https://transalien.com/arabic-game-localization-guide/) guide describes a common **hybrid approach** to game localization: MSA for interface and narration, and a lighter, more conversational register for characters. [Translated](https://translated.com/resources/arabic-dialect-localization-choices) recommends fixing the register of each content type in advance.
- For games like *Citizen Sleeper*, *Mouthwashing*, and *Dredge*, the split gives Arabic players the contrast English players get between the station's language and people's.

### 5. In production
Add a mandatory `register_tier` column to `localization.csv` with fixed values: `UI_MSA` for tier one, `CORP_MSA` and `ARCH_MSA` for tier two, `VOICE_WARM` and `VOICE_FORMAL` for tier three. It stops a translator or agent from flattening the tone by accident, and lets you review each layer separately in minutes before the final build.

### 6. Limits
If the whole game is a poetic historical memoir or an ancient world with no contemporary dialogue, do not force dialect in to be hybrid. Grade between solemn MSA for documents and simple, tender MSA for people.

### 7. Taste test
> **Ask:** Can an Arab player tell at once, by ear and eye, the voice of the system or company from a frightened person beside them?
>
> **Reject if:** dialect leaks into settings and menus, or the stiff language of official notices leaks into two friends joking in a dark forest.

## 28. Translate Arabic irony by its effect

**Use when:** you are adapting sarcasm, hesitation, or idiom from English into Arabic.

### 1. Human core
Literal translation kills dry irony and `Understatement` first. Put "Break a leg" into Arabic word for word and you get اكسر ساقاً, an order to fracture one. `Transcreation` means finding the hurt or mockery under the English line, then writing a native Arabic line with the same sting.

### 2. In practice
- Take every ironic or idiomatic line through **three steps:**
  1. **Strip:** which feeling is being delivered? Annoyance, contempt, a veiled threat, embarrassment?
  2. **Kill:** forget the English grammar.
  3. **Rebuild:** what would an Arabic speaker say here, at the same degree of coolness or tension?
- Never translate **stock phrases** by dictionary:
  - "Tell me about it." Literal: أخبرني عن ذلك (a real request for information). Living: لا تذكّرني ("don't remind me").
  - "You've got to be kidding me." Literal: لا بد أنك تمزح معي (a calm deduction). Living: بالله عليك؟ ("oh, come on").
  - "Sure, whatever helps you sleep at night." Literal: أي شيء يساعدك على النوم ليلاً (insomnia advice). Living: طيب، اللي يريح ضميرك ("fine, whatever eases your conscience").
  - "Not my finest hour." Literal: ليست أفضل ساعاتي ("not the best of my hours"). Living: ما كانت أذكى حركة عملتها، عارف ("wasn't my smartest move, I know").
- Keep **the same temperature.** Do not turn quiet sarcasm into a loud insult, or a cold threat into a polite, limp sentence.

### 3. Dead vs alive
The English source: "Oh fantastic, the bridge is out. Really living the dream out here."
- **Dead:** أوه رائع، الجسر خارج الخدمة. أعيش الحلم حقاً هنا في الخارج. (he sincerely lives a dream "in the outdoors").
- **Alive:** dialect: يا سلام، الجسر واقع كمان. والله ناقصني بس هالإجازة الحلوة. ("Oh lovely, the bridge is down too. This sweet vacation is all I needed.") Or living MSA: ممتاز، الجسر مقطوع أيضاً. يا لها من إجازة مثالية فعلاً. ("Excellent, the bridge is cut too. What a perfect vacation.")

### 4. In real games
- [Translated](https://translated.com/resources/arabic-dialect-localization-choices) argues that dialects carry cultural weight, humor, and emotional resonance that formal MSA cannot replace.
- The [LocalizeDirect](https://www.localizedirect.com/posts/arabic-game-localization/) guide recommends `Culturalization` alongside correct translation. That matters most in character-driven games like *Firewatch*, *Oxenfree*, and *Night in the Woods*.

### 5. In production
- Add a `tone_and_intent` column for the original writer to fill in ("cold sarcasm, exhausted and not angry," "idiom, means he is lying"). Without it, translators guess and retreat to the safe literal version.
- Review the Arabic without looking at the English column first. A sentence that makes the reviewer pause is probably a hidden literal translation.

### 6. Limits
Transcreation must not **change who the speaker is or falsify puzzle facts.** Do not give a scared astronaut an Egyptian folk joke or an old proverb to be cute. Do not swap wordplay that hides a clue (a name, a color) for a general phrase that loses it.

### 7. Taste test
> **Ask:** If an Arab player reads the line alone, not knowing the game is foreign, is it impossible to guess that it came from English?
>
> **Reject if:** you can see the English sentence behind the Arabic words, as in أخبرني عن ذلك ("tell me about it"), أعيش الحلم ("living the dream"), or في نهاية اليوم ("at the end of the day").

## 29. Size Arabic lines for timed bubbles

**Use when:** you are setting up Arabic dialogue UI, fast bubbles, or lines that mix in numbers.

### 1. Human core
Arabic runs right to left, its letters join inside words, and many differ only by their dots. Good dialogue dies if a bubble breaks the letters apart, clips an edge, or puts punctuation on the wrong side (`!أين المفتاح` for `أين المفتاح!`, "Where's the key!"). Arabic also needs slightly larger, clearer type than Latin.

### 2. In practice
- **Font and size:**
  - Never go below **18 to 20px** (at 1080p) for bubbles and dialogue. At 12 to 14px the dots blur.
  - Use a modern Arabic screen font (`Cairo`, `IBM Plex Sans Arabic`, `Readex Pro`, `Tajawal`) with a `Line Height` of at least **1.45 to 1.6**, so low dots do not collide with the next line.
- **Timed lines:** keep an option to **3 to 6 words** and at most **32 to 38 characters.** Hold the bubble **+15% to +20%** longer than in English, and never below `max(3.5, char_count * 0.085)` seconds.
- **Mixed direction (`BiDi`):** when a line contains numbers or Latin text (`القطاع B-4`, "Sector B-4", or `تردد 104.5`, "frequency 104.5"), use the standard control characters (`RLM \u200F` and `LRI/PDI`). The question mark (`؟`) and period must stay at the far **left**, where an Arabic line ends.
- **`RTL Mirroring`:** flip the portrait, sequence arrows, and bubble tail. Never flip audio timelines, compass icons, or maps of the physical world.

### 3. Dead vs alive
- **Dead:** a bubble at `13px`, on screen for 3 seconds: `?هل تعتقد أنه يجب علينا الذهاب إلى القطاع 4-B للتحقق من مصدر الإشارة الغريبة الآن` ("Do you think that we should go to Sector 4-B to verify the source of the signal now"). The Latin question mark sits on the right, and the line vanishes before anyone finishes it. Or, with no `Text Shaping`, "signal" appears reversed in loose letters: `ة ر ا ش إ ل ا`.
- **Alive:** `20px`, line height `1.5`, an Arabic question mark on the left, five words, on screen for `4.8` seconds: ننزل القطاع ‎B-4 نشوف الإشارة؟ ("Go down to B-4, check the signal?")

### 4. In real games
The [LocalizeDirect](https://www.localizedirect.com/posts/arabic-game-localization/) and [Transalien](https://transalien.com/arabic-game-localization-guide/) guides stress three technical pillars: correct letter joining (`Contextual Shaping`), `BiDi` handling for mixed numbers and terms, and larger UI margins and font sizes to avoid overlap and clipping. Fast bubbles (*Oxenfree*), text built into the space (*What Remains of Edith Finch*), and dense narrative UI (*Citizen Sleeper*) raise the stakes.

### 5. In production
- In Godot 4, confirm the project uses `TextServerAdvanced` (the built-in default). Set `layout_direction = Control.LAYOUT_DIRECTION_RTL` and `text_direction = Control.TEXT_DIRECTION_RTL` on dialogue containers and every `RichTextLabel`.
- Before approving any font or UI, test an `Arabic Torture String` in the narrowest bubble: number, Latin symbol, exclamation mark, ellipsis, and light diacritics in one line.

### 6. Limits
Full vowel marks on every letter (`اَلْبَابُ الْمُغْلَقُ`, "the closed door") clutter a modern UI and slow scanning. Mark only words that are ambiguous without them: قَتَل / قُتِل ("he killed" / "he was killed"), مِن / مَن ("from" / "who").

### 7. Taste test
> **Ask:** Can every timed bubble, and every line with a number or punctuation, be read right to left before it disappears, with nothing clipped or flipped?
>
> **Reject if:** a period or question mark sits on the right of an Arabic line, letters come apart, or a choice bubble vanishes before an average Arabic reader has finished 80% of it.

## 30. Separate Arabic voices by rhythm, never dialect

**Use when:** you are building a varied Arabic-speaking cast and want no lazy dialect caricature.

### 1. Human core
The lazy way to separate four Arabic characters is dialect: the funny one Egyptian, the harsh one Levantine, the rich one Gulf, the wise one classical. The trapped crew then sounds like a comic Ramadan commercial. Build voices from sentence structure, pauses, thinking vocabulary, and degree of caution, inside one register that fits the world.

### 2. In practice
- Give each character an Arabic **grammar and rhythm signature** with no link to geography:
  - **Tense or panicked:** sentences broken by an em dash or `...`, repeated denials, questions in a chain. لا لا، استنّى شوي... مو كذا قصدي ("No no, wait... that's not what I meant").
  - **Bureaucratic or manipulative:** longer sentences, passive voice, cold euphemism. تمّ التعامل مع الموضوع ("The matter has been handled").
  - **Firm and exhausted:** clipped imperatives and dry statements. الباب مقفول. جيب العتلة. ("Door's locked. Get the crowbar.")
  - **Theatrical and mysterious (like `Leshy`):** slow, polished, slightly warm MSA whose excess courtesy hides loneliness or danger. تفضّل بالجلوس... الليل طويل ("Do sit down... the night is long").
- Keep **one linguistic geography** for characters from the same town or crew, unless someone's different origin is a justified part of the story.
- Measure it: average words per sentence, share of questions, and pause marks should differ clearly between the four.

### 3. Dead vs alive
- **Dead:** the clown in fake Egyptian: ما تيجي نشوف المصيبة دي! ("C'mon, let's see this disaster!"). The captain in stock Gulf: والله يا الربع الوضع ما يطمن أبد! ("By God, fellas, this don't look good!"). The mystic in cartoon classical: أيها الفانون! ("O mortals!").
- **Alive:** one register, three minds.
  - Firm: الضوء طفى في الدور الثاني. نطلع الحين. ("Light's out on the second floor. We go up now.")
  - Guilty manipulator: خلّينا ما نستعجل. الأعطال الكهربائية تصير دايماً في السفن القديمة. ("Let's not rush. Electrical faults always happen on old ships.")
  - Anxious and honest: بس... مو نفس العطل اللي صار قبل ما يختفي المهندس؟ ("But... isn't that the same fault as before the engineer disappeared?")

### 4. In real games
- The crew in *Mouthwashing* all use the same English with no caricature accents. Rhythm and structure separate Jimmy's twisted justification, Daisuke's eager innocence, Swansea's dry bitterness, and Anya's muffled fear (further viewing: [MinnMax interview](https://www.youtube.com/watch?v=bSK8kWoAlD0)).
- In *Inscryption*, the calm, theatrical tone of `Leshy`, obsessed with atmosphere, has an authority and sadness far from `P03`'s cold technical sarcasm ([Uppercut Critique](https://uppercutcrit.com/inscryption-winning-isnt-everything/)).
- For the trade-off between MSA and dialects, see [Translated](https://translated.com/resources/arabic-dialect-localization-choices) and [Terra Localizations](https://terralocalizations.com/2024/11/20/modern-standard-arabic-video-game-localization/).

### 5. In production
In `arabic_voice_sheet.md`, give each character four mandatory fields in place of "dialect": `average_sentence_words`, `syntax_habit` (such as "prefers the passive and long, justified sentences"), `punctuation_signature` (em dashes and `...`, or dry, sharp periods), and `lexical_field` (practical, administrative, or quietly poetic).

### 6. Limits
In a multinational Arab city, or a port where sailors from several Arab countries meet, light dialect coloring written by a native speaker adds realism. Never use dialect as a cartoon label that equates one accent with stupidity, comedy, or evil.

### 7. Taste test
> **Ask:** If the four characters share one close Arabic register and their names are hidden, can you still tell them apart by rhythm and way of thinking?
>
> **Reject if:** a dialect is used only for laughs or to stereotype a clown or villain, or everyone's sentences are built the same way, in MSA and dialect alike.
