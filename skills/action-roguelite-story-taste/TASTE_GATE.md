# Taste gate: action roguelite with story

Run this on every output before the project owner sees it: an idea, a scene, dialogue, UI, a character, or code that affects what the player sees. Read the output like a player meeting it for the first time, not like the one who wrote it. A "yes" needs evidence from the output itself. No evidence counts as "no."

Skip items that do not apply to the task. Write "n/a" and the reason. Scale the rest to the piece: a test sized for a whole game ("three earlier scenes") becomes one for a single scene. With no picture or build to look at, answer visual and feel items from the description and mark them "on paper." An item that applies but cannot be met is a known miss, never "n/a."

## 1. Instant rejects

One of these is enough to rebuild. The entries that fix each one follow it (file: entry).

1. A hit subtracts a number with no freeze, no recoil, and no sound that belongs to the enemy's material. (`01: 1, 22`)
2. Two weapons differ only in numbers and color. (`01: 13`)
3. A system (stamina, magic, crafting) can be deleted without affecting any other system. (`01: 6, 7`)
4. In a still combat frame, you cannot find the hero and the source of danger within a second. (`04: 1, 6, 8`)
5. A room can be flipped or swapped with another without changing the player's tactics. (`01: 10, 27`)
6. An attack kills with no visual or audio tell before it. (`01: 2`)
7. Permanent progression is a small percentage bump required to get past a wall. (`01: 24`)
8. Play stops for more than three lines that explain the world's history. (`03: 3, 14 · 02: 12`)
9. Every character speaks with the same solemn grandeur. (`03: 4, 19`)
10. After a death, characters go back to the same line as if nothing happened. (`03: 1, 7`)

## 2. Scorecard

Ten questions, two per pillar. The task passes when every question that applies gets a "yes" with its evidence.

| # | Pillar | Question | Evidence |
| :--- | :--- | :--- | :--- |
| 1 | Gameplay | Does the response to a button start on the same frame or the next one? | Measure from input to the first visible change. |
| 2 | Gameplay | After every death, does the player know what killed them and what to change? | The sentence you expect them to say. |
| 3 | Story | Does a failed run reveal something new? | What does someone who lost in the first room see? |
| 4 | Story | Does the player understand the place from its shape before any text? | Three visual clues to what happened here. |
| 5 | Dialogue | Can the line be read during combat or movement without stopping? | Word count and time on screen. |
| 6 | Dialogue | Does the speaker know something specific about the player's last run? | The condition, and the line it produces. |
| 7 | Visuals | Is the danger color reserved for danger in every area? | Search for any other use of it. |
| 8 | Visuals | Are ground edges and hazards clear at first glance? | A grayscale screenshot with effects off. |
| 9 | Characters | Can every fighter be recognized from their black silhouette alone? | The silhouettes side by side. |
| 10 | Characters | Does the opponent believe they are right? | Their argument in one sentence, in their voice. |

## 3. Text check

For any text the player reads or hears, in any language.

- Read each line aloud. If nobody you know would say it in that order, rewrite it from the meaning, not from the words.
- No line announces its own feeling, theme, or lesson.
- No speech pattern you would find in any AI draft: "not X, but Y," tidy groups of three, a closing aphorism, everyone finishing their sentences.
- Each speaker keeps one register, and UI, documents, and speech each keep their own.
- Strings with variables stay correct for one, many, and every gender the language marks.
- The solemn speaker uses short, living lines and the sarcastic one a lighter tongue, and they never share sentence patterns.
- The line was measured inside its real box during movement, in every shipped language, with numbers and text direction correct.

For Arabic text, also check:

- No translated constructions: «قم بـ», «تم» + verbal noun, «من قبل», «بشكل» + adjective, or «هل أنت بخير؟» where nobody would say it.
- Masculine, feminine, dual, and plural are correct in every string built from variables.

## 4. Clarity check

An original idea that only its writer can follow is a defect. Read the finished piece as someone who has nothing but this page.

- **One main idea.** Say the piece in one sentence with one new rule in it. Cut every extra mechanic, document, or symbol it still works without. A small human habit is not an extra. Over a word limit, cut explanations first, then the second-best idea, and never the setup of the main beat.
- **Taught before it hurts.** Any rule, limit, or count that can punish the player is shown to them first, in safety. Name the moment.
- **Reaches everyone.** A player who misses the clever detail still gets the main beat, and it does not depend on an earlier scene that exists only in your head.
- **Adds up.** Walk through it once in order: times, distances, counts, who knows what, and why each person acts. A rule holds in the first phase and at the edges, and causes are physical enough to explain in a sentence.
- **Ready to hand over.** Someone could build or perform it without asking what a line means. Plain words, and none of this library's terms.

## 5. Pass report

Put it in your reply when the task is finished, outside the delivered file:

```text
Taste report: action-roguelite-story-taste
Task:
Entries applied: (for example 01: 4, 03: 12) and what each one changed
Dead version avoided:
Instant rejects: none / sign __ appeared and was fixed by __
Scorecard: __ of __ (n/a: __)
Text check: passed / n/a / fixed __
Clarity check: passed / fixed __
Known misses and not verified:
```
