# Taste gate: noir detective, deduction, and desk mystery

Run this on every output before the project owner sees it: an idea, a scene, dialogue, UI, a character, or code that affects what the player sees. Read the output like a player meeting it for the first time, not like the one who wrote it. A "yes" needs evidence from the output itself. No evidence counts as "no."

Skip items that do not apply to the task. Write "n/a" and the reason. Scale the rest to the piece: a test sized for a whole game ("three earlier scenes") becomes one for a single scene. With no picture or build to look at, answer visual and feel items from the description and mark them "on paper." An item that applies but cannot be met is a known miss, never "n/a."

## 1. Instant rejects

One of these is enough to rebuild. The entries that fix each one follow it (file: entry).

1. A button or glow marks the important clue, or the hero says the deduction before the player reaches it. (`01: 2`)
2. A clue supports two logical readings, and the game accepts one and ignores the other. (`01: 20, 30`)
3. The player can try every name one by one until the game accepts, at no cost. (`01: 3, 9`)
4. The desk is buttons and tables: nothing to drag or turn over, no paper sound, no weight. (`01: 1 · 04: 11`)
5. A suspect answers the question directly and explains their motive the first time they are asked. (`03: 1, 2`)
6. A whole conversation can be skipped without losing any information or changing any state. (`03: 9, 12`)
7. The evidence cannot be read at real screen size because of darkness or dithering. (`04: 21, 22`)
8. A twist in the last ten minutes left no trace in any earlier file. (`02: 6, 20`)
9. Every working day is the same, and no new rule changes how the player inspects. (`01: 11`)
10. A pronoun, title, or gendered word gives away the culprit too early. (`03: 27`)

## 2. Scorecard

Ten questions, two per pillar. The task passes when every question that applies gets a "yes" with its evidence.

| # | Pillar | Question | Evidence |
| :--- | :--- | :--- | :--- |
| 1 | Gameplay | Can a player explain why their answer is right with two independent pieces of evidence? | Both pieces, and where they are found. |
| 2 | Gameplay | Does a mistake show up later while the story keeps going? | What changes, and when the player sees it. |
| 3 | Story | Was the whole truth written first and then broken into fragments? | A 5-line timeline of the truth. |
| 4 | Story | Is "why" still alive after the player knows "who"? | The question as the player would ask it. |
| 5 | Dialogue | Does every interrogation line have a hidden aim besides its surface meaning? | Two columns: what is said, what is meant. |
| 6 | Dialogue | Do sentence length and rhythm change as the pressure rises? | Compare the first reply with the last. |
| 7 | Visuals | Is the brightest or most saturated point in the scene the point of interest? | Convert the shot to grayscale and check. |
| 8 | Visuals | Can the player read the evidence in two seconds at actual screen size? | A 100% screenshot, not a zoomed one. |
| 9 | Characters | Does the suspect have a habit that breaks when they lie or are cornered? | The habit, and the moment it breaks. |
| 10 | Characters | Does every suspect have a secret unrelated to the crime? | One line per character. |

## 3. Text check

For any text the player reads or hears, in any language.

- Read each line aloud. If nobody you know would say it in that order, rewrite it from the meaning, not from the words.
- No line announces its own feeling, theme, or lesson.
- No speech pattern you would find in any AI draft: "not X, but Y," tidy groups of three, a closing aphorism, everyone finishing their sentences.
- Each speaker keeps one register, and UI, documents, and speech each keep their own.
- Strings with variables stay correct for one, many, and every gender the language marks.
- Every pronoun and gendered word in the evidence has been checked: it does not expose the culprit or contradict a photo or document.
- Any wordplay a puzzle depends on was rebuilt in the target language and solved by someone using that language alone.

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
Taste report: noir-detective-taste
Task:
Entries applied: (for example 01: 4, 03: 12) and what each one changed
Dead version avoided:
Instant rejects: none / sign __ appeared and was fixed by __
Scorecard: __ of __ (n/a: __)
Text check: passed / n/a / fixed __
Clarity check: passed / fixed __
Known misses and not verified:
```
