# Psychological horror: gameplay

30 entries. Read the index, then only the entries you need.

| # | Entry | Use when |
| ---: | :--- | :--- |
| 01 | [Let systems produce the scares](#01-let-systems-produce-the-scares) | You catch yourself placing a trigger volume for a jumpscare, or you are starting on the stalker's behavior. |
| 02 | [Put a noise price on every action](#02-put-a-noise-price-on-every-action) | You are setting noise values for footsteps, doors, and locks, before the first level is built. |
| 03 | [Make every gunshot cost the shooter](#03-make-every-gunshot-cost-the-shooter) | You are adding any weapon or spreading ammunition across chapters. |
| 04 | [Hide living things outside the vision cone](#04-hide-living-things-outside-the-vision-cone) | You are tuning camera and light in a top-down or side-view game where the player sees more than they should. |
| 05 | [Run the lights on fuel players can hear](#05-run-the-lights-on-fuel-players-can-hear) | You are designing a generator, a lamp, or any resource that drains over time. |
| 06 | [Make the bag too small on purpose](#06-make-the-bag-too-small-on-purpose) | You are setting the number of carry slots and what the player finds on each run. |
| 07 | [Pulse the tension with safe rooms](#07-pulse-the-tension-with-safe-rooms) | You are placing save points and drawing the tension curve of each chapter. |
| 08 | [Put weight on four actions only](#08-put-weight-on-four-actions-only) | Movement feels too light, or testers complain that the controls are slow. |
| 09 | [Break critical actions into hand movements](#09-break-critical-actions-into-hand-movements) | You are designing a critical action, such as opening a latch or pouring fuel, that happens during a chase. |
| 10 | [Scavenge by day, get besieged by night](#10-scavenge-by-day-get-besieged-by-night) | You are building a hideout to defend, or a time cycle that separates gathering from fortifying. |
| 11 | [Let tools fail after a visible warning](#11-let-tools-fail-after-a-visible-warning) | You are adding durability, batteries, or malfunctions to tools. |
| 12 | [Build puzzles out of the room itself](#12-build-puzzles-out-of-the-room-itself) | You are writing any puzzle or lock, before you add symbols that mean nothing to the people who lived there. |
| 13 | [Make players solve with their back exposed](#13-make-players-solve-with-their-back-exposed) | Players solve your puzzles in comfort because the world has stopped. |
| 14 | [Keep the world running behind the inventory](#14-keep-the-world-running-behind-the-inventory) | You are building the bag and the map and deciding what stops time. |
| 15 | [Make killing cost three times more than evading](#15-make-killing-cost-three-times-more-than-evading) | You are balancing enemy health and loot, or testers are killing everything. |
| 16 | [Loop the map back through familiar corridors](#16-loop-the-map-back-through-familiar-corridors) | You are laying out an area, ordering its locked doors, and planning returns to old corridors. |
| 17 | [Leave bodies that might get up](#17-leave-bodies-that-might-get-up) | You are deciding what happens to an enemy after it falls and when the player returns to the room. |
| 18 | [Keep the player deciding while they hide](#18-keep-the-player-deciding-while-they-hide) | Stealth encounters are turning into waiting inside a closet. |
| 19 | [Turn the moral choice into a physical act](#19-turn-the-moral-choice-into-a-physical-act) | You are writing a moral decision, before you put it in a list of options. |
| 20 | [Curse one treasure in four, visibly](#20-curse-one-treasure-in-four-visibly) | You are placing rare loot or an important key out in the open. |
| 21 | [Make players guess whether it is hostile](#21-make-players-guess-whether-it-is-hostile) | You are introducing a creature whose intent the player should not know right away. |
| 22 | [Keep players near death, rarely dead](#22-keep-players-near-death-rarely-dead) | Testers die in the same place more than twice, or you are designing a mode without death. |
| 23 | [Break the safe room once, late](#23-break-the-safe-room-once-late) | You are thinking of attacking the player in the save room or changing something in it. |
| 24 | [Let the case board change the building](#24-let-the-case-board-change-the-building) | You are designing an evidence board or deduction system that should change the place. |
| 25 | [Choose the ending from quiet habits](#25-choose-the-ending-from-quiet-habits) | You are planning multiple endings and deciding which player behavior to record. |
| 26 | [Let some defeats move the story forward](#26-let-some-defeats-move-the-story-forward) | You are writing what happens when the player loses a signature encounter or a major chase. |
| 27 | [Switch character or tempo before fear goes numb](#27-switch-character-or-tempo-before-fear-goes-numb) | Tension drops in the middle of the game, or you are adding a second protagonist. |
| 28 | [Give players a counter that wears out](#28-give-players-a-counter-that-wears-out) | You are designing a deterrent such as a cross, a torch, or a trap. |
| 29 | [Guide players by sound and landmarks](#29-guide-players-by-sound-and-landmarks) | You are thinking of adding an arrow or objective marker, or testers are getting lost. |
| 30 | [Take things away in the last chapter](#30-take-things-away-in-the-last-chapter) | You are planning the last hour, before you add a stronger weapon or a final boss. |

## 01. Let systems produce the scares

**Use when:** you catch yourself placing a trigger volume for a jumpscare, or you are starting on the stalker's behavior.

### 1. Human core
A player who replays a section learns that the cabinet falls at the second corner, and stops fearing the monster. In a systemic scare, the corridor answers what they did a minute ago: the door left open, the bottle stepped on. Hearing a scratch, they wonder whether they caused it, even in an empty room.

### 2. In practice
- Pick three systems that talk to each other and no more: a light that can go out, sound with a radius, and a stalker that receives both. A fourth waits until these surprise you.
- Give the stalker an annoyance value from 0 to 100. Start with: running step +4, door shoved open +12, gunshot +60, decay of 1 every two seconds. At 70 it enters the corridor, through one of the three vents nearest the sound.
- Cap hand-scripted scares. Start with 3 in the whole game, each with a one-line story reason.
- Log where the stalker appears across ten test sessions. If more than a third land on the same spot, you wrote an event and mistook it for a system.

### 3. Dead vs alive
- **Dead:** a hospital corridor. The door slams behind you and a shadow crosses from right to left. You die, come back, and both happen on the same second.
- **Alive:** you dragged a bed across to block the ward door, and its wheels squealed for four seconds. Nothing happens. A minute later, while you search the drawers, the wheels move on their own.

### 4. In real games
- Creative lead Fredrik Olsson explains that a scripted stalker in *Amnesia: The Bunker* would give away which room it comes out of, and that it rarely appears in the same place. He ties real scares to player actions, so even moving a crate can end badly: [The Making of Amnesia: The Bunker](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/).
- Thomas Grip says Frictional asks whether something is scary before whether it is fun. A Slender Man game frightened him on the way to a house where nothing had happened yet, because his head was doing the work: [Four Ways to Design for Horror](https://www.gamedeveloper.com/design/four-ways-to-design-for-horror-from-i-amnesia-i-dev-frictional-games).

### 5. In production
Make an Autoload called `NoiseBus` with one signal, `noise_made(position, loudness)`. Every door, footstep, and weapon emits it, and only the stalker listens. Place exits as `Marker3D` nodes in a `vents` group and choose by distance plus a random weight from `RandomNumberGenerator`. For testing, log every exit with `FileAccess` and plot the points over the map. One programmer can build this core in days, with no scare `Area3D` at all.

### 6. Limits
A free system can give you twenty empty minutes, or three visits in a row that turn the monster into an annoying neighbor. Add a hidden director that guarantees 90 seconds of space after each encounter and slowly raises annoyance in long quiet stretches. Players who have not linked noise to arrival within the first hour will read the system as bad luck.

### 7. Taste test
> **Ask:** If two players replay the section and behave differently, does the place or timing of the danger change for a reason both can explain?
>
> **Reject if:** more than half of the level's frightening moments hang on one-shot triggers that give the same result every time.

## 02. Put a noise price on every action

**Use when:** you are setting noise values for footsteps, doors, and locks, before the first level is built.

### 1. Human core
Watch someone open a wooden door in a good horror game: they hold their own breath, as if the mic were on. Speed, a broken lock, and a shortcut over shattered glass are all paid for in noise, and the player does not know when whoever heard it will arrive.

### 2. In practice
- Write a noise price list in meters before building levels. Start with: crouch-walk 2 m, walk 5 m, run 14 m, breaking a lock with a rock 22 m, gunshot 60 m. A new action enters the list before it enters the game.
- Change the price by floor: carpet ×0.5, tile ×1, glass or water ×1.8.
- Give every locked door at least two solutions, one fast and loud, one slow and quiet, 15 to 40 seconds apart.
- Delay the reaction 3 to 8 seconds, and open it with a distant sign: a drip that stops, a step on the floor above. In that gap the player decides whether to finish or run.

### 3. Dead vs alive
- **Dead:** you crowbar the pharmacy lock, hear a huge metallic clang, and nothing in the building changes. You break the next two locks at the same pace.
- **Alive:** you hit the pharmacy lock once and it bends without breaking. The groaning in the ceiling pipes stops. A second blow would finish it, or there is a key in a distant office, says the shift note. You raise the crowbar, then lower it slowly.

### 4. In real games
- In *Little Nightmares* the Janitor hunts with his ears and long arms because his eyes are covered, so creaking boards and knocked-over objects are the real danger in his chapter (observed in play). For *Little Nightmares VR*, the Iconik team carried some sounds through vents and small gaps, and made footsteps change with the surface for player and residents alike: [How Little Nightmares VR Is Powered by Unity](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design).
- [Silence Is Scary](https://www.wayline.io/blog/silence-is-scary-sound-design-horror-games) warns that constant music numbs the ear and gives danger away early. Players cannot budget noise under a permanent hum.

### 5. In production
- Store `noise_radius` in a `Resource` file per surface and action, never inside the player script.
- When a sound fires, find listeners with `PhysicsDirectSpaceState3D.intersect_shape` and a sphere of that radius. Halve the value if a wall blocks the `intersect_ray` check.
- Play the audible sound from an `AudioStreamPlayer3D` with `max_distance` close to the logical radius, so the player hears what the monster calculates.
- Add a debug mode that draws the circles on the floor for the level designer.

### 6. Limits
If every action costs the same, crawling is the only strategy and the level becomes two hours of crouching. Leave naturally loud areas (a running generator, rain on a tin roof) where running is free. Do not punish a sound the player could not control, such as bumping a can they had no way to see.

### 7. Taste test
> **Ask:** Does every main room have a fast option that is heard and a slow one that is not, and do their consequences differ?
>
> **Reject if:** the player can run and break locks from the start of the level to its end without changing the behavior of any creature in it.

## 03. Make every gunshot cost the shooter

**Use when:** you are adding any weapon or spreading ammunition across chapters.

### 1. Human core
A player with six rounds walks down the middle of the corridor. A player with two hugs the wall and counts, because they have something to lose. With no weapon they would simply hide. A scarce, loud one keeps asking: now, or save it for something worse? The harshest moment is firing, surviving, and feeling that you lost.

### 2. In practice
- Budget ammunition as a deficit. Start at 0.6 rounds per situation that a round could solve, and check the balance at the end of each chapter. A healthy pocket holds 1 to 4 rounds.
- Give a round three competing jobs: stop the stalker for a moment, break a lock from a distance, blow up a barrel.
- Make the weapon buy a limited delay: 20 to 40 seconds of retreat, then a return that is warier or tougher.
- Slow reloading to 1.5–2.5 seconds per round, interruptible, and never show the count on screen. A player who wants it opens the cylinder and looks.

### 3. Dead vs alive
- **Dead:** the creature comes out of the laundry room. You empty the pistol into it, and it drops an ammo box with the same number of rounds. Your balance has not changed, and neither has your fear.
- **Alive:** you fire your second-to-last round and it backs into the dark, growling. The whole house heard. In front of you is the locked cellar door you meant to open with that very round, and one is left.

### 4. In real games
- Olsson says the team decided early on that bullets in *Amnesia: The Bunker* would not kill the monster, and that after the first shot it would come back needing two. He also describes a hole in a Maintenance wall through which you can hit a lock, and the hesitation over spending the bullet there: [The Making of Amnesia: The Bunker](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/).
- In *Darkwood* a melee weapon must be drawn back before it comes down, so a rushed attack leaves you open (observed in play). An interview with [Artur Kordas](https://culture.pl/en/article/bringing-out-the-fear-in-players-imaginations-a-chat-with-artur-kordas-co-creator-of-video-game) covers how the game's horror rests on what you cannot see. A slow weapon serves that: you face one side and leave the others.

### 5. In production
Write the weapon in Godot as a state machine with five states: `idle`, `aim`, `fire`, `open`, `load_one`. The `open` state shows the real cylinder with its rounds, which replaces the counter. Connect firing to the shared noise event, and have a hit call `retreat(seconds)` on the stalker instead of subtracting health. In Blender, two short animations are enough: opening the cylinder, and inserting one round, repeated as needed.

### 6. Limits
If the weapon never helps, players stop carrying it. It has to save them three or four times, unmistakably. The second failure is an autosave after the last round is wasted in front of a lock that only a round can open. Keep an ammo-free route through every mandatory door.

### 7. Taste test
> **Ask:** After each successful shot, is the player worse off in at least one way they can name?
>
> **Reject if:** killing enemies refunds the ammunition spent or more, or the player finishes the last chapter with full pockets.

## 04. Hide living things outside the vision cone

**Use when:** you are tuning camera and light in a top-down or side-view game where the player sees more than they should.

### 1. Human core
Someone who sees everything from above is not afraid. Keep the camera overhead and pull the knowledge down to eye level: living things appear only inside the cone. Now the player has a back. They turn around every few steps without being told, and pick corners the way people do in a café they do not trust.

### 2. In practice
- Start with a 70 to 90 degree angle and a range of about one and a half room widths. Outside the cone, show walls and furniture desaturated and hide everything that moves.
- Leave a small halo around the feet (half a meter) so the player does not trip on things the character would feel.
- Any creature that enters the blind area within 6 meters must make at least one directional sound every 4 seconds.
- Limit how fast the head turns. Start at 300 degrees per second: quick enough to respond, slow enough that looking around has a price.

### 3. Dead vs alive
- **Dead:** a night forest from above with a circle of light around the hero. You spot the wolf before it spots you, whichever side it comes from, circle it, and hit it.
- **Alive:** the same forest. The cone lights two trunks and a mud path. A branch snaps behind you to the left. You turn and see only a bush shaking. Now the path you were watching is the one at your back.

### 4. In real games
- One of *Darkwood*'s creators explains on [Culture.pl](https://culture.pl/en/article/bringing-out-the-fear-in-players-imaginations-a-chat-with-artur-kordas-co-creator-of-video-game) that the top-down view denied them the solutions of first and third person, so they had to come up with others. Observed in play: trees and walls cut the cone, so everything out of sight is a threat and each trunk is a question.
- The *Little Nightmares* team liked their dollhouse camera because it is limited enough that players never fully understand their surroundings or how close danger is. The article's author finds two arms reaching out of a wall scarier than seeing their owner: [Crafting the Gameworld of Little Nightmares](https://www.gamedeveloper.com/design/crafting-the-bizarre-off-kilter-gameworld-of-i-little-nightmares-i-).

### 5. In production
- In a 2D Godot project, use a `PointLight2D` with a cone texture and `shadow_enabled`, a `LightOccluder2D` on every wall and trunk, and `CanvasModulate` to darken the world.
- Light alone will not hide creatures. Check the angle between the look direction and the creature, cast a `RayCast2D`, and fade `modulate.a` with a `Tween` over 0.15 seconds so nothing flickers at the cone's edge.
- Expose angle and range as `@export` variables the designer can tune during play.

### 6. Limits
Constant turning is tiring on a slow stick or a high-sensitivity mouse, and can cause motion sickness. Crowds break the cone too: five attackers from five sides turn horror into a lottery. Keep it to two, and offer a setting that widens the angle by 20 degrees.

### 7. Taste test
> **Ask:** Do testers look behind them on their own about once a minute in an area with no enemy in it?
>
> **Reject if:** any living thing is visible outside the hero's actual field of view, or a hit lands from behind with no sound before it.

## 05. Run the lights on fuel players can hear

**Use when:** you are designing a generator, a lamp, or any resource that drains over time.

### 1. Human core
A red timer at the top of the screen makes players resent the designer. A generator coughing in a distant room makes them resent their own decision, because they knew it held a quarter tank and left anyway. They leave with a sum in their head, six minutes there and three back, then find one more drawer and steal a minute from the return.

### 2. In practice
- Size the tank so a full fill covers an average trip plus a third. Start with 12 minutes for a trip that needs nine. The spare three are the price of curiosity.
- Warn physically, in stages: at 30% the lamps flicker once every 20 seconds, at 10% the generator changes its sound, and at zero the corridors go dark from farthest to nearest within 5 seconds.
- Provide a portable gauge the player checks by hand, such as a pocket watch or a dial on the can.
- Make darkness change the rules: a bolder stalker, rats closing in, sight limited to two meters.

### 3. Dead vs alive
- **Dead:** "02:00 until power failure" appears with a beep that speeds up. The count ends, the screen goes black, and the checkpoint reloads.
- **Alive:** you are at the far end of the living quarters with a half-full fuel can. The ceiling light sags and recovers. Your watch says two minutes. The generator is four corridors away. The fourth goes dark first, and you hear it.

### 4. In real games
- Olsson says *Amnesia: The Bunker* plays a Shepard tone with the generator, an auditory illusion of a pitch that falls forever. You feel the fuel running out even if you never notice the tone, and it vanishes when the generator dies. From the start, the team was after the moment when the lights go out and you are far from the save room: [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/).
- In *Darkwood* the hideout generator needs gasoline every night, and other jobs need it too, so by day you decide how much light the night deserves (observed in play). On how it relies on imagining what you cannot see, read the interview with [one of its creators](https://culture.pl/en/article/bringing-out-the-fear-in-players-imaginations-a-chat-with-artur-kordas-co-creator-of-video-game).

### 5. In production
- Make the generator one node that owns `fuel_seconds` and drains it in `_physics_process`.
- Sort corridor lamps into groups `ring_1` to `ring_4` by distance. When fuel runs out, a `Tween` lowers their `light_energy`, with a `tween_interval` of one second between rings.
- Play the generator from an `AudioStreamPlayer3D` and slide `pitch_scale` from 1.0 to 0.86 over the last tenth of the tank.
- Save the fuel value, or players will find that reloading fills the tank for free.

### 6. Limits
Fuel becomes housework when refills are frequent, close, and safe: every four minutes you go back, pour, and leave. If testers sigh instead of tensing up, refill less often and add distance. A player with no fuel in the dark needs a small guaranteed source within crawling reach.

### 7. Taste test
> **Ask:** Can the player estimate how much light is left by looking and listening inside the world, with no number on screen?
>
> **Reject if:** running out of fuel reloads the game straight away, or dims the picture without changing how any threat behaves.

## 06. Make the bag too small on purpose

**Use when:** you are setting the number of carry slots and what the player finds on each run.

### 1. Human core
Before leaving the safe room, the player rearranges six items for the fourth time. If I take the pistol there is no room for the key, and if I leave it, what if that thing is on the stairs? Nobody worries about 34.5 of 50 kilograms. Everyone worries when they find medicine with their hands full.

### 2. In practice
- Start with six slots, and let essential tools eat into them. A player with a weapon and a healing item leaves with three empty slots or fewer.
- Design each run outside the shelter to offer 5 useful things for three spaces. List them in the level document and check that at least two of them hurt to leave.
- Keep an item where it was left and mark it on the map.
- Loosen the limit once or twice in the whole game (two extra slots) as a big event, placed before a chapter that adds more keys, never after it.

### 3. Dead vs alive
- **Dead:** a grid of forty slots. At the end of the boiler room corridor you find a fuse and take it without thinking, with everything else on the shelf. Later you spend three minutes deleting rusty pipes.
- **Alive:** the end of the boiler room corridor, all six slots full, the fuse on the shelf. You could inject your last healing item while healthy, drop the rounds, or make two trips. You hear a cough while you work it out.

### 4. In real games
- A [Game Studies](https://gamestudies.org/2502/articles/kalmanlehto/) paper observes that playing *Signalis* as a fighter means giving up limited slots to weapons and ammunition, so the player goes back and forth between places to collect keys. Courage costs distance, which makes the six slots a tactical decision.
- The *Crow Country* team handles scarcity from the other side. Healing items turn up in trash cans and vending machines when you carry none, so players worry about running out without doing so: [Interview: SFB Games](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country).

### 5. In production
- Represent the bag as a fixed-length array of `ItemData` (a `Resource`) instead of a growing list.
- Build the UI as a `GridContainer` of six buttons, reachable by stick through `focus_neighbor_right` and its siblings.
- Save items left in the world in a dictionary keyed by node path so they survive scene changes.
- Before approving a level, run a script that prints the mandatory items, the slots, and the minimum number of trips. Over three trips for one puzzle, the limit has become a walking tax.

### 6. Limits
The dilemma collapses when the way to the storage box is free of danger. The player walks it three times, bored, and calls the game slow, and they are right. It also collapses when a mandatory flashlight holds a slot the player can never free. Leave such a slot out of the count.

### 7. Taste test
> **Ask:** Did the tester leave something useful behind at least once per chapter, and could they explain why?
>
> **Reject if:** the player leaves the shelter with the same load every time, or fills the bag without having to weigh one thing against another.

## 07. Pulse the tension with safe rooms

**Use when:** you are placing save points and drawing the tension curve of each chapter.

### 1. Human core
When the save room door closes, the player lets out a breath they did not know they were holding. Nerves go numb like a hand in cold water, and after fifteen minutes of constant strain a third monster makes no difference. Two minutes in a warm room give the feeling back so it can be lost again.

### 2. In practice
- Start with 8 to 12 minutes of tension against one and a half to three minutes of calm. Draw the curve on paper per chapter, and never let two consecutive peaks run past fifteen minutes without a dip.
- Give the safe room a signature of three signs that appear nowhere dangerous: one light color, one short quiet piece of music, and the sound of a heavy door closing.
- Put work for the hands in it: a storage box, a map on the wall, something to repair. A player with nothing to do leaves after ten seconds, still tense.
- Two meters outside the door, leave one fresh sign of danger, such as a drag mark that was not there on the way in.

### 3. Dead vs alive
- **Dead:** the save room in the abandoned hotel has the usual moldy walls and tense music, with "Safe Place" written above the typewriter. The player saves in two seconds and leaves.
- **Alive:** the receptionist's room: a kettle on a small stove, a radio murmuring an old song, a folded blanket. The bolt slides shut and the rain fades. When you reach for the handle, you notice you do not want to go.

### 4. In real games
- Olsson enjoys a scene that recurs in recordings of *Amnesia: The Bunker*: after the chapel area in Maintenance, players run to the safe room, shut the door, and take a deep, audible breath, as if it were their first in a while: [The Making of Amnesia: The Bunker](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/).
- Kyle Rowley of the *Alan Wake 2* team describes the same principle: use distance and time to build anticipation, then open a release valve. Build nonstop and the player stops feeling it: [The Art of Horror](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/).

### 5. In production
- In Godot, create an audio bus called `Outside` with an `AudioEffectLowPassFilter`. When the shelter door closes, use a `Tween` to drop `cutoff_hz` from 20000 to 500 over one second, so the world moves behind a thick wall.
- Use only two light sources: a warm `OmniLight3D` near the worktop, and a cold line under the door as a reminder of what waits.
- Build the room as one inheritable scene, then change three personal objects in each copy to show who used to sleep there.

### 6. Limits
Too many shelters kill the effect. With less than four minutes between two safe rooms, calm means nothing, and players go out for one task and come back to save. The opposite fails too: one distant shelter plus a quick death costs fifteen minutes, and the player quits angry.

### 7. Taste test
> **Ask:** With eyes closed, does the player know from sound alone that they have entered a safe place?
>
> **Reject if:** there is no audible or visible difference between the safe room and the corridor next to it, or testers leave it within twenty seconds every time.

## 08. Put weight on four actions only

**Use when:** movement feels too light, or testers complain that the controls are slow.

### 1. Human core
Unlocking your front door is hard with a shaking hand. Intentional friction gives the character's body that weight: a shoulder against a rusty door, a pistol that does not settle at once. Aim for weight players can plan around, so they say "I started too late" and never "the buttons don't work."

### 2. In practice
- Respond immediately, finish slowly. The shoulder starts moving two to four frames after the press, and the action completes 0.4 to 0.9 seconds later (reloading runs longer).
- Put the weight on four actions: a full turn (0.5 s), opening a door (0.8 s), steadying the aim (0.7 s), and loading one round (1.5 s, the fast end of entry 03's range). Keep all other movement light.
- Allow canceling up to the midpoint. After that the player is committed, and that is the frightening part.
- Add help nobody notices: a slight pull toward the door handle within 15 degrees, and a small path correction on narrow ledges.

### 3. Dead vs alive
- **Dead:** you reach the sterilization room door with the nurse a few meters behind. You press the button, the door opens instantly, and you slide through like a ghost.
- **Alive:** the same door, the same nurse. Your shoulder moves it a few inches and it groans. Her heels click on the tile. Half open is enough for your body. You squeeze through, then find you have to push it shut from the other side.

### 4. In real games
- The *Little Nightmares* team found narrow beams hard to control precisely and added two hidden systems. Jump Alignment nudges jumps toward the target, and Beam Alignment keeps the girl on the beam while the general direction is right, though she can still fall: [Crafting the Gameworld of Little Nightmares](https://www.gamedeveloper.com/design/crafting-the-bizarre-off-kilter-gameworld-of-i-little-nightmares-i-).
- An [analysis of Steam reviews](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) classes forced slow walking and disabled sprinting during story scenes as padding, next to complaints about bad controls in games with excellent ideas.
- In *Crow Country*, Mara's body stays planted while she aims, so raising the gun is a decision to stop fleeing (observed in play).

### 5. In production
- Build the heavy actions as `AnimationPlayer` clips with a Call Method Track that marks the `commit()` moment. Before it, the script accepts a cancel.
- For turning, use `rotate_toward` on the body angle with a fixed maximum speed, and let the camera lead the body by a tenth of a second so it does not read as input lag.
- Keep the four durations in one resource called `FrictionProfile`, and try two versions on testers the same day.

### 6. Limits
Weight becomes an insult when it outlives its reason: a slow door in an empty corridor, on the twentieth crossing. Cut the time of doors already opened to a quarter. Beware high friction combined with one-hit deaths: players blame their hands once, and after that they blame you.

### 7. Taste test
> **Ask:** After losing, does the tester describe the mistake as something they did ("I pushed too late")?
>
> **Reject if:** more than a tenth of a second passes between the press and the first visible movement, or an action has a time cost the player cannot cancel at any stage.

## 09. Break critical actions into hand movements

**Use when:** you are designing a critical action, such as opening a latch or pouring fuel, that happens during a chase.

### 1. Human core
People untie a practiced knot in five seconds. When the place shakes, they forget which end to pull. When a door takes three movements (lift the latch, slide it, push), fear shows: the player pushes before lifting and hears the metal bounce back.

### 2. In practice
- Break up five actions and no more: the latch, pouring fuel, starting the hand-cranked flashlight, wrapping a bandage, turning a valve. Each has two to four steps.
- Teach each action twice in a quiet place before asking for it under pressure. The third time comes with the danger ten seconds away.
- Match each step to a similar movement: pulling back on the mouse or stick, a sustained hold, a rotation. Avoid button mashing, which people do with an empty head.
- Make mistakes audible and recoverable: a latch pushed before it is lifted clangs and costs a second, then you continue from where you were.

### 3. Dead vs alive
- **Dead:** "Press E to start the generator." A circular bar fills in three seconds while you watch it. The thing behind you waits for it to finish.
- **Alive:** you unscrew the tank cap and set it on the floor. You lift the can, and the fuel pours as fast as you tilt. A step behind you. You tilt further and half of it spills on your shoe. Now you have to pull the starter cord, and you have forgotten the cap.

### 4. In real games
- Thomas Grip says *Amnesia* began from two of the simplest decisions, first person and physics-based interaction, and that the other mechanics were added to serve the emotional goal: [Four Ways to Design for Horror](https://www.gamedeveloper.com/design/four-ways-to-design-for-horror-from-i-amnesia-i-dev-frictional-games). Anyone who has dragged a closet door shut on themselves with the mouse knows why.
- In its five pillars for *SOMA*, Frictional writes that a puzzle always comes out of the story, and that solving it makes the player a participant in a narrative scene: [The Five Foundational Design Pillars of SOMA](https://frictionalgames.com/2013-12-the-five-foundational-design-pillars-of-soma/). For the hand, that means every step you split out says something about the place where the machine was made.

### 5. In production
- In Godot, read `InputEventMouseMotion.relative` while the object is held and convert it to a progress value between 0 and 1 that drives an `AnimationPlayer` clip through `seek`, so the hand on screen follows the player's.
- Use `RigidBody3D` with `HingeJoint3D` for doors that need free pushing, and one simple value for latches. Full physics on a small latch brings more bugs than fear.
- Offer an accessibility option that turns every movement into a button hold of the same duration.

### 6. Limits
This fails when applied to every drawer and door. After two hundred handles, the player hates the one that mattered. It also fails on a gamepad if it was designed for the mouse and ported unchanged. Test both devices in the first week, because fixing it later means redoing all the animation.

### 7. Taste test
> **Ask:** Does the tester perform the action more slowly or with more mistakes when danger is near, though its conditions have not changed?
>
> **Reject if:** the critical manual task takes one press and a progress bar, or needs on-screen instructions during the chase.

## 10. Scavenge by day, get besieged by night

**Use when:** you are building a hideout to defend, or a time cycle that separates gathering from fortifying.

### 1. Human core
This loop uses the old unease about sunset. By day you are a thief in someone else's forest, choosing how greedy to be. At night your house is what gets searched. Every plank protecting you is one you carried instead of medicine.

### 2. In practice
- Start at 10 minutes of day to 4 minutes of night. Each night minute feels like three.
- Share daytime resources between attack and defense: wood boards a window or builds a trap, fuel runs the light or the saw. No separate "night materials."
- Write 12 night events drawn by weight, a third of which do not attack: a knock and then silence, a chair that moved, a light passing behind the curtain. One night in five, nothing should happen.
- Signal dusk in three steps over the last two minutes: the color of the light, then the birds going quiet, then a distant bell.
- Reward dawn with something small and tangible, such as a visitor who barters.

### 3. Dead vs alive
- **Dead:** night falls and "Wave 3" appears. Twenty enemies run at the farmhouse door while you shoot from the roof. Then the upgrade screen opens.
- **Alive:** night falls at the farm. You boarded two windows out of three. From your corner you can see the door and the open window. Something walks on the roof, stops above your head, and does not come down. You think about the plank you left by the well.

### 4. In real games
- *Darkwood* is built on this split: scavenging by day, and nights in a hideout whose windows you board and whose doors you block with furniture. Surviving earns reputation with the trader in the morning (observed in play). One of its creators says on [Culture.pl](https://culture.pl/en/article/bringing-out-the-fear-in-players-imaginations-a-chat-with-artur-kordas-co-creator-of-video-game) that players often mention its lack of cheap tricks and jumpscares.
- Other phases work too. The *Little Nightmares VR* team describes levels that move between quiet stretches of discovery and puzzles and intense sections of deadly hide-and-seek with the residents: [80.lv](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design).

### 5. In production
- Use one manager, `DayCycle`, that emits `dusk_started`, `night_started`, and `dawn`. In 2D, animate the `CanvasModulate` color. In 3D, animate the `DirectionalLight3D` rotation and the fog density in `WorldEnvironment`.
- Store night events as `Resource` files with a weight, the first night allowed, and a spatial requirement (an open window, for example). Draw with `RandomNumberGenerator` and remove what you draw until the list is empty, then refill it without the last event drawn, so nothing repeats two nights running.
- A plank on a window is a `StaticBody2D` node, hit points, and three damage sprites, no more.

### 6. Limits
Night dies when the player finds the perfect corner and stands there. Add a reason to move inside the hideout, such as a lamp that goes out or a noise in the cellar. Day dies when it hardens into a schedule. If a tester repeats a route three days in a row, change what is on it.

### 7. Taste test
> **Ask:** Can the player connect what happened tonight to a specific decision they made that day?
>
> **Reject if:** night is enemy waves with rising numbers, or nothing about the siege changes when the player skips fortifying altogether.

## 11. Let tools fail after a visible warning

**Use when:** you are adding durability, batteries, or malfunctions to tools.

### 1. Human core
Anyone who has driven an old car has patted the dashboard and asked it for one more trip. A tool that might fail you becomes a character. The betrayal only works if you saw it coming and gambled: the flashlight blinked twice before you went in. When it breaks, you are angry at yourself first.

### 2. In practice
- Use four visible states instead of a percentage: sound, tired, damaged, about to go. Each one changes how the tool looks or sounds.
- Never allow failure from the first two states. Start the third at a 5% chance per use and the fourth at 30%.
- Make failure a stumble before it is a break: a jammed round that takes a second and a half to clear, a flashlight that dies and returns after a shake.
- Let repairs consume a contested resource, in one place only. Start with one repair per 25 minutes of play.

### 3. Dead vs alive
- **Dead:** an axe with 100 durability. After forty swings it vanishes from your hand and a message says "Weapon broken." You open the menu and equip an identical second axe.
- **Alive:** the axe head has been loose since last night, and every swing ends in a faint rattle. You spent the wire that could have bound it on the hideout door. On your second swing in the corridor, the head flies off into the water.

### 4. In real games
- The *Amnesia: The Bunker* team fell for the dynamo flashlight as soon as they found the idea. Olsson calls World War I technology both a blessing and an obstacle, because new mechanics are hard to find inside that limit: [The Making of Amnesia: The Bunker](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/). In play, a noisy cord charges it, so renewing your light gives you away.
- *Darkwood* weapons wear out with use and are repaired at the workbench with materials other needs compete for (observed in play).
- On how much randomness players tolerate, Thomas Grip's answer about monster behavior in *SOMA* applies: too mechanical is boring, too random is a fog nobody can read, so aim for strict rules that look foggy: [The Tricky Design Problem of SOMA's Monsters](https://www.gamedeveloper.com/design/the-tricky-design-problem-of-i-soma-i-s-memorable-monsters).

### 5. In production
Keep the four states as an `enum` in the tool's resource, each pointing to its own material and sound. In Blender, build one model with three small additions (tape, a crack, a tilted head) and toggle them with `visible`. For the flashlight flicker, read a `Curve` with `sample` and multiply it into `light_energy`. Roll the result one use ahead and store it, so an honest warning sound can play before the failure.

### 6. Limits
This collapses if the game seems to choose the worst moment on purpose. A flashlight that dies whenever the monster appears is a funny alarm by the third time. Tie failure to condition alone and never pass it the danger state. It also fails in a game with many tools, since nobody bonds with axe number nine.

### 7. Taste test
> **Ask:** At the first malfunction, can the tester name a sign they saw or heard before it?
>
> **Reject if:** a tool breaks from a state that looks sound, or the player replaces it with an identical copy in under a minute.

## 12. Build puzzles out of the room itself

**Use when:** you are writing any puzzle or lock, before you add symbols that mean nothing to the people who lived there.

### 1. Human core
Ask of every puzzle who put it here, and why. If the answer is the designer, the player is solving a puzzle magazine. A good horror puzzle makes you look for a long time at a room you wanted to leave fast. You study one dustless shelf and forget to look behind you.

### 2. In practice
- Write a two-line biography for each puzzle: who made the barrier, and what it protected in ordinary life. A pharmacist afraid of one employee fitted the medicine cabinet lock.
- Put the clue within two rooms of the solution in 80% of puzzles, so players recall a place instead of searching a building.
- Use the place as the key: a window's direction, the number of steps on a staircase, a column's shadow under a certain light. At least one puzzle in three is solved by standing in the right spot.
- Mark which puzzles are required and which are optional. Getting lost in a side puzzle eats the fear.

### 3. Dead vs alive
- **Dead:** a morgue door with a marble panel of a sun, a moon, and a star. A note on the floor: "The sun follows the moon when the star weeps." You try six combinations and it opens.
- **Alive:** the morgue door has a four-digit lock. One name on the shift board is violently crossed out, and that man's locker has a sticker from a girl's birthday. Her date opens the door, and you see why he came here at night.

### 4. In real games
- SFB Games say the puzzles in *Crow Country* exist to send the character between rooms and into real contact with the world: touching, pushing, pressing buttons, even kicking. The answers to the arcade's mermaid quiz are correct as of 1990 specifically, so the puzzle lives in the story's time: [Patch Magazine](https://patchmagazine.co.uk/blogs/features/interview-sfb-games-developer-of-crow-country).
- In another interview they call it a puzzle game at heart, with a map that shows which puzzles are required and which are optional secrets: [Source Gaming](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/).
- In *Silent Hill 2* you set the hands of an old clock in an apartment and discover it was hiding a hole in the wall that leads to the other side (observed in play).

### 5. In production
Before any script, take a printed map of the room and draw the clue, the lock, the line between them, and what the player sees on the way. In Godot, make each inspectable piece an `Area3D` that points to one text resource, and place a second, fixed inspection `Camera3D` near details that must be read. Store the answer in a resource outside the scene, so the writer can change it when a character's dates change.

### 6. Limits
Bury the only clue in crowded furniture and the room becomes a pixel hunt. Give every important clue in two forms, written and visual. A puzzle built on local cultural knowledge needs an in-game alternative, or it breaks in translation.

### 7. Taste test
> **Ask:** If you moved this puzzle to another room in the game, would its meaning or its solution break?
>
> **Reject if:** it uses symbols or colors that had no place in the residents' lives, or can be solved entirely from a pop-up window without looking at the room.

## 13. Make players solve with their back exposed

**Use when:** players solve your puzzles in comfort because the world has stopped.

### 1. Human core
Read a seven-digit number aloud while someone walks slowly behind your chair. People focus badly on small things while they are watching their back, and an exposed puzzle needs both. The player almost knows the code already. What they are working out is how many more seconds they can keep their back to the door.

### 2. In practice
- Give each puzzle one exposure currency: a light burning down, a sound that carries, a slot taken up, or an unguarded back. Two at once confuse people.
- Once the idea is understood, solving should take 20 to 45 seconds. Less does not frighten, and more is a punishment.
- Allow interruption and keep partial progress: three digits out of five stay set if you run and come back.
- Place the puzzle so the player can see one entrance and cannot see the second.

### 3. Dead vs alive
- **Dead:** you open the radio set in the broadcast room. The game freezes and a full interface appears with a waveform and a dial. You solve it at your leisure, drinking your tea, while the world politely waits.
- **Alive:** you turn the radio's dial in the broadcast room and static fills the place. At 88 a woman's voice is counting numbers. You need the set quiet to hear the corridor, and loud to hear the fourth number. You turn it down a little and miss the number.

### 4. In real games
- A [Game Studies](https://gamestudies.org/2502/articles/kalmanlehto/) paper notes that puzzles in *Signalis*, including door codes and radio frequencies, each have one solution, and that finding the clues takes attention to the environment, reading documents, and listening to characters' monologues. That attention is withdrawn from the player's caution.
- Some *FAITH* players ask for written translations of the demon voices. Airdorf prefers to leave them unclear, because thinking you heard words in the static is disturbing in itself: [Game Developer interview](https://www.gamedeveloper.com/design/faith-the-unholy-trinity). Each extra listen is an extra stop where you do not want to stand.
- In *Amnesia: The Bunker* locker codes are random on every playthrough, and you have to find the body carrying the right tag: [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/). The way to the number is the price.

### 5. In production
- Build the interface in the world: a 3D model the `Camera3D` approaches with a `Tween` over 0.4 seconds, with 30% of the frame left for the room behind it. Never pause with `get_tree().paused`. The exit button works at once from any step.
- For a radio frequency, play two synchronized tracks (static and message) in `AudioStreamPlayer3D` nodes and balance `volume_db` between them by distance from the right frequency.
- Tell the noise system that the set emits a continuous sound whose radius follows its volume.

### 6. Limits
Pressure kills a puzzle that needs new thinking. Players who do not have the idea yet die three times, then open a walkthrough. Split the stages: understanding somewhere quiet, execution somewhere exposed. Give players with hearing loss a visual alternative for every spoken number.

### 7. Taste test
> **Ask:** Did the tester leave the puzzle unfinished at least once to look around or run, then come back to complete it?
>
> **Reject if:** the world stops completely during solving, or the puzzle restarts from zero after every interruption.

## 14. Keep the world running behind the inventory

**Use when:** you are building the bag and the map and deciding what stops time.

### 1. Human core
The pause button is the closet where players hide from your game. When things get tense they open the bag, everything freezes, and they take their time. Take that closet away and they open the map with one hand on the movement key, look for three seconds, and look up again, like someone reading a street sign after midnight.

### 2. In practice
- Split interfaces into two layers and never mix them: live (bag, map, weapon check) while the world runs, and dead (settings, save, quit, long notes) while it is stopped.
- Keep at least 35% of the screen open to the world in a live interface, and lower the interface's sound, never the sound of the place.
- Get every common sorting action under two and a half seconds in experienced hands. Pressure comes from the danger, never from tangled menus.
- Put the map somewhere physical at first, such as a board on the shelter wall, so the player memorizes the route before leaving.

### 3. Dead vs alive
- **Dead:** you hear crawling in the vent and press TAB. The sound freezes halfway. You craft a bandage, load the pistol, read the medicine's description, then return to the same second fully prepared.
- **Alive:** you hear crawling in the vent. You open the bag on your thigh and look for the bandage while the crawling continues. You wrap it once and stop, because the sound has stopped. You close the bag quietly with the bandage half wrapped.

### 4. In real games
- Olsson describes a common situation in *Amnesia: The Bunker*: you are behind a shelf, the stalker is approaching, and you wonder whether you loaded the bullet you found. You have to take out the gun, look in the cylinder, and put it back, all of it dynamic and unscripted: [The Making of Amnesia: The Bunker](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/).
- A [Game Studies](https://gamestudies.org/2502/articles/kalmanlehto/) paper details the statistics of *Signalis* and notes that active play time excludes menus, inventory, and notes. That opposite choice is legitimate: a game that gets its pressure from scarce slots can leave the menu calm.
- In *Alan Wake 2* the world continues while the inventory is open, so you learn to sort it before entering the forest (observed in play).

### 5. In production
- Use `get_tree().paused` only for the dead layer, and set its menu's `process_mode` to `PROCESS_MODE_WHEN_PAUSED`.
- Make the live bag a `Control` scene inside a `CanvasLayer`, or better, two 3D hands opening a real bag. While it is open, allow slow walking and block running.
- Log how long each bag opening lasts in tests. If the median is above eight seconds, fix the interface before you blame the player's nerve.

### 6. Limits
Long notes do not survive this system. A player hit from behind mid-letter stops reading letters. Move any text over forty words into the dead layer, or place it somewhere guaranteed quiet. Players with slower motor control need an option that slows time in the bag to a quarter, in the settings from day one.

### 7. Taste test
> **Ask:** Does the tester pick a place to retreat to before opening the bag or map?
>
> **Reject if:** the player can heal, reload, or plan while the monster stands frozen a meter away.

## 15. Make killing cost three times more than evading

**Use when:** you are balancing enemy health and loot, or testers are killing everything.

### 1. Human core
You close a door in something's face, lean on it, and hear it pound and then lose interest. It is still there, which is why the door matters. Clearing every room turns the haunted house into a task list. When killing costs more than passing, they think like clever prey: where does it stand, which door creaks?

### 2. In practice
- Price killing and passing in one common value for every encounter. Start at a threefold gap: killing the nurse costs 3 rounds, most of the 1 to 4 that entry 03 leaves in the pocket, and a mistake while slipping past costs one bandage, worth about one.
- Give each enemy one behavioral gap that observation reveals: it stops at mirrors, cannot open doors that pull, follows the latest sound.
- Make doors and obstacles into tools: a chair under the handle delays 12 seconds, a toppled shelf 6.
- Never reward a kill with loot. Reward a clean evasion with information, such as seeing where the thing came in.
- Leave one or two enemies per area that are worth killing because your route passes them five times.

### 3. Dead vs alive
- **Dead:** three creatures in the dining hall of the maternity hospital. The next door stays locked until all of them die. You circle the table, shoot, and circle.
- **Alive:** three in the dining hall. You know the long-armed one goes to any sound. You throw a plate into the kitchen, wait for it to pass, and crawl along the wall. The door opens inward, and a chair is blocking it.

### 4. In real games
- According to a [Game Studies](https://gamestudies.org/2502/articles/kalmanlehto/) paper, the options against enemies in *Signalis* are sneaking, fighting, and fleeing. Elster stays undetected if she keeps her distance or leaves the line of sight, while running or shooting draws in those nearby.
- After *SOMA*, Thomas Grip said the direction he wanted next was a player who is active in the encounter and able to make plans. He cited the tools for luring the creature in *Alien: Isolation*, while avoiding fighting it or looking it in the face so that part of it stays unknown: [The Tricky Design Problem of SOMA's Monsters](https://www.gamedeveloper.com/design/the-tricky-design-problem-of-i-soma-i-s-memorable-monsters).

### 5. In production
- Prepare a table with four columns for every encounter: rounds to kill, seconds to pass, chance of being hit, what stays behind you.
- Give the enemy a `NavigationAgent3D` and a few states: wander, listen, chase, lose track.
- To block a door, temporarily disable its `NavigationLink3D` instead of rebaking the mesh. The player hears the enemy take a longer way around.
- Lose track after 7 seconds without sight, with a search movement readable from a distance.

### 6. Limits
If running straight ahead beats every enemy, the game becomes a sprint between save points. Narrow the corridors at chosen spots so passing takes timing. At the other extreme, an enemy that never loses track makes evasion an illusion, and the player goes back to emptying the pistol.

### 7. Taste test
> **Ask:** Does an experienced player who avoids most enemies finish the chapter with more resources than one who killed them?
>
> **Reject if:** even one door on the main path opens only when everything in the room is dead, or any enemy drops a resource when it dies.

## 16. Loop the map back through familiar corridors

**Use when:** you are laying out an area, ordering its locked doors, and planning returns to old corridors.

### 1. Human core
By your seventh trip through the second-floor corridor, you know the green door is always closed. Then you find it ajar. A new place cannot frighten you that way, because it has no past with you. A looping map buys that memory cheaply: build fewer rooms, and let players live in them.

### 2. In practice
- Build the area around one hub the player returns to 5 to 8 times, with three arms that each end at a door opening from the inside toward the hub.
- Open a shortcut every 15 to 20 minutes. A trip of two and a half minutes becomes twenty seconds, and the house seems to fold.
- Change at least one thing in every corridor between the third visit and the fifth: an enemy moved, a light went out, furniture shifted. Keep the changes in a table.
- Give each arm its own floor, sound, and ceiling height, so the player knows where they are before opening the map.

### 3. Dead vs alive
- **Dead:** the abandoned girls' dormitory: twelve identical corridors from one asset pack, a colored card for each door. After the last door you walk the whole way back, because the exit is at the start.
- **Alive:** the same dormitory with four corridors. After half an hour in the washrooms and the cellar, you push a heavy door and find yourself behind the supervisor's desk, where you began. The lamp you left on is off.

### 4. In real games
- The *Crow Country* developers compare exploring their park to *Resident Evil*: going back and forth, opening every door until you can reach every room. They name the mansion and the police station as meaningful places that stay in memory and that players enjoy spending time in: [Source Gaming](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/).
- A [Game Studies paper](https://gamestudies.org/2502/articles/kalmanlehto/) describes the maps of *Signalis* as interconnected, with doors to unlock and one-way shortcuts that give several routes. With a small bag, you count each shortcut in enemies you will not pass again.
- In *Silent Hill 2* you return to Brookhaven Hospital after it changes into a rusted version of itself, and what you memorized about the building works against you (observed in play).

### 5. In production
Start on paper: circles for rooms, lines for doors, an arrow on each one-way door. Move it into Godot's `AStar2D`, where `connect_points` allows one-way links, and print the path length from every room to the shelter before and after each shortcut opens. A gray Blender blockout is enough to test the loops before any texture exists. Drive corridor changes with a `visit_count` dictionary that loads the right furniture version on entry.

### 6. Limits
Backtracking becomes padding when the corridor is still empty and unchanged on the sixth visit. If you cannot change it, shorten it. A player who comes back after a week needs a map that marks the locked doors they have touched, or they will spend half an hour trying handles and quit.

### 7. Taste test
> **Ask:** After an hour, can the tester roughly draw the area from memory and name one place in it that changed?
>
> **Reject if:** the player passes through a corridor more than four times and no danger, light, or route in it changes.

## 17. Leave bodies that might get up

**Use when:** you are deciding what happens to an enemy after it falls and when the player returns to the room.

### 1. Human core
In most games the body disappears, and your guilt and fear go with it. Here you glance at it on the way out and look longer on the way back. Was its arm under its body before? That doubt is harsher than the fight, because you will have to step over this thing carrying the key.

### 2. In practice
- Give every downed enemy three states: still, stirring, rising. Start with a possible return 6 minutes after the fall, and only if the player has left the room once.
- Provide a rare permanent finisher: something that burns, in a quantity of about a third of the number of enemies. The player chooses who deserves it by the route still ahead.
- Show a sign before the rise: a twitching finger, a stain that spread, a head facing another way. Whoever watches is rewarded.
- Make the one who rises slightly different, slower and fiercer for example, so the fight is not a rerun.

### 3. Dead vs alive
- **Dead:** you drop the jailer in the cell corridor. The body fades into black smoke and +50 XP appears. An hour later a new jailer spawns on the same spot because the scene reloaded.
- **Alive:** you drop the jailer in the cell corridor, face to the wall. Ten minutes later you come back with a plank filling both hands, and it is facing the ceiling. You have one flare, and you will pass here two more times.

### 4. In real games
- In *Signalis* fallen enemies get up after a while unless you burn them with scarce thermite flares that take a place in your bag (observed in play). [Game Studies](https://gamestudies.org/2502/articles/kalmanlehto/) notes that the exploration style requires killing enemies to search every room. So curiosity is what plants bodies along your way back.
- A body that never moves has a job too. For the exploration mode of *Crow Country* the team removed the enemies but laid dead versions of them on the ground, because the story refers to them: [Source Gaming](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/).

### 5. In production
- Do not `queue_free` an enemy when it falls. Move it to a `downed` state, disable its collision, and save its position, pose, and time of fall in a global dictionary keyed by enemy ID.
- On entering the room, compute the elapsed time and decide the state. Never leave a `Timer` running in an unloaded room.
- In Blender, prepare four fallen poses per enemy, with only a turn of the head between the first and second. Swapping poses in an empty room is cheaper than animation and hits harder.
- Burning is `GPUParticles3D` plus a black `Decal` that stays.

### 6. Limits
If killing seems useless, players abandon it along with half of your systems. A fall must buy enough time to finish a clear task in the area. It also collapses when everyone rises together on your return, which looks like a level refill. One in three is enough to cast doubt on the rest.

### 7. Taste test
> **Ask:** Does the tester change their route or slow down near a body they dropped themselves?
>
> **Reject if:** bodies disappear automatically, or an enemy rises in front of the player with no sign they could have noticed earlier.

## 18. Keep the player deciding while they hide

**Use when:** stealth encounters are turning into waiting inside a closet.

### 1. Human core
The first closet is great: you look through the crack with your pulse in your ears. The tenth is a waiting room, and the player takes out their phone. Hide-and-seek is fun when you change places as the counting gets closer. Leave something to decide every few seconds: slip under the bed, throw something, risk the door.

### 2. In practice
- Put a natural time limit on every closed hiding place. Start with 15 seconds before breathing becomes audible. After that they move, or hold their breath at a cost.
- Place at least three pieces of cover in every encounter room, 2 to 4 meters apart, so crossing takes two steps of timing.
- Build detection as a value that accumulates from light, distance, and movement. Show it through the enemy's behavior (it slows, it tilts its head) and never as an eye icon on screen.
- Give the player two actions inside a hiding place: a peek through the crack that raises the risk slightly, and a small throw that redirects the search.

### 3. Dead vs alive
- **Dead:** the cook enters the storeroom. You press E at the cupboard, watch a circle fill for forty seconds while he walks a fixed line, and press E again.
- **Alive:** the cook enters the storeroom and you are behind the flour sacks. He opens the cupboard first. When he turns his back you slip under the table and leave a white footprint. He stops. He looks at the floor. The door is three meters away.

### 4. In real games
- Olsson says the *Amnesia: The Bunker* team asked of every new mechanic whether sitting under the table was still the solution. They wanted the answer to be no, because the generator's limited time pushes you out: [The Making of Amnesia: The Bunker](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/).
- The *Little Nightmares VR* team ruled out teleport movement because the game is built on stealth and hide-and-seek, where position, timing, and spatial awareness are essential: [80.lv](https://80.lv/articles/how-little-nightmares-vr-is-powered-by-unity-lighting-and-spatial-design).
- Steam complaints collected in [this analysis](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) include giving the player nothing to do, and a chase game whose audio never tells you whether the pursuer is beside you or upstairs.

### 5. In production
- Write detection in Godot as an `awareness` value between 0 and 1. Cast three `RayCast3D` rays from the enemy's head to the player's head, chest, and hand, and raise the value by the number that arrive and the area's light level, set in an `Area3D`. Tie thresholds to clear movements in the `AnimationTree`.
- Cover is ordinary geometry below standing height, with no snap button.
- Test the room first with gray cubes and a capsule enemy. If that is not tense, art will not save it.

### 6. Limits
Too many tools turn horror into a spy game, and players start teasing the monster with tin cans. Limit throwables to two in the pocket, and make the stalker ignore a third sound from the same direction. If detection is instant from far away, nobody leaves the hiding place however many options you add.

### 7. Taste test
> **Ask:** In the longest stealth encounter, did the tester make a movement decision about every ten seconds?
>
> **Reject if:** the best solution to any encounter is to stay in one place with no input until the enemy leaves.

## 19. Turn the moral choice into a physical act

**Use when:** you are writing a moral decision, before you put it in a list of options.

### 1. Human core
Offered "help him" and "leave him," players pick the person they like to be and go back to their coffee. Give them a lever to pull down, and wait. They hear their own excuses: he is only a copy, he would have stopped anyway. Afterward the game never says whether they were right.

### 2. In practice
- Turn the decision into a physical action of 3 to 6 seconds, reversible until the very end: a lever pulled down, a cable drawn out, a door closed slowly.
- Use no timer and no music. Leave one continuous sound from the other side, such as him chatting as usual, unaware.
- Give the harsher act a practical payoff: a part they need, power that opens the door. With nothing to gain there is no complicity.
- Remove every judgment: no achievement, no "will remember this," no change in the music. Leave one trace, visible on the second pass.
- Three dilemmas are enough for a whole game, at least an hour apart.

### 3. Dead vs alive
- **Dead:** a medical machine speaks in a child's voice. "[Save him: +10 Humanity] [Shut him down: +50 Power]." You click, and a line about hard choices appears.
- **Alive:** the machine asks whether the rain has stopped. The battery that runs it is the one the elevator needs. You pull the cable, and it resists a little. You stop. "Hello?" says the machine. "Are you still there?"

### 4. In real games
- In *SOMA*, you need a chip and must break one of two robots to get it: the small helper that rescued you, or one that talks happily to itself with a copy of a human mind inside. You shock it yourself until it drops. Grip explains that these choices aim to make the player stop at the question, without a branching story, and the game refuses to judge you: [How SOMA Creates Existential Dread](https://www.gamedeveloper.com/design/how-i-soma-i-creates-existential-dread).
- That extends a pillar published before release: themes come out of play instead of cutscenes and long dialogue, and the debate happens inside the player: [The Five Foundational Design Pillars](https://frictionalgames.com/2013-12-the-five-foundational-design-pillars-of-soma/).
- In *OMORI* the first real-world confrontation with Aubrey puts a knife behind the gentle battle system, and the familiar attack button gains weight (observed in play).

### 5. In production
- Read the input as a progress value from 0 to 1 that follows the mouse drag and slides back slowly on release. The decision executes only at 1.
- Log how often testers backed off and how many seconds they stood still. That is more honest than a survey.
- Write the accompanying dialogue as a loop of eight ordinary sentences, cut off mid-word at completion with `AudioStreamPlayer3D.stop()` and no fade.
- Save the outcome in one variable that changes one object in a later scene.

### 6. Limits
The decision fails when players can see an obvious third solution the game forbids, such as a spare battery on the shelf. Where it touches illness or ending a life, avoid detail, give a content warning, and never make cruelty a condition for a better ending.

### 7. Taste test
> **Ask:** Did at least half of the testers pause before completing the act, with nothing asking them to?
>
> **Reject if:** the decision appears as a list of options, or comes with a moral verdict from the interface, the music, or an achievement.

## 20. Curse one treasure in four, visibly

**Use when:** you are placing rare loot or an important key out in the open.

### 1. Human core
In old tales nobody robs the abandoned house unharmed. Players know the rule and still reach out for a full box of bullets. In the second before the grab they look at the box, then the door, then the box. If all loot is free they never look at the door. If it is all traps they never reach. You are designing the length of that look.

### 2. In practice
- Curse one in every four rare items, and make it clearly different: carefully staged, lit more than it should be, clean in the middle of the dust.
- Choose the consequence from three families: immediate (a sound, a light that goes out), delayed (something follows you 5 minutes later), permanent (a door that will never open again).
- Show the price before the grab with one readable sign, such as a taut wire from the box to the ceiling. Noticing it can lower the price but never cancel it.
- Make the value real. Three rounds do not justify a curse. Half a tank of fuel does.

### 3. Dead vs alive
- **Dead:** a golden chest in the middle of the abandoned cinema. You open it and take a key, the doors lock, and four monsters rise from the floor. Kill them and the doors open.
- **Alive:** the key to the back door hangs on the turning film reel, and the projector is the only light in the hall. Take the key and it stops. You count the rows to the door, eleven, and reach out.

### 4. In real games
- *Amnesia: The Bunker* has a blind soldier who has lost his mind and carries a stronger weapon than yours. Olsson says you can let him walk around reciting his poem, but if you kill him you get a new tool: [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/). The price is being the one who took it.
- The *Crow Country* developers mention that enemies sometimes come out of walls, crates, and closets: [Source Gaming](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/). Once is enough to make every later crate suspect.
- In *Darkwood* you cook the essence and inject yourself to gain abilities, along with permanent drawbacks you choose from options that are all bad (observed in play).

### 5. In production
- Add an optional `consequence` field to the item's resource, pointing to a small scene that is created on pickup, runs itself, and disappears. New curses never touch the bag's script.
- Make a delayed curse a `Timer` node in that scene, and save the time left so reloading does not cancel it.
- Do not color the cursed item red in the interface. The level designer makes the sign in the scene, with light and arrangement.

### 6. Limits
A curse on a mandatory item is not a choice, and repeating it teaches players that the game punishes progress. Keep harsh consequences for things that can be left behind, and give essential keys a light one. The idea is ruined if saving before the grab cancels the risk.

### 7. Taste test
> **Ask:** Did some testers leave behind valuable loot they had clearly seen, and say they were afraid of what would come with it?
>
> **Reject if:** no visible or audible sign lets players predict an item's price, or every rare item starts a fight in the same room.

## 21. Make players guess whether it is hostile

**Use when:** you are introducing a creature whose intent the player should not know right away.

### 1. Human core
A man stands at the end of the parking lot and does not move. He may be a guard. He may be waiting for you. Your body has already changed direction. An obvious monster is almost a relief, because you know what to do. A creature crying in the corner takes that ready answer away and leaves you between pity and the pistol.

### 2. In practice
- Design three kinds with the same shape: always peaceful, always hostile, and conditional on your behavior. Start at a ratio of 5 : 2 : 3.
- Give the conditional kind one rule players can discover, such as getting angry at direct light on its face for more than two seconds. Ambiguity with no rule is randomness.
- Leave a clear telegraph before aggression: a second and a half of changed posture or interrupted sound.
- Give the creature speech or moaning that carries partial meaning. A human voice is the fastest way to stop a trigger finger.

### 3. Dead vs alive
- **Dead:** a hunched woman in a metro station cries with her face to the wall. You approach, she turns, screams, and attacks. Nobody goes near the second one.
- **Alive:** a woman in the metro station counts the tiles under her breath. You pass behind her and she stops, then continues from the same number. At the next station another woman is counting. When you pass behind her, she goes back to one.

### 4. In real games
- Thomas Grip says the *SOMA* team spent weeks on floating robots whose hostility was meant to puzzle players, who ran straight at them or ignored them instead. He thinks the missing pieces were warning behavior and clearer speech from the monsters: [The Tricky Design Problem](https://www.gamedeveloper.com/design/the-tricky-design-problem-of-i-soma-i-s-memorable-monsters). Ambiguity needs a story reason to come closer.
- Molly Maloney of the *Alan Wake 2* team describes the principle as revealing without explaining, because the player's interpretation is often scarier than the real one: [The Art of Horror](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/). In the Dark Place, many shadows mutter around Alan. Most dissolve as you pass, and some attack (observed in play).

### 5. In production
- Use one model and one animation set for all three kinds. The difference is a `Temperament` resource that holds the rule, which saves you the art for two enemies.
- To detect light on the face, take the `dot` of the flashlight direction and the head direction, plus a ray that confirms nothing is in the way.
- Log the first ten testers in two columns: who approached and who fired. If one column is empty, the creature gives its intent away. Change the pose first, before the AI.

### 6. Limits
Punish mercy twice and players will kill everything that moves until the end, so make the first two meetings peaceful. The idea also fails in a small mandatory room. With no distance to observe from, there is only luck.

### 7. Taste test
> **Ask:** At the first meeting with the same creature, do testers split between approaching, backing away, and firing?
>
> **Reject if:** the creature's intent can be read from its color, its music, or its health bar before it acts.

## 22. Keep players near death, rarely dead

**Use when:** testers die in the same place more than twice, or you are designing a mode without death.

### 1. Human core
The first death frightens. The second teaches. The fourth turns the monster into a scheduling problem: wait three seconds, run, go left. What frightens is death being close, a hand that touched the shoulder and slipped. Keep players on that edge as long as you can and push them over it rarely.

### 2. In practice
- Track average deaths per encounter in tests. Aim for 0.5 to 1.5. Fix anything above 3 first.
- Add a layer between safe and dead. The first grab wounds, knocks down, and blurs vision, and the attacker withdraws for 10 to 20 seconds. The second kills.
- A checkpoint costs no more than three minutes of progress and never repeats dialogue the player has heard.
- Change something after every retry: where the monster enters, which door is ajar.
- Offer a deathless mode with a respectful name, "for story and atmosphere," and never call it "easy."

### 3. Dead vs alive
- **Dead:** the deformed diver grabs you in the drainage tunnel. Red screen, "You died," loading. Same scene, six times. On the seventh you put on a podcast.
- **Alive:** the diver grabs you in the drainage tunnel and slams your head into the wall. You wake on your side with water over one ear. The flashlight is out of reach, lighting the ceiling. You hear it walk away, and you do not know why.

### 4. In real games
- Frictional added Safe Mode to *SOMA* after players got there first with mods that removed the monsters. You cannot die in it, but the creatures stay dangerous if you push them, so the world remains as hostile as the team wanted: [How Frictional Pacified SOMA's Monsters](https://www.gamedeveloper.com/design/how-frictional-pacified-i-soma-i-s-monsters-without-sacrificing-the-scary).
- Kyle Rowley wants the player on the edge of death most of the time without dying, because replaying a section makes the unexpected expected, and six deaths in one section numb the feeling: [The Art of Horror](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/).
- The exploration mode of *Crow Country* removes the enemies and keeps the break-in events, so a wall may explode with nothing coming out: [Source Gaming](https://sourcegaming.info/2024/05/07/interview-sfb-games-crow-country/).

### 5. In production
- Make safe mode a layer on the same AI. A `lethal = false` variable turns the attack state into shoving, scaring, and withdrawing. Do not build a second monster.
- For the blackout, use a black `ColorRect` with a `Tween` on its opacity, lower the master bus, and move the player to the nearest `Marker3D` in a list within 15 meters.
- Save deaths per encounter in a local file and review it weekly, sorted from the top. The first three lines are your work list.

### 6. Limits
If players learn that the monster can never hurt them in normal mode, they start taking photos with it. The blackout must leave a trace for ten minutes: a limp, or an item fallen from the bag. Some will use it as fast travel, so never move them forward.

### 7. Taste test
> **Ask:** After the first grab, did the tester get more careful or less interested? The answer has to be more careful.
>
> **Reject if:** on the mandatory path there is an encounter where more than half of testers die three times or more and replay dialogue or a scene with it.

## 23. Break the safe room once, late

**Use when:** you are thinking of attacking the player in the save room or changing something in it.

### 1. Human core
You come back to your hotel room and the curtain you closed is open. Nobody is there and nothing was stolen. You will not sleep. Every time players entered, saved, and breathed, they were depositing trust. You withdraw all of it at once, and then there is nothing left to withdraw.

### 2. In practice
- Leave the shelter alone until the player has visited it 12 times or spent 4 hours in the game, whichever comes later.
- Breach it once. Two visits earlier, plant a small anomaly they can deny: a chair moved, a cupboard ajar.
- Do not kill the player inside. Leave a sign, a visitor, or an absence, and give saving back within a minute.
- Keep the shelter safe for the rest of the game and do not say so. Their doubt will do the work.
- Tie the breach to a turning point in the story, so it feels like a particular person came in.

### 3. Dead vs alive
- **Dead:** the guard room, second visit. You press save, the glass breaks, and the creature leaps at the camera at full volume. After that the player trusts no room.
- **Alive:** the guard room, fifteenth visit. The radio plays the same song. There are two cups on the table. All game there has been one, and you put it there. Steam is still rising from the second.

### 4. In real games
- In *Amnesia: The Bunker* the player climbs to the pillbox and sees the sky, thinking the stalker cannot reach it and that they can leave from there. Then they understand that a sniper is waiting and they have to go back down the hole. Even a raised helmet gets shot: [The Making of Amnesia: The Bunker](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/).
- Molly Maloney explains that games train players to expect things, and that knowing this behavior lets you turn the rule on them: [The Art of Horror](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/). The shelter is the longest training in your game.
- The epilogue of *Darkwood* puts you in a warm, ordinary apartment after all that ruin. If you inspect its floor, you find that the warmth is the trick (observed in play).

### 5. In production
- Store a visit counter in the shelter scene, with three furniture arrangements in `Node3D` nodes whose `visible` you swap while the room is off camera or unloaded.
- For the breach itself, add one object and remove one sound. Muting a familiar fridge or clock is cheaper than any model, and the body notices first.
- Write the trigger condition in one place (visits, play time, story chapter), and test that loading an older save does not repeat the breach.

### 6. Limits
Repeated breaches make the shelter an ordinary room, and you lose all release in the second half of the game. A breach that takes stored resources is a different betrayal: hours of work lost to a rule you promised. Take their peace of mind and leave them the ammunition.

### 7. Taste test
> **Ask:** After the breach, does the tester look around the room before saving on at least the next two visits?
>
> **Reject if:** the breach happens more than once, or costs the player a death or resources in the place where safety was promised.

## 24. Let the case board change the building

**Use when:** you are designing an evidence board or deduction system that should change the place.

### 1. Human core
In detective novels the investigator thinks and the truth appears. In psychological horror they think and something else appears. When an idea pinned to the board can change the corridor ahead, deduction is dangerous. Being right is worse than being wrong, because then they walk around inside the answer.

### 2. In practice
- Work from a small formula: place × idea = a version of the place. Start with three places and three ideas, so nine versions at most, only four of them necessary.
- Have each version change three things: a route that opens, a danger that appears, and a detail that contradicts the previous version.
- Give wrong ideas a result too: a blocked room with evidence of why they were wrong. Never print "Incorrect."
- Cut the board to one drag and one confirmation, with 4 to 7 seconds from the idea to seeing its effect.
- Keep the investigator in danger while thinking, or at least let them hear the world.

### 3. Dead vs alive
- **Dead:** a case board with twenty photos. You stick each one in its glowing slot and the heroine says, "So the killer was here." The board closes and the building is as it was.
- **Alive:** you pin "Father never left" to the board and go out to the hall you have crossed three times. A man's wet coat hangs on the rack. The closet is now a bedroom, and a light is moving under its door.

### 4. In real games
- *Alan Wake 2* is the clearest reference. [Sam Lake's interview with GamesBeat](https://gamesbeat.com/why-it-took-remedy-13-years-to-create-the-creepy-detective-tale-of-alan-wake-2-sam-lake-interview/) covers turning investigation and writing into tangible mechanics split between two protagonists. In play, Saga pins evidence to the wall of her mental office, while Alan swaps a scene's idea on the plot board and the station or hotel changes around him.
- In [SOMA and the Lost Layer](https://www.theastronauts.com/2015/09/soma-and-the-lost-layer-of-narrative-design/), Adrian Chmielarz lists flaws in adventure game puzzles: a puzzle solved only because it is there, a solution that adds nothing to your knowledge of the world, an easier solution the player sees and the game forbids. Check every idea on your board against these.

### 5. In production
- Build the place as a base scene and the versions as sub-scenes added with `instantiate` and removed, so fixed walls and basic navigation stay the same. Bake each version's navigation mesh ahead of time in the editor.
- Keep the mapping in a dictionary keyed by the pair `(place_id, idea_id)`.
- Hide the swap behind something short, a lamp flicker or a typewriter key, never a loading screen.
- Start with two versions of one place. If they do not surprise testers, nine will not.

### 6. Limits
With few ideas and unpredictable results, players run through them in order like TV channels. They should predict the kind of change and be surprised by its extent. The board also fails when it explains something they worked out half an hour ago, so make it skippable.

### 7. Taste test
> **Ask:** Before confirming, can the tester say what they expect to change in the place, and come close every other time?
>
> **Reject if:** the case board only summarizes what happened, and no door, danger, or object in the world is affected by it.

## 25. Choose the ending from quiet habits

**Use when:** you are planning multiple endings and deciding which player behavior to record.

### 1. Human core
The most frightening question at the end of a game is "How did you know?" The player chose nothing from a menu. They let a wound bleed to save bandages, took her photo out more often than needed, and ran past everyone who asked to talk. A morality bar asks you to play a character. Silent tracking describes who you were when you thought nobody was looking.

### 2. In practice
- Track 5 to 8 behaviors and no more, with at least three feeding each ending, so one habit never decides it.
- Choose behaviors that mean something psychologically: average health, times the keepsake was examined, time spent with a character after they finish talking, locked doors tried twice.
- Spread the points over the whole game, and give the last third no more than 40% of the weight.
- Do not hint inside the game. On the results screen, show raw numbers (time, deaths, healing) without saying what they did.
- Define a fallback ending for ties, as strong as the others.

### 3. Dead vs alive
- **Dead:** before the last scene your sister asks, "Have you forgiven yourself?" with two options, one blue and one red. You save, try blue, reload, try red.
- **Alive:** your sister asks nothing. She looks at the hand you have left unbandaged since chapter two and says, "You were never planning to come back, were you?" You remember the four bandages you never used.

### 4. In real games
- A [Game Studies](https://gamestudies.org/2502/articles/kalmanlehto/) paper analyzes three *Signalis* endings built on hidden statistics: play time, enemies killed, damage, healing, and talking to characters. It warns that the list of factors comes from the players' wiki and is not fully confirmed. The ending screen shows the name and the numbers without explaining the link.
- The same paper says *Silent Hill 2* collects points from acts closer to the story, such as reading letters and listening to conversations, along with average health. [Why the Original Silent Hill 2 Still Defines Psychological Horror](https://medium.com/@lifeisagame.business/why-the-original-silent-hill-2-still-defines-psychological-horror-2dbcfeeaaf4f) observes that the player shares James's persistence before having anything to judge him by, which is why silent measurement suits him.

### 5. In production
- Use one resource, `PsycheLog`, that receives events with fixed names, such as `log_event("keepsake_viewed")`, and one function at the end that reads it and chooses. Do not scatter ending conditions across scenes.
- Write a small test that runs three fake players (reckless, careful, attached) and confirms that each reaches a different ending.
- Before the final dialogue, prepare one variable line per prominent behavior. A line that catches a habit is cheaper than a scene and is remembered longer.

### 6. Limits
Reading low skill as a state of mind is unfair: a new player who dies a lot gets the despair ending. Leave the first hour out and use ratios instead of counts. Do not tie neglected healing to an ending about self-harm without a content warning and respectful treatment. The player may have forgotten the button.

### 7. Taste test
> **Ask:** When you reveal why testers got their ending, do they recognize themselves in the behavior?
>
> **Reject if:** one decision in the last ten minutes can change the ending, or the interface shows any sign of the path during play.

## 26. Let some defeats move the story forward

**Use when:** you are writing what happens when the player loses a signature encounter or a major chase.

### 1. Human core
Nightmares have no "try again" screen. The thing catches you, then you are in your grandmother's house and the door is upside down. Players who thought they had lost wake in a room survivors never see, and wonder whether that was intended. The word "Loading" kills that doubt.

### 2. In practice
- Choose two or three encounters in the whole game and design two full exits for each, survival and fall, with 3 to 6 minutes of different content.
- Rejoin the paths after one chapter. Leave one small permanent difference: a scar, a character who knows, a missing object.
- Move the player in under 4 seconds, with no screen or logo. The last sound of the fall is the first of the new place.
- Give the fall a price and a gain together: they lost the flashlight, and saw the face of whoever took it.
- Never reveal in the interface that another path exists. Players find out when they talk to each other.

### 3. Dead vs alive
- **Dead:** you drown in the desalination plant's tank. "Game Over." Back on the ladder, your coworker repeats the line about the valve, and you know when it will grab you.
- **Alive:** you drown in the desalination plant's tank. The light fades and the sound of the pump stays. You wake in the workers' clinic, and the pump is a machine beside your bed. The band on your wrist has your coworker's name, dated a year ago.

### 4. In real games
- An [analysis of Steam reviews](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews) describes rage caused by repetition: distant checkpoints and unreadable chases. In one final chase with invisible walls, a single correct path, and no checkpoints, a reviewer reported being stuck for about forty minutes. Such places deserve a fall exit first.
- In *OMORI* not every player opens the door when Kel knocks. Ignoring him leads to a complete alternative route mentioned in [this critical analysis](https://intermittentmechanism.blog/2025/08/30/omoris-fantastical-pacing-problem/). In the final confrontation, falling and getting up become part of the ending (observed in play).
- In *Silent Hill 2* Pyramid Head knocks James off the hospital roof, and the fall is the way to the next wing (observed in play).

### 5. In production
- End every signature encounter with `resolve(outcome)` instead of a direct reload, and use a small table to map the outcome to the next scene.
- To carry sound between the places, put the `AudioStreamPlayer` in an Autoload node so `change_scene_to_file` does not cut it.
- Reuse places: the fall scene is an earlier room with other lighting and three different objects.
- Budget two days per exit. Past that, cut it and settle for a scar and a line of dialogue.

### 6. Limits
If every fall is a scene, players throw themselves in to see the content. Keep ordinary death in the rest of the game. Beware the forced defeat, where the player spends all their ammunition and loses by script. End it within twenty seconds, or give back what they spent.

### 7. Taste test
> **Ask:** Is it hard for a player who fell to tell whether it was their mistake or part of the story?
>
> **Reject if:** the fall path returns to the same point in under a minute, or repeats content the player has already played word for word.

## 27. Switch character or tempo before fear goes numb

**Use when:** tension drops in the middle of the game, or you are adding a second protagonist.

### 1. Human core
Your nose stops smelling your own house after a few minutes, and by the fourth hour nerves do the same with fear. Switching perspective opens a window: you leave someone trembling for someone who investigates coldly, and the same corridor is an accident scene. Going back is worse, because you know how many bodies were carried out.

### 2. In practice
- Schedule a big switch every 60 to 90 minutes (another character, camera angle, or kind of play) and a small change of speed every 15 minutes.
- Give each side one action the other lacks and a different fear. The first fears what they see, the second what they deduce.
- Carry one piece of information across each switch, so the player knows something the current character does not.
- Do not switch after a big reveal unless the next section answers it or makes it worse. Check every switch point against that.
- Let no quiet section pass 20 minutes without a small crack that recalls the danger.

### 3. Dead vs alive
- **Dead:** after three hours in the cellar you move to a second character, with the same walk and the same flashlight, in another cellar. Only the name in the corner of the screen has changed.
- **Alive:** after eighty minutes in the cellar it is noon, and you are an insurance adjuster assessing damage in the same house. She writes on the form: door broken from the inside. You know who broke it. She does not. Then she puts her foot on the first step.

### 4. In real games
- Kyle Rowley says the *Alan Wake 2* team wanted each protagonist's story to have its own tone, one heavier on paranoia, the other for a character entering a supernatural horror she knows nothing about: [The Art of Horror](https://www.gamedaily.biz/alan-wake-2-the-art-of-horror/).
- A warning from *OMORI*: [Intermittent Mechanism](https://intermittentmechanism.blog/2025/08/30/omoris-fantastical-pacing-problem/) argues that returning to colorful Headspace after the first successful real-world section lost the tension for hours in the Sweetheart part, until the dream itself started to come apart. The open questions have to move with the switch.
- The *Little Nightmares* team avoided a single genre and balanced stealth, puzzles, and chases so players never rest long in one mode: [Game Developer](https://www.gamedeveloper.com/design/crafting-the-bizarre-off-kilter-gameworld-of-i-little-nightmares-i-).

### 5. In production
- Draw the game's rhythm on a wall with colored paper: a color per character, height for tension. A strip of one color at one height is your boring section.
- In Godot, make each protagonist a scene that inherits from a base `CharacterBody3D`, with its own camera, speed, footstep sound, and action list.
- Reuse the same place with a different `WorldEnvironment`. It is the cheapest switch and the closest to the story's meaning.

### 6. Limits
Cutting a chase at its peak feels like a reward taken away. Repeat it and players treat the second character as an ad. Leave a small end point before the cut. If one side is much more fun, testers will ask when they go back.

### 7. Taste test
> **Ask:** From ten silent seconds of each side with no faces shown, can you tell who is being played by how they move and interact?
>
> **Reject if:** two consecutive sections longer than half an hour share the same tension and the same actions, or a switch adds no information.

## 28. Give players a counter that wears out

**Use when:** you are designing a deterrent such as a cross, a torch, or a trap.

### 1. Human core
Raise a chair at an angry dog. It could get past, but it took a step back, and now you have three seconds and two shaking arms. A fragile counter works only while you stand behind it, looking straight at what you fear. A gun keeps you away from the monster. A torch keeps you in front of it.

### 2. In practice
- Let the tool buy a set time. Start with 3 to 6 seconds of retreat per use, and no permanent harm.
- Demand physical commitment: standing still, facing the thing, or a hand that lets go of the flashlight. A tool that works while you run away does not frighten.
- Wear it down inside the encounter: the first use has full effect, the second 60%, and the third flickers and fails. Strength returns after leaving the place.
- Show the strain on both sides: the enemy covers its face and circles the edge of the light looking for a gap, while the hero's hand slowly drops.

### 3. Dead vs alive
- **Dead:** you raise the blessed lantern, a golden wave bursts out, and all four in the churchyard burn. A counter appears: "Ready in 30 seconds."
- **Alive:** you raise the lantern in the churchyard and the nearest one stops and tilts its head. The other three walk along the edge of the light. The oil is dropping and so is your arm. You back toward the door, counting the steps from memory.

### 4. In real games
- In *FAITH* all Father John has is a cross to raise at whatever approaches (observed in play). What approaches is a few pixels: Airdorf says he kept redrawing the creature with less detail and more ambiguity, looking for players to wonder what the thing is: [Game Developer interview](https://www.gamedeveloper.com/design/faith-the-unholy-trinity).
- The *Amnesia: The Bunker* team found during development that the fuel you pour into the generator could be poured on the floor and lit. Fire opened up many ideas within the limited technology of the time: [Superjump](https://www.superjumpmagazine.com/the-making-of-amnesia-the-bunker/). The barrier that saves you is made of your next hour of light.
- The hand flare in *Alan Wake 2* gives you a small circle to breathe in, then goes out (observed in play).

### 5. In production
- Represent the tool as a cone-shaped `Area3D` in front of the player. Enemies inside switch to a `held` state, circling the edge through `NavigationAgent3D` instead of freezing.
- Shorten the cone with a `Curve` over the time it is raised, and drive `spot_range` on the `SpotLight3D` and the droop of the hero's arm from the same value, so the player sees it weaken without a bar.
- In Blender, one raised pose, one exhausted pose, and the blend between them are enough.

### 6. Limits
A tool that always works the same way lets players herd monsters. One that fails for no visible reason stays in the bag. Keep the first use 100% reliable, because trust in it is what makes the third terrifying.

### 7. Taste test
> **Ask:** Does the tester use the tool while moving toward a known exit, instead of standing with it until the danger goes away?
>
> **Reject if:** the tool kills, or can be repeated without weakening until any encounter is solved from one spot.

## 29. Guide players by sound and landmarks

**Use when:** you are thinking of adding an arrow or objective marker, or testers are getting lost.

### 1. Human core
Put a floating arrow on screen and the player's eyes never come down to the corridor again. Remove it and they tell themselves to go left at the stopped clock, then follow the sound of water. A player who knows exactly where they are is hardly afraid, and one who knows nothing gets angry. You want the one who knows roughly.

### 2. In practice
- Put a unique architectural landmark at every junction, one per 30 meters, that can be described in two words ("overturned piano").
- Give every main area a fixed sound source audible from two areas around it: a pump, a generator, a radio. Three to five are enough for the whole map.
- Write directions the way people talk: "Behind the prayer room, the door with a mailbox on it."
- Make a paper map that shows rooms, never the player's position, and lets players draw their own marks.
- Test a gray version with no text. 8 out of 10 should reach the goal within twice the ideal time.

### 3. Dead vs alive
- **Dead:** "Go to the Archive Room (142m)." You follow the number down, pass a mural that took the artist a week, and never look up.
- **Alive:** the guard's note says, "Archive's under the printer that never shuts up." You stand in the dark newspaper lobby and listen. A clatter, to the right and slightly below. You walk toward it, and the printer stops.

### 4. In real games
- In the design pillars for *SOMA*, Frictional writes that the game does not tell players exactly how to progress. Blinking objectives and arrows keep them from engaging deeply, while some effort makes them map the place in their heads: [The Five Foundational Design Pillars](https://frictionalgames.com/2013-12-the-five-foundational-design-pillars-of-soma/).
- Dropping the arrow does not excuse dropping the clues. In an [analysis of Steam reviews](https://www.steampageanalyzer.com/blog/indie-horror-game-mistakes-steam-reviews), players ask for more environmental signs that show the right way.
- Environment artist Michael Tran shows an abandoned corridor on [80.lv](https://80.lv/articles/light-shadows-in-environments) where shadows lead the eye and reduce clutter. He turned off some objects' shadows when they added noise.
- The map in *Darkwood* does not draw where you stand, so you work from landmarks (observed in play).

### 5. In production
- Make each sound landmark an `AudioStreamPlayer3D` whose `max_distance` covers the neighboring area and fades after it.
- Put an `AudioEffectLowPassFilter` on a separate bus for sounds behind walls, and move the source to it when a `RayCast3D` is blocked.
- Judge visual landmarks by silhouette. Show the model in solid black in Blender, and if you cannot tell it from others at ten meters, change its shape before its texture.
- Provide a visual cue for players who cannot hear.

### 6. Limits
Nothing saves a maze of identical corridors from one asset pack. If a sound source disappears with no replacement, the player circles for fifteen minutes. Add late help inside the world after 6 minutes of being lost, such as a flickering light or a door slamming in the right direction.

### 7. Taste test
> **Ask:** Does the tester describe the route to someone else using things they saw or heard in the place?
>
> **Reject if:** the next goal cannot be reached with every interface element hidden, or a floating marker sits above it.

## 30. Take things away in the last chapter

**Use when:** you are planning the last hour, before you add a stronger weapon or a final boss.

### 1. Human core
Many horror games end with a flamethrower and rousing music, and you forget what you felt before. A better last hour takes the flashlight at the stairs, then the map, then the voice in your earpiece. You reach the last door with only what you learned, and this time you know exactly what is missing.

### 2. In practice
- Draw the power curve before building: a slow rise until 70% of the game, then a descent in three steps to the end.
- Take one thing at each step, for a reason inside the story: water ruins the ammunition, a door opens only for less weight, someone needs the flashlight more than you.
- Replace every tool you take with knowledge. A player without a flashlight must have learned to navigate by sound two hours earlier.
- Finish on a simple, heavy action of under two minutes: a corridor, a handle, a choice. No enemy with three health bars.
- Keep the chapter to 20 to 35 minutes. Long deprivation turns into boredom.

### 3. Dead vs alive
- **Dead:** before the last door in the lighthouse cellar: two crates of ammunition, three healing syringes, and a save point. The player knows they will meet a boss and win.
- **Alive:** before the same door: a table with a note in your sister's handwriting, "Leave everything here." You put down the pistol, then the flashlight. You hesitate over the radio, which has warned you all night. You put it down, and it goes quiet for the first time.

### 4. In real games
- Thomas Grip's example of an idea that only sounds good is weapon upgrades. They could make a Frictional horror game more fun but would destroy its horror: [Four Ways to Design for Horror](https://www.gamedeveloper.com/design/four-ways-to-design-for-horror-from-i-amnesia-i-dev-frictional-games).
- The author of [Signalis: A Love Letter to Silent Hill 2](https://medium.com/hannans-game-corner/signalis-a-love-letter-to-silent-hill-2-77bcccc7eb3a) admits that the false ending of *Signalis* left them irritated, until they found that the real story begins after it. Players who have said goodbye have no defenses left.
- At the Lakeview Hotel in *Silent Hill 2*, the staff elevator does not move until James leaves everything he carries on the shelf: his weapon, his light, his radio (observed in play).

### 5. In production
- Keep one `Resource` file called `LateGameCurve` with a list: at which event, what is taken, and which line or object justifies it. The script reads the list, so you can change the order between two tests in a minute.
- For the farewell, build a shelf with empty `Marker3D` points shaped like the tools, which the player places one by one.
- Spend the team's time here on sound and lighting, since the chapter has few systems and shows every detail.

### 6. Limits
Players are rightly angry if you take a resource they saved for ten hours and then ask for a fight. Any remaining encounter must be solvable with what they hold. Before the stripping, offer one generous encounter to spend savings on. Ten minutes of forced slow walking also ruins it.

### 7. Taste test
> **Ask:** In the last five minutes, does the player have fewer options than at the middle of the game, and can they still act?
>
> **Reject if:** the strongest weapon or the largest amount of ammunition in the game is in the last chapter, or the ending is solved by emptying a magazine into an enemy.
