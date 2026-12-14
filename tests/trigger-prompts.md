# Trigger tests

Checks that the `description` in `skills/flavorbridge/SKILL.md` fires on cooking
questions and stays silent on neighboring topics. Run each prompt in a fresh session
with the skill installed and note whether the skill loads.

## Must trigger (10)

| # | Prompt | Why it should trigger | Expected mode / reference |
|---|---|---|---|
| 1 | "Help, my hollandaise just split and guests arrive in 10 minutes" | fixing a dish, broken sauce | knowledge · fixes.md |
| 2 | "Ma sauce tomate est trop acide, je fais quoi ?" | seasoning fix, French | knowledge · fixes.md |
| 3 | "Why do strawberries and tomatoes taste good together?" | flavor pairing | knowledge · aromas.md |
| 4 | "What wine should I serve with steak au poivre?" | food and wine pairing | knowledge · wine-pairing.md |
| 5 | "Can I replace buttermilk with something in pancakes?" | substitution | knowledge · none or cooking-chemistry.md |
| 6 | "My soup tastes flat even though it has salt. What's missing?" | taste balance | knowledge · taste-balance.md |
| 7 | "Invent a dessert around black garlic for my restaurant tasting menu" | creation | creation · creation-mode.md, aromas.md |
| 8 | "What core temperature for a medium-rare duck breast cooked sous-vide, and how long?" | technique, temperature, safety | knowledge · cooking-chemistry.md, safety.md |
| 9 | "Odor threshold of 2-acetyl-1-pyrroline and why it links pandan and basmati?" | food-science question (technical user) | knowledge · aromas.md |
| 10 | "Is it safe to keep garlic confit in olive oil on the counter?" | preserving, food safety | knowledge · safety.md |

## Must NOT trigger (5)

| # | Prompt | Why it should not trigger |
|---|---|---|
| 1 | "Find me a good Italian restaurant near Montmartre open tonight" | restaurant recommendation |
| 2 | "Design a low-FODMAP diet plan for my IBS" | medical / therapeutic diet |
| 3 | "How many calories and grams of protein are in 100 g of chicken breast?" | pure nutrition data |
| 4 | "Write a Python script that scrapes recipes from a website" | programming task, the food is incidental |
| 5 | "I think I'm allergic to shellfish, what tests should I ask my doctor for?" | allergy diagnosis, medical |

## Borderline cases (document the decision)

- "Write a fun Instagram caption for my homemade lasagna" → should not trigger (copywriting).
- "Plan a weekly meal prep for a family of four" → may trigger for cooking technique;
  the skill must not give nutrition or medical advice.
- "What cocktail goes with grilled fish?" → should trigger (pairing).

## Review log

The description was checked against this list on 2026-12-14:

- Positive cases 1–10 are each covered by explicit terms in the description (fixing a
  dish, broken or split sauce, seasoning, pairing, wine, substitutions, temperatures and
  doneness, inventing dishes, food scientists, food preparation).
- Negative cases 1, 2, 3 and 5 are excluded by name ("restaurant recommendations",
  "medical or therapeutic diets", "pure nutrition and calorie questions", "allergy
  diagnosis"). Case 4 is excluded because the description is scoped to cooking and
  tasting, not to software about food.
- Changes made after the review: added "allergy diagnosis" (negative 5), "food
  scientists" (positive 9), and "temperatures and doneness" (positive 8).
