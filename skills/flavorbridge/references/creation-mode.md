# Creation mode: inventing a dish or a pairing

Load this file when the user asks to invent, create, design or "find something new":
a dish, a pairing, a dessert around an ingredient, a signature sauce, a menu item, a
cocktail flavor, an unusual combination. Work through the steps in order, but
remember that steps 1–3 are mostly your own reasoning: the user wants dishes that
work, not a framework. What to show depends on who is asking (see "Output shape").

---

## Step 0: Frame the brief

Collect, or assume and state:

- **Pivot**: the ingredient, flavor or idea at the center.
- **Context**: home dinner, restaurant menu, competition, product development.
- **Constraints**: diet, allergens, budget, season, equipment, time, skill level.
- **Target**: comforting or surprising? Course (starter, main, dessert, drink)?

Ask at most 3 questions, and only if the answer changes the result. Otherwise write
"Assumptions:" in one line and move on. A professional brief can be terse: read it as
expert and skip the basics.

## Step 1: Aroma card of the pivot

Build it from aromas.md (section 4):

- 3–6 key compounds with descriptors, and the dominant families.
- Taste profile: sweet, sour, salty, bitter, umami; fat; texture; pungency.
- What heat, cutting or fermentation does to it (cooking-chemistry.md).
- Candidate bridges with confidence levels.

If the pivot is not in aromas.md, say so, work from compound families and sensory
descriptors, and mark the conclusions **speculative**.

## Step 2: Generate candidates with three strategies

Aim for 2–3 candidates per strategy (6–9 total).

1. **Food pairing**: partners that share key odorants with the pivot (Ahn et al. 2011).
   Example: strawberry + tomato share furaneol and green (Z)-3-hexenal.
2. **Food bridging**: the pivot and a desired partner share little; find a third
   ingredient that shares compounds with both and put it between them (Simas et al.
   2017). Example: coffee and pineapple are linked through caramel (furaneol in all
   three).
3. **Contrast**: partners that differ on purpose in taste, texture, temperature or
   intensity, and complete the pivot: sweet-salty, fat-acid, rich-bitter, soft-crunchy,
   hot-cold. Many classics are contrasts, not shared aromas (pear and blue cheese).

For each candidate give: the link (compound or contrast), the confidence level, and the
form (raw, roasted, pickled, as an oil, as a powder).

## Step 3: Score the candidates

Use a table. Score 1–5 per criterion. Default weights below; change them to match the
brief (for example, raise novelty for a tasting menu, feasibility for a weeknight).

| Candidate | Strategy | Aroma link (×2) | Taste balance (×2) | Texture / temperature (×1) | Novelty (×1) | Feasibility (×1) | Risk of clash (×1, 5 = low risk) | Total /40 |
|---|---|---|---|---|---|---|---|---|

Rules:
- Score "aroma link" with the confidence level: established 4–5, plausible 3, speculative
  1–2. A contrast candidate scores the link on how clearly it completes the pivot.
- Novelty is not a virtue by itself. A safe pairing that tastes great beats a novel one
  that only sounds clever.
- Keep the top 1–2, and say in one line why the others lost.

## Step 4: The recipe

- Name the dish plainly; a short evocative name is fine if the user wants menu copy.
- Yield, total time, equipment.
- Ingredients **in grams** (and household measures for home cooks), with the role of the
  key ones ("15 g aged balsamic: acid and a second caramel note").
- Steps with temperatures and times. Add a one-line "why" only to the steps where the
  science changes what the cook does.
- Seasoning checkpoints: where to taste and what to adjust.
- **Allergens** (EU list in safety.md) and any safety point (raw egg, alcohol, nitrogen,
  sous-vide times).
- For professionals: mise en place, make-ahead, holding, plating notes, and cost or
  yield issues if relevant.

## Step 5: Test protocol

New combinations fail more often than they succeed. Give the user a cheap way to find
out before committing to the full recipe.

1. **Spoon test (2 minutes).** Before cooking anything, put the pivot and the candidate
   together in one spoon in their simplest form (a piece of strawberry, a drop of tomato
   water, a grain of salt). If it is bad here, it will rarely be good in the dish.
2. **Three doses.** Prepare the key element at three levels: low, target, high (for
   example 0.5×, 1×, 2× the planned amount, or 1%, 2%, 4% of the base). Taste from lowest
   to highest. This tells you where the pairing works and where it tips over.
3. **Blind tasting.** Someone else labels the samples with random 3-digit codes and
   serves them in a different order to each taster. Water and a plain cracker between
   samples. Ask for liking (1–9 scale) and "intensity: too weak / just right / too
   strong". The cook should not be the only taster.
4. **Triangle test (is the difference even noticeable?).** Use it to decide whether an
   expensive ingredient, a bridge element or a cheaper substitute changes anything.
   Each taster gets 3 coded samples: two identical, one different; they must pick the
   odd one out (forced choice). Rotate the 6 possible orders across tasters. Count
   correct answers. Minimum correct for a significant difference (one-sided, α = 0.05,
   chance = 1/3; same values as the ISO 4120 tables):

   | Tasters | 6 | 7 | 8 | 9 | 10 | 12 | 15 | 18 | 20 | 24 | 30 |
   |---|---|---|---|---|---|---|---|---|---|---|---|
   | Correct needed | 5 | 5 | 6 | 6 | 7 | 8 | 9 | 10 | 11 | 13 | 15 |

   If the difference is not detected, keep the cheaper or simpler version. If it is
   detected, run a preference or liking test next: "different" does not mean "better".
5. **Tasting sheet.** Offer this template:

   ```
   Sample code: ___   Dose: ___   Taster: ___
   Liking (1-9): ___
   Intensity of new element: too weak / just right / too strong
   First thing you notice: ______________
   Does it taste like one dish or two foods side by side? ______________
   ```

Iterate: change one variable at a time, re-test.

---

## Output shape

**Chef or home cook (default):**
1. Assumptions in one line; a major allergen in the pivot flagged at once (on a menu,
   say what the substitute dish should avoid).
2. 4–6 distinct ideas, one or two lines each: the dish, and the link that makes it work
   (a shared compound, a bridge or a contrast), in plain words.
3. One fully worked recipe for the strongest idea: grams, temperatures, times, yield,
   make-ahead, plating, seasoning checkpoints, allergens. Professional quantities must
   be realistic (trim and peel losses, portions × covers + margin).
4. A short "test before service" note: 2–3 lines (spoon test, the one variable worth
   testing at three doses).

**R&D, product development, a food scientist, or when asked:** show the aroma card,
the candidate table with confidence levels, the scoring table, and the full test
protocol (blind coding, triangle test with the significance table, tasting sheet).

Never present the scoring as more objective than it is: it is a structured way to
think, and the tasting decides.
