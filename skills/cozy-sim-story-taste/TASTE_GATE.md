# Taste gate: cozy management sim with story

Run this on every output before the project owner sees it: an idea, a scene, dialogue, UI, a character, or code that affects what the player sees. Read the output like a player meeting it for the first time, not like the one who wrote it. A "yes" needs evidence from the output itself. No evidence counts as "no."

Skip items that do not apply to the task. Write "n/a" and the reason. Scale the rest to the piece: a test sized for a whole game ("three earlier scenes") becomes one for a single scene. With no picture or build to look at, answer visual and feel items from the description and mark them "on paper." An item that applies but cannot be met is a known miss, never "n/a."

## 1. Instant rejects

One of these is enough to rebuild. The entries that fix each one follow it (file: entry).

1. Take away the pastels and the lo-fi music, and the first hour has not one interesting decision left. (`01: 1, 5`)
2. Stamina, a shipping box, a museum, a mine, and a festival are there because Stardew has them, with no written reason for each. (`01: 24 · 02: 15`)
3. Crafting is a dropdown, a "Craft" button, and a progress bar. (`01: 2, 21`)
4. A character comforts the player like a therapist: "Your feelings are valid, be kind to yourself." (`03: 11`)
5. Every resident is nice from the first meeting, and nobody ever gets upset, refuses, or lies. (`03: 7 · 05: 1`)
6. The whole story contains no cost, no regret, and no loss. (`02: 2, 23`)
7. A wait timer or inflated resource costs add time without adding a decision. (`01: 8, 26, 30`)
8. Losing one run wipes out days of profit and closes the way back. (`01: 4, 11`)
9. A character says the same line for the third day in a row. (`03: 13, 19`)
10. A minigame feeds neither the core loop nor any character. (`01: 16`)

## 2. Scorecard

Ten questions, two per pillar. The task passes when every question that applies gets a "yes" with its evidence.

| # | Pillar | Question | Evidence |
| :--- | :--- | :--- | :--- |
| 1 | Gameplay | Can the player describe what their hands do in the craft with physical verbs? | Three verbs, and none of them is "press." |
| 2 | Gameplay | Does every day end with a small promise about tomorrow? | The promise on two different days. |
| 3 | Story | Does the game say something hard under the warmth? | The hard thing in one sentence. |
| 4 | Story | Does the player's work show in the place or the people, beyond the number? | Before and after, visible to the eye. |
| 5 | Dialogue | With name and portrait hidden, can you tell each customer apart? | Try it on 6 shuffled lines. |
| 6 | Dialogue | Does the talk react to the weather, the season, or yesterday? | Two lines from one character in two states. |
| 7 | Visuals | Can you tell what is touchable from the background at a glance? | Grayscale screenshot: interactive things still stand out. |
| 8 | Visuals | Is the place filled with things that belong to a particular person? | Three objects and their owners. |
| 9 | Characters | Does the character have a day of their own that goes on if the player never comes in? | Their schedule at 3 times of day. |
| 10 | Characters | Do they have a flaw that really annoys the player sometimes? | The situation where it annoys. |

## 3. Text check

For any text the player reads or hears, in any language.

- Read each line aloud. If nobody you know would say it in that order, rewrite it from the meaning, not from the words.
- No line announces its own feeling, theme, or lesson.
- No speech pattern you would find in any AI draft: "not X, but Y," tidy groups of three, a closing aphorism, everyone finishing their sentences.
- Each speaker keeps one register, and UI, documents, and speech each keep their own.
- Strings with variables stay correct for one, many, and every gender the language marks.
- Hospitality, reproach, and teasing sound like the culture they are written for: "You're not leaving without a drink," never "I would be delighted to offer you a beverage."
- Item and tool names match across dialogue, recipe book, and UI.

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
Taste report: cozy-sim-story-taste
Task:
Entries applied: (for example 01: 4, 03: 12) and what each one changed
Dead version avoided:
Instant rejects: none / sign __ appeared and was fixed by __
Scorecard: __ of __ (n/a: __)
Text check: passed / n/a / fixed __
Clarity check: passed / fixed __
Known misses and not verified:
```
