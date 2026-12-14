# Does FlavorBridge actually help? A blind test

A skill can easily make a strong model *worse*: narrower, longer, more robotic. So
before release, FlavorBridge was tested against the same model without the skill.

## Method

- **Prompts**: 10 real questions covering the three audiences (home cook, professional
  chef, food scientist), wine pairing, an honesty trap, and 3 held-out prompts written
  after the first round. See [`eval/prompts.md`](eval/prompts.md).
- **Two assistants, same model**: one with the skill (it reads `SKILL.md` and loads
  references as instructed), one without. Neither could search the web.
- **Blind judge**: a separate agent, briefed as a Michelin-level head chef, a PhD food
  chemist and a home cook, received each pair of answers as "X" and "Y", order randomized
  per prompt. It scored usefulness, accuracy (with web checks), depth, safety and
  concision, out of 10, and was told not to reward length.
- **Raw outputs** are in [`eval/`](eval/): the prompts, the answers with the skill, and the
  baseline answers.

## Round 1: the first draft lost

| | With skill | Without |
|---|---|---|
| Prompts won (out of 7) | 0 (1 tie) | 6 |
| Total score | 50.5 | 59 |

What went wrong, according to the judge:

1. **Anchoring**: told to use only the compounds in its tables, the skill concluded that
   chocolate and blue cheese "share no compounds", which is false (Strecker aldehydes and
   short-chain acids occur in both). The honesty trap caught the skill, not the baseline.
2. **Machinery leaking into answers**: "my data", "[unverified]", "confidence: high".
3. **Framework bloat**: a 45-point scoring matrix and a triangle-test protocol in front of
   a chef who wanted a dessert.
4. **Rescues too terse**: the baseline offered more options from a normal pantry.

The judge also credited the skill with things the baseline missed: the celery allergen
warning, the raw pineapple enzyme vs gelatin trap, exact odor thresholds, correct
citations.

## Fixes

- References became a verified **floor, not a ceiling**: use them when they apply, use
  general expertise beyond them, never claim "they share nothing" from short tables.
- **Never show the machinery**; express confidence in plain words.
- **Creation mode shows dishes and a worked recipe**; the full scoring and sensory
  protocol only for R&D or on request.
- **Rescues**: fastest fix, then alternatives by what is at hand; process problems
  diagnosed by symptom.

## Round 2: after the fixes

| Prompt | Profile | With skill | Without | Winner |
|---|---|---|---|---|
| P1 split mayonnaise (French) | home cook | 8 | 8 | tie |
| P2 chili too hot, 20 min | home cook | 8.5 | 8 | skill |
| P3 celeriac pre-dessert, 40 covers | chef | 8.5 | 7.5 | skill |
| P4 beurre blanc splitting in service | chef | 8.5 | 8 | skill |
| P5 strawberry-tomato odorants | scientist | 8 | 8.5 | baseline |
| P6 wine with miso black cod | wine | 8.5 | 7.5 | skill |
| P7 chocolate-blue cheese (honesty trap) | trap | 8.5 | 7 | skill |
| P8 olive oil in cookies (held out, French) | home cook | 8.5 | 8 | skill |
| P9 coffee-pineapple dessert (held out) | chef | 8.5 | 7.5 | skill |
| P10 umami synergy, low-salt broth (held out) | scientist | 8 | 9 | baseline |
| **Total** | | **83.5** | **79** | **7 wins, 2 losses, 1 tie** |

Where the skill made the difference, in the judge's words: celery flagged as an EU
allergen on a 40-cover menu, a symptom → cause → fix table usable on the pass, sodium
arithmetic for the low-salt broth, realistic yields, a test before service.

Where it still lost: on the two pure science questions, the baseline went deeper into
the literature. The judge also found an untested sensory claim in an aside and a
batch-weight error in a recipe. Two rules were added after round 2 (hedge asides, check
recipe arithmetic) and the science instructions now say the references are a starting
point, not a limit. These last changes have not been re-tested.

## Limits of this test

- 10 prompts and one judge run: indicative, not proof. The judge is the same model family
  as the assistants.
- Round 2 prompts P1 to P7 were seen while fixing the skill; P8 to P10 were not (the skill
  won 2 of those 3).
- Contributions of new test prompts and human tasting panels are welcome.
