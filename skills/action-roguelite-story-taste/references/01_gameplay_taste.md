# Action roguelite with story: gameplay

30 entries. Read the index, then only the entries you need.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Freeze a few frames on every solid hit](#01-freeze-a-few-frames-on-every-solid-hit) | Hits seem to pass through air and subtract numbers without any weight. |
| 02 | [Split every attack into three readable phases](#02-split-every-attack-into-three-readable-phases) | You are designing enemy or boss attacks and every death has to feel fair. |
| 03 | [Open cancel windows only after the strike](#03-open-cancel-windows-only-after-the-strike) | Movement feels locked in animations, or combat has turned into spam without commitment. |
| 04 | [Forgive input that is a few frames off](#04-forgive-input-that-is-a-few-frames-off) | You are tuning platforming and dash controls so the response matches what the fingers meant. |
| 05 | [Make the parry pay for the attack](#05-make-the-parry-pay-for-the-attack) | You want a parry system that rewards nerve and builds a rising combat rhythm. |
| 06 | [Pay for healing and spells from one pool](#06-pay-for-healing-and-spells-from-one-pool) | You are designing how mana, soul or charge connects attacking to staying alive. |
| 07 | [Let the weapon keep the player airborne](#07-let-the-weapon-keep-the-player-airborne) | You want to close the gap between fighting enemies and crossing obstacles. |
| 08 | [Get the player back in under a second](#08-get-the-player-back-in-under-a-second) | You are building the death and retry loop for harsh rooms or one-hit-kill challenges. |
| 09 | [Make upgrades change verbs before numbers](#09-make-upgrades-change-verbs-before-numbers) | You are designing boons, upgrades and gear for roguelite runs. |
| 10 | [Design each combat room as a small puzzle](#10-design-each-combat-room-as-a-small-puzzle) | You are placing enemies and obstacles in a fast combat or stealth room. |
| 11 | [Decide what touching an enemy costs](#11-decide-what-touching-an-enemy-costs) | You are deciding whether an enemy's body hurts the player or only its attacks do. |
| 12 | [Let sound keep time for the fight](#12-let-sound-keep-time-for-the-fight) | You are tying music and effects to dashing, killing and rising danger. |
| 13 | [Define each weapon by what it forbids](#13-define-each-weapon-by-what-it-forbids) | Your weapons differ in numbers but feel the same in the hand. |
| 14 | [Let the player use the room as a weapon](#14-let-the-player-use-the-room-as-a-weapon) | You are placing walls, spikes and pits and want them to serve the player too. |
| 15 | [Gate the map with abilities, not colored keys](#15-gate-the-map-with-abilities-not-colored-keys) | You are planning a metroidvania map and want returning to old areas to be a pleasure. |
| 16 | [Make the boss examine what the area taught](#16-make-the-boss-examine-what-the-area-taught) | You are building boss phases and tying them to skills the player has learned. |
| 17 | [Keep slow motion short and deflections deadly](#17-keep-slow-motion-short-and-deflections-deadly) | You are building time slow or bullet deflection and want to keep the tension. |
| 18 | [Let players sign for extra danger](#18-let-players-sign-for-extra-danger) | You are adding challenge rooms, cursed chests or optional difficulty contracts. |
| 19 | [Gate secrets with knowledge the player earns](#19-gate-secrets-with-knowledge-the-player-earns) | You are hiding secrets or mechanics that open through understanding instead of equipment. |
| 20 | [Protect the dash early, expose it afterward](#20-protect-the-dash-early-expose-it-afterward) | You are balancing a dash or dodge roll against constant mashing. |
| 21 | [Schedule quiet rooms between fights](#21-schedule-quiet-rooms-between-fights) | You are ordering combat rooms and quiet stops within a run or an area. |
| 22 | [Make enemy bodies answer every hit](#22-make-enemy-bodies-answer-every-hit) | Enemies feel like health sponges that your weapons never move. |
| 23 | [End some chapters with a chase](#23-end-some-chapters-with-a-chase) | You are designing a climax that tests movement instead of a battle of attrition. |
| 24 | [Unlock options between runs, not raw power](#24-unlock-options-between-runs-not-raw-power) | You are designing permanent upgrades between runs and want to avoid empty grinding. |
| 25 | [Let players throw what the room contains](#25-let-players-throw-what-the-room-contains) | You want objects in the room to create fast, improvised kills. |
| 26 | [Demand a different answer to unblockable attacks](#26-demand-a-different-answer-to-unblockable-attacks) | Parrying or rolling has become automatic and you want attacks that need another response. |
| 27 | [Shuffle handmade rooms instead of generating tiles](#27-shuffle-handmade-rooms-instead-of-generating-tiles) | You are designing a roguelite level generator that needs both variety and well-built rooms. |
| 28 | [Make healing a risk the player times](#28-make-healing-a-risk-the-player-times) | You are setting heal time and danger so healing does not become a free button. |
| 29 | [Reward clean streaks without requiring them](#29-reward-clean-streaks-without-requiring-them) | You are adding optional incentives for clean, aggressive play. |
| 30 | [Offer assist options without shame](#30-offer-assist-options-without-shame) | You are building assist and difficulty settings. |

## 01. Freeze a few frames on every solid hit

**Use when:** hits seem to pass through air and subtract numbers without any weight.

### 1. Human core
A health bar that drops by 15 does not convince anyone that a sword met armor. The hand expects resistance, and a very short freeze supplies it: the blade stops, so something stopped it. In a fast game it also gives the player a moment to read their position and pick the next move.

### 2. In practice
- **Scale by weight (at 60 fps):** light hits freeze for 30-50 ms (2-3 frames), heavy or critical hits for 65-100 ms (4-6 frames), killing blows and spell detonations for 110-150 ms (7-9 frames).
- **Keep input alive:** freeze the attacker's and the victim's animation, or drop `Engine.time_scale` to `0.05` instead of zero. Leave the input buffer open so a dash or jump pressed during the freeze fires as it ends.
- **Fire three signals on the same frame:** a 1-frame white flash on the enemy, a directional camera shake of 2-6 px against the direction of the hit, and aimed sparks that do not cover the enemy's silhouette.
- **Thin out multi-hits:** for fast weapons and bleed ticks, freeze only on the first and last hit, or the fight turns into a slideshow.

### 3. Dead vs alive
- **Dead:** the sword slides through the enemy at constant speed while damage numbers pop up and the camera shakes in every direction. It feels like swinging a foam bat in fog.
- **Alive:** a heavy nail strike lands. Attacker and enemy lock for exactly five frames, the camera kicks back slightly, metal tears. Then the enemy flies backward.

### 4. In real games
- *Hollow Knight* pauses briefly when the nail connects or the hero takes damage, and pushes the hero back a step. [The Hypnotizing Simplicity of Hollow Knight's Combat](https://medium.com/@roryhoeschen/the-hypnotizing-simplicity-of-hollow-knights-combat-a60f820fd433) explains how that rhythm ties hitting to positioning.
- *Nine Sols* separates the light stop on normal hits from the sharper pause when a *Talisman* is attached and detonated with stored *Qi*. [Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690) argues that the game puts mastery on the player.

### 5. In production
In Godot 4, write one central function, `HitStop.pulse(duration_sec: float, scale := 0.05)`, in its own Autoload. When requests overlap, take the longest (`max`) instead of adding them up. Set `Node.PROCESS_MODE_ALWAYS` only on the input buffer and on audio that must survive a pause. That mode ignores pause but not `Engine.time_scale`, so time the buffer in real milliseconds. Audio playback speed does not follow `Engine.time_scale` at all. In swarm fights, freeze only the `AnimationPlayer` and physics of the hero and the enemy that was hit, so particles and background keep moving.

### 6. Limits
Above 120 ms on normal hits, or on every poison tick, players assume their frame rate is dropping. Freezing the whole world in a crowded fight, with secondary hits included, also ruins the parry timing of every other enemy's attack.

### 7. Taste test
> **Ask:** With health bars and damage numbers off, can you tell a light hit from a killing blow by hand and eye alone?
>
> **Reject if:** the weapon passes through without a noticeable stop, all weapons weigh the same, or hitting three enemies at once looks like a performance drop.

## 02. Split every attack into three readable phases

**Use when:** you are designing enemy or boss attacks and every death has to feel fair.

### 1. Human core
Players accept dying. They get angry when they are hit by something they had no chance to read. An attack in three phases (anticipation, active, recovery) is a contract: the enemy announces, strikes, then stands exposed. A player who loses thinks "I saw it, I was late" and presses retry.

### 2. In practice
- **Anticipation, 250-550 ms:** exaggerate the wind-up, change the whole silhouette, and add a distinct sound or a color flash whose meaning never changes. Average visual reaction time is about 200-250 ms, so never strike faster than that without warning.
- **Active, 50-150 ms:** open the hitbox for as few frames as possible and match it exactly to the drawn arc. Fill the path with a smear frame so the strike is fast and still readable.
- **Recovery, 200-600 ms:** leave the enemy visibly off balance or with its weapon stuck, so the punish window needs no explanation.
- **Lead with sound:** play the charge sound when anticipation begins and the whoosh 80-120 ms before the active frames. Among particles, players react to sound sooner than to motion.

### 3. Dead vs alive
- **Dead:** an enemy walks up in silence, then within two frames its spear extends 30% past the drawing. No wind-up. The player is hit before knowing an attack had started.
- **Alive:** a warrior bends the back knee and draws the blade until one point of light glints on it, with a scrape of sharpened metal, for three tenths of a second. One fast cut. The blade sticks in the ground for half a second, open to a reply.

### 4. In real games
- *Hollow Knight* bosses such as the *Mantis Lords* and *Grimm* open each attack with a unique silhouette and a fixed screen position. The fight speeds up and stays predictable, as described in [The Hypnotizing Simplicity of Hollow Knight's Combat](https://medium.com/@roryhoeschen/the-hypnotizing-simplicity-of-hollow-knights-combat-a60f820fd433).
- *Nine Sols* marks its *Crimson Attacks* with a red spark and a different ring, unlike normal parryable hits. [Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690) puts the player's confidence in their ability to learn at the center of the design.

### 5. In production
In Godot 4, build each attack in an `AnimationPlayer` with three named zones or `Call Method` keys. `enter_anticipation()` starts the flash and sound, and stops the enemy turning toward the player 100 ms before release. Enable the hitbox's `CollisionShape2D` for the active frames only, then call `enter_recovery()`. In Blender or 2D art, never blend anticipation into the strike. Draw a clear hold pose at the peak of the wind-up.

### 6. Limits
A full second of anticipation with tracking until the last frame is a trap: it punishes the player who read the move early. Two attacks with one wind-up pose and different timing also make players guess.

### 7. Taste test
> **Ask:** Can a player who watches the fight muted, then listens to it with eyes closed, name the moment each attack starts and the moment its danger ends?
>
> **Reject if:** the hitbox appears before the wind-up finishes, the enemy tracks the player until the last frame, or three different attacks share one anticipation pose.

## 03. Open cancel windows only after the strike

**Use when:** movement feels locked in animations, or combat has turned into spam without commitment.

### 1. Human core
The player sees the attack coming and presses dash at the right moment, but the hero is still finishing an old swing and takes the hit. Allow cancels on every frame, though, and weapons lose their weight. Commit firmly during the strike, then open the door during recovery.

### 2. In practice
- **Give each attack three unequal windows:** anticipation can be canceled only in its first 50-80 ms, as an emergency exit. Active frames cannot be canceled. Recovery opens to dash or parry.
- **Set the delay by weapon class:** daggers and short swords open 0-1 frame after the active phase. Hammers and axes demand another 100-180 ms after impact, so the player feels the decision.
- **Reward contact:** those are the values on a hit. After a whiff, open the dash cancel 50-80 ms later, so accuracy pays and blind swinging costs.
- **Cut, do not blend:** on a cancel, jump straight to the first frame of the defensive move (`blend = 0.0`). A slow blend hides the response.

### 3. Dead vs alive
- **Dead:** the hero is stuck in a `0.7s` swing and ignores every button until the wrist finishes its last flourish. Or a huge hammer blow can be canceled mid-strike at no risk, so the heaviest button is the safest.
- **Alive:** your sword commits in the air. The moment it touches the enemy, a dash window opens and you slip behind their back in time to avoid the counter.

### 4. In real games
- *Dead Cells* lets roll, jump and shield cut the tail of most attacks, while heavy weapons leave less room to cancel. The summary of the team's talk, [The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3), says they focused hard on tight controls and on tuning the amount of challenge.
- *Hades* lets *Zagreus* flow from an attack into a *Dash-Strike* and cancel attack tails with a double dash, so moving and attacking stay connected. The author of [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) describes that fast, fun play as the story's partner in keeping the player.

### 5. In production
Declare `@export var can_cancel_defense := false` and `can_cancel_attack := false`, and key them with property tracks in each weapon's `AnimationPlayer`. Designers can then move cancel frames on the timeline without touching the state machine. Never let a cancel reset the cooldown automatically, or players will use it to break your damage per second.

### 6. Limits
If every strike can be canceled for free before its active frames, the best strategy becomes nervous tapping, and heavy weapons win at no cost. If windows are too narrow in a fast game with many enemies, players will call the controls heavy and broken.

### 7. Taste test
> **Ask:** When a player hits an enemy, sees a counter coming in the same second and presses dash or parry, does the hero do it as soon as the strike completes?
>
> **Reject if:** the game swallows a dash or parry during the attack tail and the player is hit while pressing the right button, or heavy attacks can be repeated at double rate by breaking the animation.

## 04. Forgive input that is a few frames off

**Use when:** you are tuning platforming and dash controls so the response matches what the fingers meant.

### 1. Human core
Hands run slightly early or late. Nobody wants to die over 3 pixels of ledge or a jump pressed two frames before landing. Hidden forgiveness acts on intent: the room stays as hard as it was, and the controls become trustworthy.

### 2. In practice
- **Input buffer, 100-150 ms:** when jump, attack or dash is pressed while the hero is busy or about to land, queue it for 6-9 frames at 60 FPS and run it on the first valid frame. Drop it after the limit so no late move fires.
- **Coyote time, 80-120 ms:** after the hero walks off a ledge without jumping, allow a full ground jump for another 5-7 frames.
- **Corner correction, 4-8 px:** when the edge of the head clips a ceiling corner or platform lip by a few pixels, slide the hero sideways around it so the jump continues.
- **Apex hang and asymmetric gravity:** cut gravity by 30-40% near the top of the jump (while `abs(velocity.y) < threshold`), multiply falling gravity by `1.3x–1.6x`, and clip vertical speed when the button is released.

### 3. Dead vs alive
- **Dead:** a raw `if is_on_floor() and Input.is_action_just_pressed("jump"):`. The player falls into the pit whenever they press one frame past the edge, or bumps a two-pixel lip and drops onto the spikes.
- **Alive:** the hero runs at a deadly gap and jumps 4 frames after leaving the ledge. The helmet slides 5 pixels around the ceiling corner, and the dash pressed early fires as the feet touch down.

### 4. In real games
- *Celeste* built its reputation on a whole set of these: coyote time, jump buffering, corner correction, and wall jumps that work a few pixels away from the wall. For how *Maddy Thorson* approaches the hard levels themselves, see [Video: The Level Design of Celeste](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-).
- *Hollow Knight* pairs immediate jump control, with no sliding acceleration, with disciplined terrain. It has no platforms you can pass through from below, so every surface is solid and predictable ([The Hidden Genius Behind Hollow Knight's Terrain Design](https://ludonauta.itch.io/platformer-essentials/devlog/1084669/the-hidden-genius-behind-hollow-knights-terrain-design)).

### 5. In production
In a Godot 4 `CharacterBody2D`, keep two light timers, `coyote_timer: float` and `jump_buffer_timer: float`, and subtract `delta` in `_physics_process` instead of adding `Timer` nodes. Put two upward `RayCast2D` nodes at the sides of the head. If only one hits and the center is clear, shift `global_position.x` one pixel at a time, up to your corner allowance, before the rise continues. Store every value in a `MovementConfig` `Resource` so you can tune it while playing.

### 6. Limits
A buffer above `200 ms` stores panic presses and runs them after the situation has changed, sending the hero off a cliff. Coyote time above `150 ms` looks like walking on air, and platforms stop feeling solid.

### 7. Taste test
> **Ask:** In five minutes in a medium-speed platforming room, did the player fall even once while convinced they had pressed jump in time?
>
> **Reject if:** the hero refuses a jump pressed two frames before landing or two frames after the ledge, or bounces down because 4 pixels of head touched a corner.

## 05. Make the parry pay for the attack

**Use when:** you want a parry system that rewards nerve and builds a rising combat rhythm.

### 1. Human core
Defense that only blocks damage and waits for a turn makes combat slow and timid. When a well-timed parry is the fastest route to offense, fear flips: the player stops hoping the boss will pause and starts wanting its longest combo, because every hit in it is fuel.

### 2. In practice
- **Two tiers of parry:** a perfect window of 130-180 ms (8-11 frames) cancels all damage and grants a full charge. A late window of another 80-100 ms turns the damage into recoverable internal damage, so learners are not killed outright.
- **Feed an offensive resource:** every successful parry immediately adds to something lethal (*Qi* points, a counter charge, posture break). Remove the parry cooldown on success, so chains of 4-5 hits can be parried in rhythm.
- **Make it sound like winning:** a metallic ring that rises in pitch with each consecutive parry, a high-contrast spark, and a 50-70 ms hit-stop.
- **Add a payoff move:** it spends the stored charges, cashes in the enemy's temporary damage as one large hit, and breaks its armor.

### 3. Dead vs alive
- **Dead:** a parry with a narrow `30 ms` window that prevents damage and drains stamina. Players soon learn that rolling back and poking from range is safer, and never press it again.
- **Alive:** you parry three hits, each ring higher than the last, and your charges fill. You lunge, slap an explosive talisman on the boss's chest, and its own aggression becomes the moment it collapses.

### 4. In real games
- In *Nine Sols*, parrying gives *Yi* instant *Qi* and builds internal damage, and the charges are spent by attaching and detonating the *Talisman*. Parrying drives the offense. [Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690) puts mastery on the player, and [Nine Sols Review: A No-Compromise Action-Platformer](https://indiegamesdevel.com/nine-sols-review-a-no-compromise-action-platformer-of-art-and-discipline/) describes an offensive philosophy that pushes you to face danger and read enemy patterns.
- In *Dead Cells*, a shield parry returns projectiles, stuns enemies, opens a critical opportunity, and triggers bleed or freeze depending on the shield. The talk summary says the team removed small annoyances to create more strategic encounters ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).

### 5. In production
Keep `damage_amount`, `can_be_parried` and `parry_tier` as separate fields in the attack resource. Reset the window (`parry_cooldown = 0.0`) only on `on_parry_success`. A missed parry leaves the hero exposed for 250-350 ms. Use an `AudioStreamPlayer` and add `+0.08` to `pitch_scale` for each consecutive parry within two seconds.

### 6. Limits
Without the whiff penalty, players mash the button and block everything without skill. If boss patterns are not built around a clear, readable rhythm that suits consecutive parries, the system feels random and puts people off.

### 7. Taste test
> **Ask:** Do skilled players look for attacks to parry, or run from all of them because the parry is not worth the risk?
>
> **Reject if:** testers keep running because a parry pays less than two normal hits, or fast mashing parries most attacks.

## 06. Pay for healing and spells from one pool

**Use when:** you are designing how mana, soul or charge connects attacking to staying alive.

### 1. Human core
With a mana bar that refills and potions bought at a shop, players are reckless at full health and run away when it drops. Tie both healing and spells to one resource that is earned only by hitting enemies, and one point of health becomes a real problem: do you go back in to earn a charge, and then spend it on yourself or on the blow that might end the boss?

### 2. In practice
- **Earn it only through aggression:** the pool fills by hitting or parrying enemies (for example 11% per weapon hit, so 3 hits make one charge). No passive regeneration, or you pay players to wait in a corner.
- **Charge the same price for both:** one heal and one spell cost exactly the same (for example `33%` of the vessel), so every heal gives up visible firepower.
- **Cap storage at 3 uses,** plus a small reserve through upgrades. Players keep cycling the resource instead of hoarding it for the end.
- **Signal the threshold:** the vessel pulses and plays a soft crystal tone the moment it holds enough for a heal or a spell. Nobody should have to read a number.

### 3. Dead vs alive
- **Dead:** mana that refills every second and 99 healing herbs in the bag. The player waits in a corner or eats herbs, and no risk mattered.
- **Alive:** you have two health left. Three hits on the boss fill the vessel. Within a second you choose: back off and heal, or fire the wave that ends its first phase.

### 4. In real games
- In *Hollow Knight*, hitting enemies with the nail is the main way to gather *Soul*. Each third of the vessel buys either one mask of healing (*Focus*) or a damaging spell (*Vengeful Spirit / Descending Dark*). [The Hypnotizing Simplicity of Hollow Knight's Combat](https://medium.com/@roryhoeschen/the-hypnotizing-simplicity-of-hollow-knights-combat-a60f820fd433) details the tension between greed and survival.
- In *Nine Sols*, *Yi* has a healing pipe with limited uses, but the internal damage left by partial parries keeps the player in the fight, using the *Talisman* and decisive hits to release the pressure. [Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690) describes a game that leans on player mastery rather than forgiving mechanics.

### 5. In production
Build one `SharedResourceComponent` with `current`, `max`, `action_cost` and the signal `threshold_crossed(charges_available: int)`. It feeds `HealAbility`, `SpellAbility` and the vessel UI. Connect gain to `hit_landed` on living enemies only. Corpses and furniture give nothing (barring a rare, deliberate exception), or players will heal by smashing crates.

### 6. Limits
Long exploration rooms or spike corridors without enemies strand a player with an empty vessel and critical health. Provide fair rest points or limited charging statues. If spells are much weaker than weapon hits, everyone spends the pool on healing.

### 7. Taste test
> **Ask:** Did players hesitate at the height of a fight between spending the resource on a heal and spending it on a decisive attack?
>
> **Reject if:** the pool fills by waiting in a corner, or players finish 90% of fights without offensive abilities because only healing is worth the cost (or the reverse).

## 07. Let the weapon keep the player airborne

**Use when:** you want to close the gap between fighting enemies and crossing obstacles.

### 1. Human core
There is a moment when the player finds out that the sword can also hold them above the spikes. Once a downward strike on a thorn, a head or a projectile bounces the hero up and restores the air dash, "platforming room" and "combat room" stop being separate places. An enemy's back becomes a moving platform.

### 2. In practice
- **Reset air tools on every bounce:** a successful down-strike gives an immediate, fixed upward push (for example 80-90% of a normal jump) and restores the air dash and double jump, so chains can continue without touching the ground.
- **Be generous with the hitbox:** make the down-strike hitbox 15-25% wider and longer than the hurtbox of the hero's feet. Reasonable timing should bounce, never land on the spike.
- **Apply it across the world:** metal spikes, springy mushrooms, parryable projectiles, heavy enemy armor. A sound and a metallic spark confirm that a surface bounces, even when it takes no damage.
- **Build hybrid rooms:** put flying enemies over spike pits so they are the bridge, and hide shortcuts that open only to someone who bounces off a passing enemy toward a high ledge.

### 3. Dead vs alive
- **Dead:** two separate systems. Combat rooms have a flat floor and forward swings. Platforming rooms have spikes that ignore the weapon completely.
- **Alive:** you jump over a river of spikes, bounce off an armored beetle, then off two spikes, air dash into a flying enemy, and reach a secret passage before your feet touch the ground.

### 4. In real games
- *Hollow Knight*'s *Nail Pogo* joins terrain to combat, from the *White Palace* to climbing early ledges off enemies and disrupting ground-based bosses. It relies on solid, predictable ground with deliberately designed vertical routes ([The Hidden Genius Behind Hollow Knight's Terrain Design](https://ludonauta.itch.io/platformer-essentials/devlog/1084669/the-hidden-genius-behind-hollow-knights-terrain-design)).
- *Ori and the Will of the Wisps* extends the idea with *Bash*, which grabs projectiles, enemies and lanterns to launch you in any direction and throw the danger away, as the interview [Designing the Gorgeous Metroidvania Ori and the Will of the Wisps](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-) explains.

### 5. In production
Put metal spikes, enemies and projectiles in one collision layer or group, `pogoable`. When `DownAttackHitbox` touches a member, replace the falling speed at once (`velocity.y = -pogo_impulse`), set `can_air_dash = true`, freeze for `35 ms` and play a distinct metallic ring. Never let a required bounce depend on one pixel: leave a height margin of at least 20% of the bounce.

### 6. Limits
Fifteen bounces in a row over lethal spikes on the main story path, without a nearby checkpoint, turns into frustration. Keep the harsh acrobatics for optional routes and secrets. If the player can bounce on a boss that has no anti-air move, they will stay on its head forever.

### 7. Taste test
> **Ask:** Can the player use the basic combat tool to stay in the air longer, cross a terrain obstacle, or use an enemy as a platform?
>
> **Reject if:** the player dies mid-bounce because the feet's hurtbox touched the spike before the weapon's hitbox became active, or the weapon never interacts with the terrain.

## 08. Get the player back in under a second

**Use when:** you are building the death and retry loop for harsh rooms or one-hit-kill challenges.

### 1. Human core
Dying rarely makes people quit a hard game. The dead time between dying and the next first swing does. Three seconds of a death screen, a load, then thirty seconds of empty corridor give anger time to settle. Return them in a blink with the music playing, and failure becomes a rhythm problem.

### 2. In practice
- **Cap the gap at 0.5-0.8 seconds** (`< 800 ms`) from death to full control in short rooms and hard platforming. No "Retry?" prompt, no loading screen.
- **Never cut the music:** let the track run through death and retry, with a quick low-pass filter for `300 ms` or a tape rewind sound. Silence announces failure.
- **Reset inside the scene:** put enemies, projectiles and the hero back in code instead of calling `reload_current_scene()`, which rebuilds everything and can hitch.
- **Roguelites and metroidvanias:** put the restart point right outside the boss gate, or a walk back of at most 5-8 seconds without annoying enemies. In a roguelite, death leads straight to a short story reward, then the next run in two presses.

### 3. Dead vs alive
- **Dead:** the player dies to a hard boss. "YOU DIED" fades in for 4 seconds, then a menu with 3 buttons, a loading screen, a full minute through two rooms of pests, and an unskippable dialogue scene.
- **Alive:** a killing blow lands. The tape rewinds with a short pulse in half a second, the music never stops, and you are at the room's threshold with your thumb still on the button.

### 4. In real games
- *Celeste* treats every screen as an instant checkpoint. When *Madeline* dies, a quick transition closes and reopens the screen in under a second over unbroken music, so players accept hundreds of deaths per chapter in levels the talk's announcement describes as very hard ([Video: The Level Design of Celeste](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-)).
- In *Katana ZERO*, *Justin Stander* built instant retry into the story through the drug *Chronos*: a death is a plan that did not work, rewound like a VHS tape. This protects a fast killing rhythm inspired by *Hotline Miami* ([Katana ZERO Developer Justin Stander Interview](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)).

### 5. In production
Give every room, boss and enemy in Godot 4 a `reset_encounter()` function that restores positions and health and clears projectiles (`get_tree().call_group("projectiles", "queue_free")`) in one frame. Cover the switch with a fast curtain (`0.25s`). For metroidvania bosses, store `boss_intro_seen = true` so the second attempt begins at the start signal.

### 6. Limits
If a press left over from the last attempt fires on the first frame of the new one, the hero runs straight to death. Lock input for 100-150 ms, or wait for the held button to be released. Also hold for `250 ms` at the moment of death, or the player never sees what killed them.

### 7. Taste test
> **Ask:** Time it with a stopwatch, from death to the first swing or jump. Is it under one second in retry rooms, or free of repeated dialogue and walking at bosses?
>
> **Reject if:** the player waits more than 3 seconds on repeated death and loading screens, or sits through the same boss dialogue and corridor on every attempt.

## 09. Make upgrades change verbs before numbers

**Use when:** you are designing boons, upgrades and gear for roguelite runs.

### 1. Human core
Nobody stays up until three in the morning to take damage from 100 to 115. They stay for two upgrades combining into something that did not exist two minutes ago, and they tell a friend: "My dash throws lightning that bounces off the traps." Nobody tells a friend about +10%.

### 2. In practice
- **Verb before number:** at least 70% of upgrades must change how the weapon, the movement or the enemy behaves (ricochet, pull, delayed blast, swapped status, a new critical condition).
- **Cross the statuses:** design 4 to 6 distinct effects (bleed, shock, weaken, freeze, burn), then write explicit multipliers between them. Hitting an enemy that is bleeding and weakened causes an explosion. Burning an oiled enemy doubles critical damage.
- **Rare duo upgrades:** owning powers from two families unlocks a top-tier upgrade that merges their behavior, so players plan rooms and doors instead of clicking at random.
- **Show it in icon and color:** each family has its own look (yellow lightning, blue frost, green poison), so players see their build going off on screen.

### 3. Dead vs alive
- **Dead:** after a hard room, three cards: "+8% sword damage," "+10% max health," "+6% move speed." Run twenty-five plays exactly like run one.
- **Alive:** you pick a dash that sends out a shockwave and slams enemies into walls. Next, a boon that drops lightning whenever an enemy hits a wall. Then a duo boon that makes the lightning spread weaken. You are now playing electric bumper cars.

### 4. In real games
- *Hades* does this with *Duo Boons* and *Privileged Status*, which gives a large bonus for combining two different curses, so the same weapon changes identity between attempts. A run opens with a boon from a god who talks to you about your situation, which teaches you that listening pays, as [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) notes.
- *Dead Cells* uses affixes such as +80% damage against poisoned targets or spreading flammable oil, which push the player to match four weapons and skills as one machine. The talk summary describes runs that end in death and restart quickly, so trying a new combination is cheap ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).

### 5. In production
In Godot 4, make each upgrade a `ModifierResource` built on event hooks (`on_attack_start`, `on_hit_landed`, `on_dash`, `on_status_applied`, `on_enemy_wall_slam`) instead of a dictionary of numbers (`stats["dmg"] += 0.1`). Keep status crossings in one small grid (5×5 for five statuses) read by a single function, `StatusSystem.evaluate_combos(target)`. Dozens of synergies then fit in little code.

### 6. Limits
When one press clears the screen and kills the boss, the fight is gone. Cap chained effects with an internal cooldown of `0.15s`. Keep each card's effect to one sharp line, without stacked terms.

### 7. Taste test
> **Ask:** Put clips of two runs with the same base weapon side by side. Are the look of the fight, the player's movement and their priorities radically different?
>
> **Reject if:** the player presses the same buttons in the same rhythm every run, and a strong build differs from a weak one only in how fast the health bar drops.

## 10. Design each combat room as a small puzzle

**Use when:** you are placing enemies and obstacles in a fast combat or stealth room.

### 1. Human core
Four identical enemies in an empty rectangle are a chore. A good room works like a small chessboard: each enemy presses from a different angle, and doors, cover and height make you choose whom to kill first and where to enter. The player makes a plan in about three seconds, then improvises when it breaks.

### 2. In practice
- **Combine three roles, never random enemies:** a close chaser who forces you to move, a distant sniper or caster who stops you from standing still, and a heavy guard or area controller who divides the space.
- **Allow 1.5 to 3 seconds to read the board:** on entry, let the camera or line of sight show enemies and obstacles before the chaos, so the opening move is a decision.
- **Measure the arena in hero moves:** set widths and gaps as multiples of the dash (two pillars `1.5x` a dash apart, two platforms one jump apart in height), so all cover is usable.
- **Escalate waves by count:** mark the next spawn points on the floor `1.0s` before they appear, and keep at most 4-6 active threats on screen.

### 3. Dead vs alive
- **Dead:** an empty square room spawns 8 enemies of the same type around the hero on entry. You back into a corner and repeat one attack until they die.
- **Alive:** a floor split by a glass partition and a staircase. A rifleman watches the lower corridor, a shield guard blocks the stairs, a fast swordsman circles above. You throw a bottle through the glass to stun the rifleman, vault the shield, and reach the swordsman before he comes down. Six seconds.

### 4. In real games
- Every room in *Katana ZERO* is a timing puzzle. Kickable doors, elevators, glass, patrols and camera positions set a sequence measured in fractions of a second, with more than one clean solution. *Justin Stander* says the game's central structure was inspired by *Hotline Miami* ([Katana ZERO Developer Justin Stander Interview](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)).
- *Hades* builds rooms in *Tartarus*, *Asphodel* and *Elysium* from lava pits, breakable pillars and arrow traps, and mixes slow-projectile enemies with fast chargers, so priorities keep shifting. The author of [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) sees these quick fights blending with the story to keep the player.

### 5. In production
While greyboxing, write a one-line intent card for each room in a scene comment, such as "force the player to remove the upper sniper by jumping over the heavy shield." Before placing any enemy or pillar, run the room with the hero alone for a minute and confirm at least two routes in and out, to avoid corner traps.

### 6. Limits
Too many enemy types and obstacles in a tiny room make a soup of projectiles with no safe angle. In a roguelite with varied builds, a room with one strict solution makes certain weapons feel unfair.

### 7. Taste test
> **Ask:** Can the designer say in one sentence why each enemy and pillar stands where it does, and must the player choose a first target within two seconds?
>
> **Reject if:** you delete the obstacles or shuffle the enemies at random and the way the player fights does not change at all.

## 11. Decide what touching an enemy costs

**Use when:** you are deciding whether an enemy's body hurts the player or only its attacks do.

### 1. Human core
Contact damage decides where the player dares to stand. Many developers leave it on out of a habit inherited from the eighties, then wonder why nobody uses the close-range parry they built. Choose on purpose, either way, and the player learns the rules in the first minute.

### 2. In practice
- **Parry and close-range games: turn it off.** If combat depends on parrying, dashing through enemies or fighting very close, damage comes only from active attack frames, or from obvious states such as fire or spikes on the enemy's back.
- **Spacing and bounce games: keep it, and shrink it.** If every body is meant to be an obstacle, make the contact hitbox 20-30% smaller than the drawing, so nobody is hurt by a feather or the hem of a cloak.
- **Switch it off during stagger and death:** never punish a player for rushing in to collect their reward.
- **Mark exceptions loudly:** in a game without contact damage, spiked armor or a fire aura needs a high-contrast danger glow and a constant hiss that the player reads before getting close.

### 3. Dead vs alive
- **Dead:** a fast close-parry game where the boss takes two ordinary steps, its shoulder brushes the hero, and a third of the health bar is gone. No telegraph, nothing to parry.
- **Alive:** in a parry game, the hero stands centimeters from the boss's chest to catch the rhythm of the blade, unafraid of shoulders. In a spacing game, each enemy is a spiky mass with a clear edge, and you measure your jump to bounce off its back.

### 4. In real games
- *Nine Sols*: *Red Candle Games* removed body contact damage from enemies and bosses, so the player can concentrate on reading attacks, parrying and attaching *Talisman* charges at zero distance. This fits the commitment to precision and economy described in [Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690).
- *Hollow Knight* goes the other way and builds spacing on contact damage. Every enemy occupies dangerous space, and an opening such as a staggered *False Knight* with its head exposed reads as part of the positioning rhythm, per [The Hypnotizing Simplicity of Hollow Knight's Combat](https://medium.com/@roryhoeschen/the-hypnotizing-simplicity-of-hollow-knights-combat-a60f820fd433).

### 5. In production
In the Godot 4 enemy scene, keep two separate nodes. `AttackHitbox` is enabled only by attack frames in the `AnimationPlayer`. `ContactHazardBox` exists only if your game uses contact damage, and is active while `is_staggered == false and is_dying == false`. Never merge them: kept apart, both rules can be tested in a minute and the contact size tuned safely.

### 6. Limits
Without contact damage, enemies need quick close attacks or get-off-me moves, or the player will stand inside them in safety. With it, enemies that jump on the player at random without a telegraph cause deaths that look like bugs.

### 7. Taste test
> **Ask:** Does your contact damage rule serve your main defensive idea, and is the contact box small enough to match what the player sees up close?
>
> **Reject if:** the player keeps dying from brushing a standing or staggered enemy while using the mechanic you designed for them, such as a parry or a close dash.

## 12. Let sound keep time for the fight

**Use when:** you are tying music and effects to dashing, killing and rising danger.

### 1. Human core
In a crowded fight the eyes are already busy with the hero, enemies, platforms and projectiles. The ears are free and good at rhythm. If kills, charges and danger all have a sound that follows the beat, the player can time the next strike by listening.

### 2. In practice
- **Vary repeated sounds:** never play the same hit or dash file twice at the same pitch. Randomize `pitch_scale` between `0.94–1.06`, rotate 3-4 similar samples per action, and raise the pitch on purpose (`+0.05` per hit) during combos and kill chains.
- **Split each area's track into 3 synced stems:** calm exploration, combat percussion and bass that enters within `0.4s` of the fight starting, and a sharp peak layer for a boss's second phase or player health below `25%`.
- **Give critical events their own signature:** skill charged, dash ready and armor broken each get a short ring at 2-4 kHz, clear of the drums, so nobody has to look at the HUD.
- **Duck the music on big hits:** on a killing blow or perfect parry, a sidechain drops it by `-4 dB` for `80 ms`.

### 3. Dead vs alive
- **Dead:** one MP3 loops whether you cross an empty room or fight the chapter boss, and the same sword file plays 200 times a minute like a broken typewriter.
- **Alive:** you kick the door in and synth and drums break over the track. Each consecutive hit climbs about a semitone. On the last kill the music takes a breath under one closing ring, and you know the room is clear.

### 4. In real games
- *Hades*: *Darren Korb* wove combat sound into reactive music. Percussion and electric guitar intensify with enemy waves and settle when you choose a boon, while charged skills and boss attacks carry a warning tone. The noise alternates with a relatively quiet moment when a god speaks to you, as [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) describes.
- *Celeste*: *Lena Raine*'s layers build with new rooms and with the chapter's emotional progress, and dash refills, crystals and wall jumps sound in key with the background. For how each area was made mechanically different, see the talk summary [Video: The Level Design of Celeste](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-).

### 5. In production
Use `AudioStreamSynchronized` (built into Godot 4.3+) to play the 3 layers without drift, and fade each one with a `Tween` on `set_sync_stream_volume()`. In the `AudioBusLayout`, separate `Music`, `SFX_Combat` and `SFX_UI`. Put an `AudioEffectLowPassFilter` on `Music` that switches on for the pause menu or a hard hit.

### 6. Limits
Five high-pitched effects from five enemies hit in the same second will clip and hurt. Set `max_polyphony = 3` and block the same sound for `30 ms`, so it cannot stack in one frame. Do not start loud combat music for every trivial enemy in an exploration corridor.

### 7. Taste test
> **Ask:** Can someone who knows the game tell by ear alone when a fight started, when their skill charged, and when the last enemy in the room fell?
>
> **Reject if:** fast attacks produce a machine-gun repeat, or the music has no connection to the tension of the fight.

## 13. Define each weapon by what it forbids

**Use when:** your weapons differ in numbers but feel the same in the hand.

### 1. Human core
Give an expert 50 weapons and in ten minutes they will report that 45 are the same swing in another color with `+12` damage. A weapon gets its character from its restriction. A sword that crits only from behind, a spear that needs distance and a hammer that waits for the enemy to stop each make you play as a different person.

### 2. In practice
- **One signature crit condition per weapon,** stated in one line: from behind, at the spear's maximum range, right after a parry, or on the last bullet in the magazine.
- **Compare three axes:** reach and arc, cadence (a fast `3-hit` chain or a charged `1-hit`), and how the weapon moves the hero's body (step forward, rooted, recoil). A new weapon must clearly differ on at least two.
- **Few and deep:** 5 to 8 base weapons with radically different techniques (a balanced sword, a spacing spear, a bow recharged by melee hits, a throwable shield, twin claws) are worth more than 40 with similar moves.
- **Close the resource loop:** a ranged weapon must earn its ammunition back through close hits, or recall its arrows with a button press. This stops permanent hiding.

### 3. Dead vs alive
- **Dead:** Iron Sword (`10 dmg`), Silver Sword (`14 dmg`), Fire Sword (`18 dmg`), Legendary Sword (`25 dmg`). All share one three-swing animation and one range. You wear the highest number.
- **Alive:** the Snatcher's Whip crits only with its tip, so you hover at the edge of its range. The Traitor's Dagger tempts you to roll behind guards. The Enchanted Sword deals enormous damage only while you stay above `50%` of your top speed.

### 4. In real games
- *Dead Cells* gives almost every weapon a critical condition or a price: *Assassin's Dagger* from behind, *Valmont's Whip* at the tip, *Cursed Sword* with huge damage while any hit kills you. The constraint lesson in the talk summary is about production: limited art resources pushed the team to permadeath, which became the heart of the game ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- *Hades* has only six weapons (*Infernal Arms*), and each redefines combat: a shield that blocks, charges and ricochets, or gauntlets that demand constant contact. *Aspects* change a weapon's rhythm again. Each death opens new interactions with the gods, as [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) notes, so trying another weapon next run is tempting.

### 5. In production
Make a `WeaponData` `Resource` that holds damage, range, a swappable `CritCondition` (`BackstabCondition`, `TipSweetspotCondition`, `PostParryCondition`, `LowAmmoCondition`) and its own hitbox and swing-arc scene. Before accepting a weapon, write one sentence: what can it not do, and what new physical behavior does it force? If you cannot answer, delete it.

### 6. Limits
A backstab weapon is useless against a boss fixed to a wall, and the player feels cheated. Every weapon must handle basic combat reasonably well without its crit. The condition is what makes it shine.

### 7. Taste test
> **Ask:** Must the player change distance, finger movement and position in the room when switching weapons?
>
> **Reject if:** they fight at the same rhythm and distance with everything, and choose only by the highest damage number in the menu.

## 14. Let the player use the room as a weapon

**Use when:** you are placing walls, spikes and pits and want them to serve the player too.

### 1. Human core
In many action games the room is against the player only: pits kill them, spikes cut them, and enemies stroll through both like ghosts. The first time you kick a heavy enemy into a pit, or lure one under an arrow trap, you stop feeling trapped and start hunting. The room becomes a free third weapon.

### 2. In practice
- **Hazards hurt everyone:** spikes, lava, pressure plates, explosive barrels and wall arrows also damage enemies, ideally at `2x–3x` the damage they do to the player.
- **Wall-slam bonus:** when strong knockback sends an enemy into a wall or pillar above a set speed, add impact damage (for example `+30%`), a `0.5s` stagger, stone chips and a heavy thud.
- **Pits as a skill shortcut:** let light and medium enemies be thrown off high platforms to their death, and give the player their full loot automatically, so nobody fears losing resources.
- **Usable props:** cracked pillars that fall on whoever stands below when hit, and floor switches that a ranged hit can trigger against a whole wave.

### 3. Dead vs alive
- **Dead:** enemies walk calmly over lava and spikes without losing a point, while the player loses half their health by touching them. Pushed toward a ledge, an enemy bounces off an invisible wall.
- **Alive:** you knock an armored warrior into a spiked wall and his armor shatters. You dash across an arrow plate and are clear when it fires. It drops the two snipers who were chasing you.

### 4. In real games
- *Hades* makes the arena part of the damage: *Poseidon*'s boons throw enemies into walls for *Wall Slam* damage, and you can drag enemies over arrow plates and spikes or break pillars on their heads in *Tartarus*. The boons come from gods whose temperament reflects their domain, as described in [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling).
- *Dead Cells* rewards reading space: a *Spartan Sandals* kick into a wall multiplies the harm, oil pools burn, and water conducts electricity to whoever stands in it. The talk summary shows that combat is the core and platforming is a means of positioning ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).

### 5. In production
On the Godot 4 enemy `CharacterBody2D`, set `is_launched: bool` during strong knockback. In `_physics_process`, check `is_on_wall()`, or the collision normals when `get_slide_collision_count() > 0`. If the speed before impact passed the threshold, call `apply_wall_slam(normal)` with a `45 ms` freeze and a puff of rock dust. Add an `EnvironmentalHazard` class that targets the `player_hurtbox` and `enemy_hurtbox` layers, with `enemy_damage_multiplier = 2.5`.

### 6. Limits
If deadly traps cover the room without enough safe ground, or floor traps fire without a sound and a `0.4s` delay after the step, the player is fighting the floor. A pit must never swallow a key or loot needed for progress: move it automatically to the nearest safe ground.

### 7. Taste test
> **Ask:** In every area, can the player finish at least one enemy with a trap, a pit or a wall impact instead of a direct weapon hit?
>
> **Reject if:** enemies walk through spikes and lava unharmed, or invisible walls stop them from being thrown off ledges.

## 15. Gate the map with abilities, not colored keys

**Use when:** you are planning a metroidvania map and want returning to old areas to be a pleasure.

### 1. Human core
The gate decides whether backtracking is a joy or a chore. A red key for a red door is paperwork: your body in the world has not changed. With a grapple or an air dash, you look again at the impossible ledge and realize you can cross the whole place in three seconds.

### 2. In practice
- **Plant before you harvest:** show an eye-catching obstacle (a cracked wall, a high lantern, an impossible gap) 20-45 minutes before the ability that solves it, so getting the ability makes the player want to go back.
- **Every ability serves combat, travel and speed:** a bomb that only breaks blue rocks fails. A good ability makes old areas 30-50% faster to cross and adds a real option in fights.
- **Reward the return with a shortcut:** most gates in old areas should open a permanent link (an elevator, a lowered bridge, a broken wall) between two distant regions, instead of ending at a chest.
- **Let the player feel their growth:** back in an early room with late abilities combined, they kill once-frightening enemies in one hit and cross the corridor in a third of the time.

### 3. Dead vs alive
- **Dead:** you find the Ice Torch. Its only use is pressing `E` at 6 frozen doors on the edges of the map, a 10-minute walk through the same slow corridors.
- **Alive:** you gain *Bash*. Outside the temple, lanterns and enemies you once avoided are now a ladder in the air, up to a hidden balcony above the first area and an elevator straight to the center.

### 4. In real games
- In *Ori and the Will of the Wisps*, new abilities (*Grapple*, *Burrow*, *Bash*, *Launch*) turn a forest you once crossed carefully into an acrobatic course. *Thomas Mahler* describes the genre as one huge puzzle, where a change at one end of the world can spoil a spot at the other ([Designing the Gorgeous Metroidvania Ori and the Will of the Wisps](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-)).
- *Hollow Knight* places high gaps, smooth walls and black barriers in *Forgotten Crossroads* and *Greenpath*. With *Mantis Claw* or *Crystal Heart*, long corridors become quick flight paths across the kingdom, per [The Hidden Genius Behind Hollow Knight's Terrain Design](https://ludonauta.itch.io/platformer-essentials/devlog/1084669/the-hidden-genius-behind-hollow-knights-terrain-design).

### 5. In production
On the world graph, approve an ability only when it has 3 jobs: (1) it opens a new main route, (2) it speeds up at least one old route, (3) it works directly against an enemy or boss. Mark early gates with one consistent visual language (the same rings, stone cracks or glowing plants), so players recognize them without a lock icon on the map.

### 6. Limits
If going back means 15 empty rooms with no fast travel or shortcut, curiosity turns into a commute. Holding basic movement such as the dash or wall jump for more than 3 hours makes the opening dry.

### 7. Taste test
> **Ask:** Did the last movement ability you unlocked make old rooms faster and more fun to cross, or is it a disguised key for one kind of door?
>
> **Reject if:** the ability is used only at its own gates, and crossing old rooms has exactly the same speed and rhythm as before.

## 16. Make the boss examine what the area taught

**Use when:** you are building boss phases and tying them to skills the player has learned.

### 1. Human core
A boss that is a normal enemy at three times the size and ten times the health teaches nothing. A good one is the final exam for its area. If the forest taught grappling, the boss makes you grapple over its attacks. If the castle taught consecutive parries, it tests them at rising speed. Winning then feels like fluency.

### 2. In practice
- **Escalate by changing rhythm:** use two or three phases (at `100%`, `60%` and `30%` health). Phase one introduces the boss's moves one at a time. Phase two combines two attacks or shortens recovery by 15-20%, and adds one pivotal move in the same language.
- **No filler minions:** random small enemies are no substitute for designed attacks, and they break the duel.
- **Size it to the hero:** ground attacks reach 70-80% of the hero's jump height, which rewards jumping and pogoing. Its charge can be crossed with one dash or a measured triple parry.
- **Mark the phase change:** give it `1.5–2.5s` of visual and sound break (new arena light, a new music layer, broken armor, a new stance) so the player can breathe.

### 3. Dead vs alive
- **Dead:** a giant in the middle of the screen repeats three unrelated attacks behind a health bar that lasts 8 minutes. At half health it summons 6 minions and fills the screen with random fireballs.
- **Alive:** the boss first tests a triple parry and an aerial grapple. In phase two it hides a crimson attack at the end of the chain and collapses half the floor, so you fight in the air with the tools you used all chapter.

### 4. In real games
- *Ori and the Will of the Wisps*: *Moon Studios* reworked its bosses so that each one (*Kwolok*, *Mora*) uses new movement and combat abilities in a changing arena. *Thomas Mahler* says every enemy's behavior was tuned to work with all of *Ori*'s moves ([Designing the Gorgeous Metroidvania Ori and the Will of the Wisps](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-)). *van Leeuwen* describes the *Mora* fight and escape as all the elements coming together in one scene ([Ori and the Will of the Wisps Interview](https://www.inverse.com/gaming/ori-will-of-the-wisps-interview)).
- *Nine Sols* bosses, up to *Eigong*, train you on parry rhythm, the *Unbounded Counter* and jumping crimson attacks, then test them together at speed. [Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690) describes the boss fights as both skill tests and thematic stops.

### 5. In production
In Godot 4, use a weighted state selector that never plays one attack more than twice in a row and picks by distance (`close_range_pool` or `far_range_pool`), so the boss does not swing at air. Before adding a move, name the hero button it tests.

### 6. Limits
A successful attempt that lasts longer than 4-5 minutes because of a swollen health bar tests patience, and dying at `5%` boss health becomes needlessly cruel. A one-hit kill without enough wind-up, saved for the last phase, feels like betrayal.

### 7. Taste test
> **Ask:** After winning, can the player name the two or three skills this fight taught them, and beat it a second time taking half the damage?
>
> **Reject if:** victory depends on lucky attack order, or on stacking heals and facetanking instead of reading the boss.

## 17. Keep slow motion short and deflections deadly

**Use when:** you are building time slow or bullet deflection and want to keep the tension.

### 1. Human core
Players love the second when the world slows, a bullet hangs in front of the hero's face and the blade sends it back to the shooter. Cheap, long slow motion kills that feeling. As a scarce resource that buys one short reading window under threat, it lets the player direct the scene.

### 2. In practice
- **Tight budget:** at most `2.5–4.0` seconds of real time. Set `time_scale` to `0.25–0.35`, never a boring `0.05`, so bullets keep moving at a tense, readable speed. Tint the screen edges and muffle the sound as if underwater.
- **Lethal deflection:** a well-timed swing returns the bullet or arrow at `1.4x–1.6x` speed toward the shooter or targeted enemy, with generous aim correction (`±20°`), a `45 ms` hit-stop and a bright metallic spark.
- **Recharge through action:** energy returns slowly at rest and faster on kills and clean parries, so nobody stands around waiting.
- **Add counters later:** shotgun spreads and lasers that cannot be deflected stop the slow-and-deflect routine from solving every room.

### 3. Dead vs alive
- **Dead:** slow motion without a meter, or one that refills in a second. The player spends the whole game at half speed, and sword hits erase bullets without a rebound.
- **Alive:** two guards open fire in a narrow corridor. You slow time for one second, send the first bullet into the far guard, dash through the second and cut down the near one. Time snaps back and both fall on the same beat.

### 4. In real games
- *Katana ZERO* makes time slow (*Chronos*) and katana deflection its signature in play and story. With a tight meter and one-hit kills, returning a single bullet is a peak. *Stander* says he wanted the time power to feel real in the game's world, so he showed its harm as well as its benefits ([Katana ZERO Developer Justin Stander Interview](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)). [Katana ZERO and the Metalanguage of Violence](https://medium.com/@jpnogueira/katana-zero-and-the-metalanguage-of-violence-675929b4547e) also covers the theme.
- In *Dead Cells*, projectiles and bombs deflected by a shield do multiplied damage and can clear a room fast. The talk summary says the team's hidden leniency let it raise the difficulty of encounters ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).

### 5. In production
In Godot 4, do not slow the hero as much as the world. Set `Engine.time_scale` to `0.30` and multiply the hero's local `delta` by `player_time_factor = 1.4`, so they feel quick instead of stuck in mud. In `Projectile.gd`, `deflect(new_dir, owner_team)` switches `collision_mask` from the player layer to the enemy layer, raises speed by `1.5x`, and recolors the trail to the hero's color, so friendly bullets stand out.

### 6. Limits
If slowing time also delays button response, or muffles the music unpleasantly for long, players avoid it however strong it is. Rooms that are impossible without it take the fun from players who like to test themselves at full speed.

### 7. Taste test
> **Ask:** Does deflecting one projectile in a short slow-down give a clear, physical moment of satisfaction, and can the room still be beaten (with more difficulty) at normal speed?
>
> **Reject if:** slow motion feels like walking through honey, or deflected bullets fly off at random and hit nobody.

## 18. Let players sign for extra danger

**Use when:** you are adding challenge rooms, cursed chests or optional difficulty contracts.

### 1. Human core
Danger forced on players makes them complain. Danger they accepted out of greed makes them laugh when it kills them. A cursed chest that says "take this weapon now, but one hit kills you until you have slain ten enemies" starts an argument between greed and fear.

### 2. In practice
- **No fine print:** show the deal in two plain lines, the exact reward and the exact price. Example: a chaos gate takes 25% of your health and penalizes you for 3 rooms, for a boon beyond normal build limits.
- **Use three distinct forms in a run:** (1) a double-challenge room, where choosing one reward angers another party who sends doubled reinforcements; (2) a cursed chest or contract, where one hit kills until `N` clean kills lift it; (3) a voluntary scale after the first win, with stackable difficulty contracts that pay rare resources.
- **Pay enough:** the reward is a jump that transforms the build, or a rare resource safe play cannot buy. Ordinary coins get ignored after the first try.
- **Leave an honest exit:** a visible side door, a chest opened by an explicit choice. Never spring it on the main path at a player with one point of health.

### 3. Dead vs alive
- **Dead:** "You have been cursed! -50% health!" in the middle of a room, with no choice and no reward. Or a chest that threatens one-hit death for 20 gold.
- **Alive:** a dark gate glows in a side passage. You jump in, give up part of your health and fight three rooms in fog or without your double dash. You come out with an upgrade that turns the run around.

### 4. In real games
- *Dead Cells* offers *Cursed Chests*, which give a power scroll and a colorless weapon in exchange for one-hit death until ten enemies are killed, along with secret challenge rooms. The very short return after death, per the talk summary, makes the gamble easier to accept ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- *Hades* trades inside the run through *Chaos* gates and *Trial of the Gods*, and between runs through the *Pact of Punishment*, where players design their own challenge for rewards and new story interactions. [How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death) reports *Kasavin*'s view that players must feel their time was not wasted.

### 5. In production
Make `RunModifierContract` a data object with `cost_type`, `duration_rooms_or_kills`, `reward_tier` and a hook into gameplay. Show the curse counter (for example a skull with the number `10`, dropping with each kill) above the hero's head or in a corner, in clear crimson, so nobody dies because they forgot.

### 6. Limits
A curse that lasts the whole run with no cleansing, or takes away basic control (such as reversed directions), is a cheap annoyance. Do not make a curse gate the only exit from a room. A forced choice is not a voluntary risk.

### 7. Taste test
> **Ask:** Do testers stop for a few seconds in front of the chest or gate, weighing risk against safety, and celebrate when they survive it?
>
> **Reject if:** everyone always skips the contract because the reward is too small, or always takes it without thinking because the curse changes nothing.

## 19. Gate secrets with knowledge the player earns

**Use when:** you are hiding secrets or mechanics that open through understanding instead of equipment.

### 1. Human core
The strongest discovery in an exploration game is realizing, in front of an old symbol, that this move has worked since the first minute and only the rule was missing. The key is in their head and never in `save.json`. A second playthrough, or a secret told to a friend, gains real power.

### 2. In practice
- **Hide a working rule from the first second:** keep 2 to 4 interactions live in a new save. Kneel silently for three seconds at altars to start travel gates, enter a sequence of directions to open hidden doors, find a passage behind the camera's perspective. Never lock them behind `has_unlocked_item`.
- **Teach through the world:** torn picture pages, silent temple murals, sketches in the map margin. The player assembles the rule from two or three pieces and tests it.
- **Answer the first correct try at once:** stone shakes, a passage that was always in plain sight opens, floor carvings light up.
- **Separate the story path from deep secrets:** rules needed to finish the story must be readable enough. Save layered secrets for the true ending and exceptional areas.

### 3. Dead vs alive
- **Dead:** a secret wall identical to a thousand others, with no hint, so the player hits every wall on the map. Or a side character explains the great secret in a paragraph before anyone can find it.
- **Alive:** for 4 hours you pass broken obelisks and silent flower carvings. In a collapsed library you find a drawing of a child kneeling before an obelisk as light rises from it. You go back to the first area and kneel. The very first obelisk wakes and opens a whole underworld.

### 4. In real games
- *Tunic* scatters the pages of a manual in an unreadable language. They slowly reveal that whole abilities were in the fox's hands from the first frame: praying at obelisks, and using the Holy Cross, entered on the directional buttons, to read patterns in the architecture and call up secrets.
- *Hollow Knight* lets a player who understands *Hallownest* and the nail bounce break the usual sequence and reach places the game never explained. [Hollow Knight, Metroidvanias, and Storytelling (Mechanics of Magic)](https://mechanicsofmagic.com/2023/05/29/hollow-knight-metroidvanias-and-storytelling/) notes that the story is hidden behind the breadth of the map, and [The Hidden Genius Behind Hollow Knight's Terrain Design](https://ludonauta.itch.io/platformer-essentials/devlog/1084669/the-hidden-genius-behind-hollow-knights-terrain-design) shows that each movement ability opens places that were fully closed.

### 5. In production
Separate `ability_flags` (needs a real tool) from `universal_world_verbs`, the rules always available in `PlayerController`, such as `meditate_hold` or `directional_sequence_buffer`. Keep the last 8 directions in a small ring buffer and emit a signal when they match a nearby carving.

### 6. Limits
If only the designer can follow the hints (moon logic), players will search Google and lose the discovery. Watch 3 new players in silence with each knowledge puzzle. If none picks up the thread after seeing its two dedicated hints, the hints are weaker than you think.

### 7. Taste test
> **Ask:** Is there at least one secret or mechanic that a returning player can use in the first ten minutes of a new game, only because they know the rule?
>
> **Reject if:** every door and secret is locked by a `has_key_N` variable, and understanding the world never becomes actual power.

## 20. Protect the dash early, expose it afterward

**Use when:** you are balancing a dash or dodge roll against constant mashing.

### 1. Human core
Players press dash more than any other button, so bad timing here spoils everything. Long protection without a gap turns the hero into an untouchable ghost. Protection that starts late makes the button feel broken. A good dash bursts, then commits: safe from the first frame, exposed for a moment at the end.

### 2. In practice
- **Protect from frame 1:** i-frames start on the first frame after the press, with zero startup, and last 150-250 ms (9-15 frames at 60 FPS), enough to cover a normal attack or a fast projectile.
- **Leave a real gap, 100-180 ms:** after the i-frames, the hero is vulnerable and cannot chain another dash, except through an upgrade with limited charges. A panic dash gets caught by the tail of the boss's swing. A patient one passes through the blade.
- **Show the exact window:** a blue ghost or afterimage trail for the i-frames only, then solid color the moment they end.
- **Pass through enemies, never walls:** turn off the enemy collision layer during the dash so nobody is trapped in a corner. You can reward a last-moment dash with a flash of slow time or bonus damage.

### 3. Dead vs alive
- **Dead:** a roll with `0.6s` of invulnerability and a `0.05s` cooldown. The player rolls through the whole game and learns no enemy pattern. Or a roll that protects only after `120 ms`, so they are hit while escaping.
- **Alive:** you dash through a laser wave at the last moment as a clear ghost, and land behind the enemy just as the protection ends. If you panic and press twice, you drop into the gap and pay for it.

### 4. In real games
- *Hades* has a quick dash with a brief protected moment that still makes you read enemy waves, and *Dash-Strike* turns it straight into an attack. Safety and aggression trade places inside the fast rhythm praised in [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling).
- *Dead Cells* gives its roll clear invulnerability through enemies and projectiles, with a strict cooldown that prevents endless rolling and makes you mix rolls, jumps and parries. The talk summary says the team focused hard on tight controls and measured challenge ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).

### 5. In production
In the Godot 4 state machine, give `DashState` three explicit durations: `dash_duration` for the fast movement, `iframe_duration` (usually 80-90% of the dash, so protection ends slightly before the stop), and `dash_cooldown`, counted from the end of the dash. Set `Hurtbox.monitoring = false` and disable the enemy collision layer only during `iframe_duration`. Move with `move_and_slide()` and check on the last frame that the hero is not stuck inside a solid wall.

### 6. Limits
A long freeze at the end makes dashing feel like a punishment. A missing signal for the end of the cooldown causes rhythm errors, especially with several dash charges, as in *Hyper Light Drifter*.

### 7. Taste test
> **Ask:** Does a player who mashes dash fail against the first boss, while one who presses it once at the moment of attack survives?
>
> **Reject if:** constant tapping avoids 80% of boss attacks without reading them, or the player presses dash in time and is still hurt because the i-frames start late.

## 21. Schedule quiet rooms between fights

**Use when:** you are ordering combat rooms and quiet stops within a run or an area.

### 1. Human core
Thirty minutes of constant pressure goes numb, and the peak no longer registers. Players need a warm seat, a fountain or a friend to take in what they have built and get ready for the next push. In a story-driven roguelite, these rooms are also where characters can talk without interrupting the action.

### 2. In practice
- **Use a 3:1 or 4:1 rhythm:** at most 3-4 intense combat rooms in a row, then a guaranteed breather (shop, fountain, side character, or a quiet puzzle or reward choice).
- **Bracket the boss:** a calm stop before the gate for gear, shopping and a low note of anticipation, and a decompression room right after the kill, where players collect rewards and look over their build.
- **Put something alive in it:** a mysterious merchant, a friend with a perk and one short piece of news, or a silent trace in the environment. The player should leave wanting the next run even if they lose this one.
- **Signal safety at the door:** warmer light and a quieter percussion layer on entry, so the player relaxes before reading any icon.

### 3. Dead vs alive
- **Dead:** twelve equally loud combat rooms up to the boss gate. The boss dies and you are dropped straight into the first wave of the next area.
- **Alive:** after three brutal rooms, the door opens on soft light. A stranger is playing a sad tune and offers a partial heal or a weapon upgrade. You leave with a clear head.

### 4. In real games
- *Hades* puts *Charon*'s shops, fountains and character rooms (*Sisyphus*, *Eurydice*, *Patroclus*) between the fights of *Tartarus*, *Asphodel* and *Elysium*, and much of the story's best material happens there. [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling) notes that the gods' interactions keep teasing the player over many runs, and [How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death) reports that meeting a character can depend on your circumstances at that moment.
- *Hollow Knight* uses benches, quiet corridors and a silent seat beside *Quirrel* at the *Blue Lake*. *Dead Cells* places a *Passage* between areas as a regular stop for maintenance.

### 5. In production
In the `RunDirector`, keep a `rooms_since_breather: int` that raises the chance of a rest or character room to `100%` after `4` combat rooms in a row. Give each area 2-3 distinct breather layouts, with a warm `PointLight2D` and calm ambience such as running water or a crackling fire. Never hide a trap in a room marked safe.

### 6. Limits
One fight followed by two rooms of shopping and dialogue cools an action game down. A 40-second conversation that cannot be skipped ruins the tenth run. Make deep dialogue optional: the player walks up and interacts.

### 7. Taste test
> **Ask:** If you drew the player's pulse over a 15-minute run, would you see peaks and valleys, or one flat line of noise?
>
> **Reject if:** testers report visual and mental fatigue after 10 minutes, or go through 6 combat rooms in a row without a calm break or change of rhythm.

## 22. Make enemy bodies answer every hit

**Use when:** enemies feel like health sponges that your weapons never move.

### 1. Human core
Hit an enemy with a heavy sword, watch it finish its attack without a blink, and the fight feels cheap. A fight is an exchange between bodies. A light enemy recoils and loses its attack. An armored one holds on the first hit, cracks on the third and staggers open. That is how a number becomes a creature with mass.

### 2. In practice
- **Sort enemies into 3 poise tiers:**
  1. **Low poise:** every weapon hit interrupts the attack and pushes them back `30–60 px`.
  2. **Threshold poise (armored):** a hidden or visible meter takes `3–4` hits or one heavy hit, then breaks into a `0.8–1.2s` stagger.
  3. **Hyper-armor windows (heavies and bosses):** they hold during big attacks, but sustained hits or consecutive parries fill a stagger threshold and drop them to their knees for `2.0s`, enough for a finisher or a quick heal.
- **Flinch even without a break:** when hyper-armor holds, jiggle the sprite `3–5 px` for `80 ms`, flash it, squash and stretch slightly, and spray blood or sparks along the hit.
- **Announce the break:** a clear shatter sound, a jump backward, and dizziness or a bow that nobody confuses with the fighting stance.

### 3. Dead vs alive
- **Dead:** every enemy walks at you slowly and swings. A red bar over its head shrinks, its body shows nothing, and at zero it disappears.
- **Alive:** your first hit shoves the quick enemy back and cancels its swing. The armored guard takes the first hit in a burst of sparks. On the third his knee gives way, his armor cracks aloud, and you have a moment to execute him.

### 4. In real games
- *Dead Cells* uses *Breach*, a hidden poise meter, with physical recoil: heavy hits and kicks interrupt, stun and pin enemies to walls, while armored ones hold until their balance breaks. The talk summary describes combat as the game's first focus ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- *Hollow Knight* knocks light enemies back a set distance with each nail hit, and pushes the hero back too. After sustained hits, bosses stagger and bow with a short groan, which opens a window for *Focus* or a spell, per [The Hypnotizing Simplicity of Hollow Knight's Combat](https://medium.com/@roryhoeschen/the-hypnotizing-simplicity-of-hollow-knights-combat-a60f820fd433).

### 5. In production
Add `poise_max: float` and `poise_current: float` to the `HealthComponent`. Poise recovers slowly after `3s` without a hit. Give each attack a `poise_damage` separate from `hp_damage`, with higher values for hammers and parries. At `poise_current <= 0`, emit `staggered`, enter `StaggerState`, disable contact damage for its duration and apply `1.25x` damage to the next hit.

### 6. Limits
If fast weapons can break bosses on every hit, the player stands close and taps until the enemy dies without attacking once. Grant `2–4s` of stagger immunity after each recovery.

### 7. Taste test
> **Ask:** When a strong hit lands on a medium enemy, or a chain ends on a boss, does its body change stance or position enough to give the player space or safety?
>
> **Reject if:** enemies and bosses finish their moves as if they feel nothing until they vanish at `0 HP`, or a boss can be locked in endless stagger.

## 23. End some chapters with a chase

**Use when:** you are designing a climax that tests movement instead of a battle of attrition.

### 1. Human core
A boss in a locked room at the end of every chapter becomes predictable. A flood, collapsing sand or a giant beast tearing up the ground behind you is a different climax. For two minutes, every movement skill you learned has one job, and the music climbs with you.

### 2. In practice
- **Sightlines first:** nobody weighs a branch at full speed. Light, glowing objects and the slope of the ground must show the route, with no dead ends anywhere.
- **Subtle rubber-banding:** keep the threat near the screen edge, `1.5–2.5s` behind. One tiny mistake is survivable, and a perfect run does not leave the danger behind.
- **Split it with merciful checkpoints:** an error at second `115` must never restart a two-minute chase. Cut it into `2–3` parts of `30–45s`, divided by clear turning points (a wall of water breaks, a leap through a gate) that act as silent, instant restart points.
- **Celebrate the new ability:** use the power the player just unlocked in this temple every 5 seconds (lanterns for *Bash*, diggable walls, grapple rings) until their hands know it.

### 3. Dead vs alive
- **Dead:** a lava wall follows at random speed down a dark, narrow corridor with wrong turns and blind jumps outside the camera. Touch a thorn in the last second and you lose 3 minutes.
- **Alive:** the sand temple collapses behind you and the strings rise. You dive into the sand, leap out like a fish across a burning gap, bounce off a falling stone and break into sunlight with the collapse at your heels.

### 4. In real games
- *Ori and the Will of the Wisps*: *Moon Studios* gives escapes, such as the sandworm in *Windswept Wastes* and the flood, the weight of boss fights, mixing *Burrow*, *Grapple* and *Bash* with camera and music. *Mahler* says platforming is one of *Ori*'s core pillars and received a huge amount of repeated polish ([Designing the Gorgeous Metroidvania Ori and the Will of the Wisps](https://www.gamedeveloper.com/design/q-a-designing-the-gorgeous-metroidvania-i-ori-and-the-will-of-the-wisps-i-)).
- *Celeste* uses the *Badeline* chase and falling rooms in later chapters with instant route reading, steady escalation and immediate retry, and the escape expresses a struggle with panic. It is one example of weaving story into levels, which the talk covers ([Video: The Level Design of Celeste](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-)).

### 5. In production
Give the Godot 4 camera a look-ahead offset of `120–180 px` in the running direction, so the player sees each obstacle at least one full second early. Drive the pursuer along a `PathFollow2D` with an elastic speed: `clamp(base_speed + (dist_to_player - target_gap) * k, min_s, max_s)`.

### 6. Limits
A chase at the end of every chapter becomes a template. Use it at `2–3` turning points in the whole game. Avoid leaps of faith and sudden camera angle changes during a fast run.

### 7. Taste test
> **Ask:** Can a capable player read the route on the first or second try without dying to an off-screen trap or an unclear fork?
>
> **Reject if:** players die at the same spot because they cannot see where to jump next, or must replay 90 seconds of easy running before the one hard obstacle.

## 24. Unlock options between runs, not raw power

**Use when:** you are designing permanent upgrades between runs and want to avoid empty grinding.

### 1. Human core
Making a player lose 20 runs to buy +5% attack and +10% health, until the boss becomes mathematically beatable, insults their skill. Spend the permanent currency on new weapons, movement abilities, alternate routes and boon rerolls instead. Each run then has more choices, and a skilled player could still win early.

### 2. In practice
- **Split permanent unlocks 80/20:** `80%` widen the game (weapons, tools, trading and recycling, shortcuts, weapon aspects). At most `20%` add vertical power, with a low cap, such as one revive or one extra flask.
- **Fresh-file test:** tune bosses so an expert can finish the first run on a new save with no permanent upgrades. That shows the game measures skill.
- **Pay for defeat:** even an 8-minute loss should unlock an option, improve the hub visibly or advance a story thread. The player should think "let me try that new weapon," never "I still need 400 crystals."
- **Let players curate the loot pool:** as unlocks grow, provide limited locks, bans or rerolls, so new content does not dilute the chance of a favorite build.

### 3. Dead vs alive
- **Dead:** a permanent tree of 40 boxes like "+3% critical damage (Level 1/10)" and "+5 max health (Level 1/10)," in front of a first boss with `10,000 HP` that nobody can kill before 12 hours of grinding.
- **Alive:** you lose, go home and unlock a bow whose arrows bounce between walls. The hub shop now recycles boons, and tubes at the start of each run offer a random weapon.

### 4. In real games
- Most permanent progress in *Dead Cells* goes through *Cells*, which unlock weapon and skill blueprints, *Mutations* and conveniences such as recycling tubes and shop changes. Vertical growth is limited to the first few healing flasks. The talk summary says cells are spent at the *Collector*, following the principle that every run should count ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- In *Hades*, each talent in the *Mirror of Night* flips between two sides that change how you play, alongside weapon aspects, the house contractor's projects and character scenes. [How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death) reports that the team wanted death to push you to explore more, instead of quitting angry.

### 5. In production
In `MetaSaveData`, separate `unlocked_content_ids` (weapons, rooms, mechanics) from `base_stat_caps`, with a strict cap of `25–30%` total difference between a new file and a complete one. Test boss balance twice: on an empty save, to prove skill can win, and on a full one, to prove progress has not killed the challenge.

### 6. Limits
With no tangible help at all, less skilled players may stay stuck at the first boss and abandon the story. Add a few measured cushions, such as one limited revive or a small capped boost.

### 7. Taste test
> **Ask:** Can an expert finish a run on a new save without permanent damage upgrades, and do most unlocks add actions and tools instead of numbers?
>
> **Reject if:** more than 50% of the permanent tree is percentages (`+5%`), or the second boss is mathematically impossible before 10 hours of collecting currency.

## 25. Let players throw what the room contains

**Use when:** you want objects in the room to create fast, improvised kills.

### 1. Human core
Players look at a table and see a weapon: a broken bottle, a dropped knife, a vase to throw in a guard's face before he pulls the trigger. When one button makes that work, they fight like Jackie Chan or John Wick, and afterward they tell someone how they finished a sniper with a figurine from the shelf.

### 2. In practice
- **One button to pick up and hurl:** use a generous pickup circle (`48–64 px`) with no slow bending animation. Throw instantly toward the cursor or movement direction, with soft aim assist of `±12°` toward the nearest enemy in the path.
- **Make the effect worth it:** a throw kills instantly (knives, bombs and sharp glass in one-hit games), or reliably stuns and breaks armor (bottles and lamps that open an execution and interrupt a sniper's aim).
- **Use 3 clear classes:** cutting (kills at range, breaks glass), stunning (disarms the enemy and makes noise that lures guards), and explosive or burning (ignites oil, or blasts a group behind a closed door).
- **Mark what can be used:** a subtle rim highlight or a small dot when the hero is near, so props stand apart from background.

### 3. Dead vs alive
- **Dead:** crates, lamps and dropped weapons everywhere, all painted background. Or one throwable that deals `5` damage and takes a full second to pick up, so the player dies bending down.
- **Alive:** you kick the door into the first guard, catch his cleaver in the air and send it through the glass at the machine gunner next door. Then you grab the Molotov from the table and seal the stairs behind you.

### 4. In real games
- *Katana ZERO* fills rooms with busts, cleavers, smoke bombs and Molotovs that can be thrown across the room in half a second to break guard patterns. *Stander* took the structure of his game from *Hotline Miami* ([Katana ZERO Developer Justin Stander Interview](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)), and [Katana ZERO and the Metalanguage of Violence](https://medium.com/@jpnogueira/katana-zero-and-the-metalanguage-of-violence-675929b4547e) discusses its violence.
- *Hotline Miami* set the standard: throw an empty gun at a charging enemy, he goes down and drops his weapon, you pick it up and continue the chain.

### 5. In production
Build one base scene, `ThrowableProp.tscn` (a `RigidBody2D` or light `Area2D`), with a `PropSpec` resource (`damage`, `stuns`, `breaks_glass`, `noise_radius`, `explosion_scene`) and an `InteractHighlight` component. Keep a single `held_prop` slot in `Player`, with no inventory UI. Picking up a new object replaces the old one in one frame.

### 6. Limits
If every table offers safe ranged kills, players stop using their main close weapon and the fight cools down. Place only `1–3` objects per room, each to solve a specific problem such as a distant sniper or a tight group.

### 7. Taste test
> **Ask:** Do testers grab and throw objects by reflex in fast combat because it solves real situations?
>
> **Reject if:** players ignore throwables because pickup is slow or the effect is weaker than a normal sword hit, or they confuse them with background decoration.

## 26. Demand a different answer to unblockable attacks

**Use when:** parrying or rolling has become automatic and you want attacks that need another response.

### 1. Human core
Even a great parry goes stale when it answers everything, because the thumb presses it without the player looking. Then a sweep comes that must be jumped, or a crimson strike that must be dashed through, and they have to look again.

### 2. In practice
- **Code the attack in several channels:** never rely on color alone, because of color blindness and speed. Combine a danger color (fiery crimson or burning gold), a clear shape (a star spark or widening ring) and a unique alarm tone far from the normal wind-up sound.
- **Add `150–250 ms` of anticipation over normal attacks:** the player needs that time to stop the habitual press and choose the other action.
- **Pay more for the right counter:** it should do more than save the hero. Let it break balance heavily, recharge abilities or attach a charge to the enemy, so the boss's most dangerous attack becomes the one players wait for.
- **Stop at 2 to 3 counter verbs:** the normal parry, a kick or bounce jump (for ground sweeps or aerial crimson attacks), and a dash or charged heavy parry. Six color-coded answers make a memory test.

### 3. Dead vs alive
- **Dead:** the unblockable attack has the same motion, color and sound as the normal one, plus a faint glow. The player parries by instinct, dies and never learns why.
- **Alive:** you parry two strikes with a white metallic ring. The boss's blade flares crimson with a low alarm. You stop your thumb in time, jump, and kick off his head. His armor cracks and your charges fill.

### 4. In real games
- *Nine Sols* parries normal attacks and asks for other tools against *Crimson Attacks*. The aerial *Tai-Chi Kick* works when the enemy's body glows green, and earns a *Qi* charge for the *Talisman*. Later the *Unbounded Counter* blocks nearly all of them, with a charge and its own release timing. [Nine Sols Review: A No-Compromise Action-Platformer](https://indiegamesdevel.com/nine-sols-review-a-no-compromise-action-platformer-of-art-and-discipline/) stresses visual and audio clarity in this kind of combat. [Nine Sols: Precision, Purpose, and Player Trust](https://medium.com/@imdadur2003rahman/nine-sols-precision-purpose-and-player-trust-0371b3e8d690) sees the bet as the player's confidence that they can learn.
- *Hollow Knight* fights such as *Nightmare King Grimm* and *Radiance* force quick switches between the pogo and *Shade Cloak*, which passes through deadly pillars.

### 5. In production
Add `enum AttackPolarity { NORMAL, UNBLOCKABLE_SWEEP, UNBLOCKABLE_HEAVY }` to enemy attacks in Godot 4 and link each value to its own telegraph scene (such as `TelegraphNormal.tscn` and `TelegraphCrimson.tscn`) with its own tone and shape. Test with a grayscale filter: symbol, motion and sound must still separate the attacks.

### 6. Limits
An unblockable attack with `< 300 ms` of anticipation in the middle of a fast chain is an unfair trap, because nobody can change their decision in time. Do not introduce a new counter in a decisive boss fight. Teach it on a simple enemy in a safe room, then test it on the boss.

### 7. Taste test
> **Ask:** Does your combat make the player switch deliberately between at least two defensive actions, in response to clear sounds and visuals?
>
> **Reject if:** players die asking why their shield did not stop that hit, or one defensive button cancels 100% of the attacks in the game.

## 27. Shuffle handmade rooms instead of generating tiles

**Use when:** you are designing a roguelite level generator that needs both variety and well-built rooms.

### 1. Human core
Rooms built tile by tile by an algorithm end up as empty corridors, and players soon recognize the pattern. A fixed map kills the reason to start another run. The answer in between: people build and test each arena by hand, and the generator controls order, links, waves and rewards under strict pacing rules.

### 2. In practice
- **Handmade rooms on a generated graph:** build `15–25` rooms per biome in defined types (small combat, wide arena, vertical, breather, event or treasure). Lay them out by fixed rules, for example: start, 3 combat, shop or challenge, 3 combat, pre-boss, boss.
- **Vary the inside:** put `2–3` sockets in each room: a trap or a pillar, enemy set `A` or `B`, a secret door that opens in `30%` of runs.
- **Guard against bad output:** draw from a shuffle bag so no room repeats in two consecutive runs, and always verify a connected path that fits the hero's jump and dash.
- **Pin the landmarks:** story rooms and big set pieces sit at guaranteed points in the graph, so the world has a geography.

### 3. Dead vs alive
- **Dead:** a tunnel-digging algorithm produces long empty corridors, stairs into a blank wall, platforms spaced too easily or impossibly, and enemies scattered with no relation to the terrain.
- **Alive:** you enter the prisons. Terrain, traps and lighting were clearly placed by a person, but the links have changed since the last run, a treasure room hides in a new place, and the guards stand in another formation.

### 4. In real games
- *Dead Cells*: *Motion Twin* combined a clear biome graph with handmade rooms full of variable slots (*Combats, Traps, Secrets*), so jumps stay fair while the castle's layout changes. The talk summary says the small team could not make content on the scale of a classic *Castlevania*, so it relied on permadeath ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- *Hades* builds and lights every arena by hand, while a procedural director chooses room order, doors, rewards, enemy sets and story rooms. That is the blend of storytelling and player progress praised in [Hades' Fast-Paced Storytelling](https://www.gamedeveloper.com/design/hades-fast-paced-storytelling).

### 5. In production
In Godot 4, save each room as its own `PackedScene` with a `RoomMeta` data file (`tags`, `difficulty_weight`, `exit_directions`, `spawn_sets`) and draw from a shuffle bag. Write a small automated test that generates 200 maps in a second and fails on an isolated room, a missing breather or a difficulty above the limit.

### 6. Limits
With `< 8` rooms per area and no variation in waves and traps, players know every room by heart after 3 runs. In the other direction, 100 mediocre rooms are much worse than 20 polished ones with swappable traps and waves.

### 7. Taste test
> **Ask:** Does every room look as if a level designer set its jumps, obstacles and traps to the pixel, while order and threats still feel new after 15 runs?
>
> **Reject if:** the algorithm produces meaningless empty corridors or broken jump distances, or the player sees the same room with the same enemies twice in a row.

## 28. Make healing a risk the player times

**Use when:** you are setting heal time and danger so healing does not become a free button.

### 1. Human core
Pausing to eat 14 apples while the boss hangs in the air turns life and death into bookkeeping. Give healing a body: a still pose, a full second, exposed. Now the player watches for the end of an attack and steals the time, and the heal itself becomes the tensest moment of the fight.

### 2. In practice
- **Fit the cast to boss recovery:** set healing between `0.75s` and `1.15s`, matched to major recovery windows or staggers. It should be impossible during continuous attacks and possible for someone who reads the gap.
- **Interrupt fairly:** a hit stops the heal at once, with part of the resource lost or no health gained. You can also let the player dash out at the last moment and give up the heal.
- **Limit it:** `2–5` flasks refilled at save points, or a combat resource charged only by attacking.
- **Confirm completion:** a halo wraps around the hero and closes with a bright flash and a clean tone, so nobody leaves `50 ms` early and wastes the attempt.

### 3. Dead vs alive
- **Dead:** an instant heal that works while running, jumping and swinging. Or a bag screen that stops time so the player can swallow 30 potions in front of the last boss.
- **Alive:** the hero kneels to focus for a full second while the boss comes out of recovery. Light pulses, the heal lands, and the player dashes aside two frames before the axe falls.

### 4. In real games
- *Hollow Knight*: *Focus* holds the hero still for almost a full second and spends a third of the soul on one mask, so finding the safe gap is part of learning each boss, as [The Hypnotizing Simplicity of Hollow Knight's Combat](https://medium.com/@roryhoeschen/the-hypnotizing-simplicity-of-hollow-knights-combat-a60f820fd433) explains.
- *Blasphemous*: with *Bile Flasks*, *The Penitent One* stops to smash the glass on his face, a measured second of weakness inside fights such as *Esdras*. [Boss Design ft. Blasphemous](https://snoukdesignnotes.blog/2021/06/30/boss-design-ft-blasphemous/) shows that *Esdras* recovers quickly from some attacks and leaves no follow-up, so choosing the moment is the skill.

### 5. In production
Add an explicit `HealState` that sets speed to `0`, or to a very slow walk if your game allows it, as *Nine Sols* does. Apply the `hp` gain on a set frame in the `AnimationPlayer`, at `75–85%` of the animation and never on the first frame. For every boss, test that at least one heal can be completed after two distinct major attacks.

### 6. Limits
If a boss's last phase never offers a recovery window of `0.9s`, the heal button is a deadly trap and the system looks broken. Every boss needs deliberate healing gaps. A heal that takes a full `2.5s` is too slow for fast action.

### 7. Taste test
> **Ask:** Must the player wait for a calm moment in the boss's rhythm to heal, and does every boss have at least two clear windows to finish safely?
>
> **Reject if:** players heal at any second while running, without risk, or everyone who tries to heal in front of the boss dies because no window is long enough.

## 29. Reward clean streaks without requiring them

**Use when:** you are adding optional incentives for clean, aggressive play.

### 1. Human core
A new player asks how to survive the room. One who is getting good asks how to cross it untouched. A streak counter gives that second player something to lose: at the fiftieth clean kill, a single mistake will not kill them, but it will break what they built. That tension costs the first player nothing.

### 2. In practice
- **Hitless streak with a real prize:** a small counter in a corner tracks kills without damage. Set thresholds (for example `30` in the first area, `60` in later ones) that open an optional treasure door at the end of the area, with a better weapon and rare resources.
- **Momentum inside the room:** two kills within `3–4` seconds give a light speed boost (`+15%` for `4s`), an automatic weapon charge, or `0.5s` off cooldowns, so the player rushes from one enemy to the next.
- **Notice a flawless boss:** a clear visual flourish, a special weapon or outfit, and an impressed comment from characters at the hub.
- **Break it quietly:** when a hit ends a streak of `>= 20`, play a soft glass crack and a small red flash on the counter only. No scolding.

### 3. Dead vs alive
- **Dead:** a score in the corner climbs to `1,450,800`. It opens nothing, changes nothing, and nobody looks at it.
- **Alive:** you are at 57 clean kills and the door opens at 60. You slow down for a second in front of the last three guards, then take them with surgical care. In the passage, the door opens to festive music and a legendary weapon.

### 4. In real games
- *Dead Cells* puts two optional doors in the passage between areas, a timed door for fast players and a door for 30 or 60 consecutive kills without a hit, which raises tension even in familiar areas. This matches the talk summary's point about rewarding play instead of punishing failure ([The Secrets of Dead Cells' Smart Constraints](https://www.gamedeveloper.com/design/the-secrets-of-dead-cells-smart-constraints-unlocking-the-vault-3)).
- *Hotline Miami* links kill chains to score, grades and aggressive music. *Katana ZERO* rewards a clean room by replaying it as security footage at real speed. *Justin Stander* acknowledges that *Hotline Miami* inspired his game's central structure ([Katana ZERO Developer Justin Stander Interview](https://www.redbull.com/int-en/katana-zero-developer-justin-stander-interview)).

### 5. In production
Add two variables to `RunStats`: `hitless_kill_streak: int`, reset by the `player_damaged` signal, and `momentum_timer: float`, refreshed to `4.0s` on each kill to drive the speed boost. Keep the reward optional. Someone who never opens a clean-kill door must still be able to finish the game and enjoy the whole story.

### 6. Limits
If streak rewards are needed to keep up with the difficulty curve, you punish the players who need help most and widen the gap. Loud countdown timers across the screen turn a game of exploration and story into a cheap race.

### 7. Taste test
> **Ask:** Is there a tangible, optional reason for a skilled player to try a whole area or boss without being hit, with no penalty for a careful one?
>
> **Reject if:** the UI shows a combo or score tied to no reward or movement benefit, or new players feel they must play fast and recklessly to stay alive.

## 30. Offer assist options without shame

**Use when:** you are building assist and difficulty settings.

### 1. Human core
Many people will love your world and characters and still be stopped by a motor impairment, too little time or one boss. "Learn or leave" shuts them out. An easy mode with a chicken hat and a hidden ending mocks them. Keep the original difficulty fierce and honest, then hand over controls that let them reach the last chapter.

### 2. In practice
- **Granular controls instead of easy, medium, hard:** let players change exactly what they need, such as game speed (`10%–30%` slower), damage taken (`-20%` to `-80%`), a wider parry window (`+50 ms`), or optional invincibility for players with a motor impairment.
- **Mercy that grows, by choice:** in roguelites, offer damage resistance that starts at `20%` and rises by `+2%` with each death, up to `80%`.
- **No story penalty and no jokes:** never withhold the true ending, dialogue or core achievements, and never mark the save file. Write a sincere note in the menu that explains the designer's intent and welcomes changes to it.
- **Include visual and haptic comfort:** separate controls for screen shake (0-100%) and flash intensity, full button remapping, and high contrast for combat signals.

### 3. Dead vs alive
- **Dead:** one Story mode turns every enemy into a harmless doll, then locks the ending: "Replay on Standard difficulty to see the conclusion!" An insulting icon sits next to the save name.
- **Alive:** the *Assist Mode* menu says: "This game was designed to be hard. If the difficulty is keeping you from enjoying it, these tools are yours." You turn on the growing *God Mode* or slow time by `15%`, and lose not one line of the story.

### 4. In real games
- *Celeste*: *Maddy Makes Games* offers a detailed *Assist Mode* (game speed, dash count, climbing stamina, invincibility) with a sincere message that respects the game's vision and the player, and keeps *Madeline*'s story open. It matters more in a game whose levels the announcement of [Video: The Level Design of Celeste](https://www.gamedeveloper.com/design/video-the-level-design-of-i-celeste-i-) describes as very hard.
- *Hades*: *Supergiant Games*' *God Mode* gives `20%` damage resistance plus `2%` per death, so anyone can follow *Zagreus* and his family past the combat wall without losing dialogue or an ending. This fits the philosophy in [How Supergiant Weaves Narrative Rewards Into Hades' Cycle of Perpetual Death](https://www.gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death).

### 5. In production
Make one `AccessibilityConfig` resource, read in only three places: (1) a damage multiplier in `PlayerHealth.take_damage()`, (2) an optional `Engine.time_scale` multiplier, which leaves audio speed and music pitch untouched, (3) shake and flash multipliers in `CameraRig` and `HitFlash`. Every setting can be switched at any moment from the pause menu, without a new save.

### 6. Limits
Turning assists on without asking after two deaths can insult a skilled player and make the later win feel fake. Activation is always the player's explicit choice. Assist options are also no excuse for poor balance: the default game must be polished and fair by itself.

### 7. Taste test
> **Ask:** Can a player with a motor difficulty, or stuck on a hard boss, adjust the challenge mid-journey and finish the whole story without mockery or missing content?
>
> **Reject if:** the true ending is closed to assist users, the only choices are two extremes ("impossible" or "boring total immunity"), or there is no option to turn off screen shake and flashes.
