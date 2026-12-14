# Contributing to FlavorBridge

Thanks for helping the sous-chef study harder. The most valuable contributions are
**sourced aroma data**, **better fixes from real kitchens**, and **trigger tests**.

## Ground rules

1. **Sources or it didn't happen.** Every compound you add to `aromas.md` needs a
   published source: a peer-reviewed paper (ideally a key-odorant study using aroma
   extract dilution analysis, GC-olfactometry or odor activity values), FlavorDB, or a
   food-chemistry textbook. Put the full reference in your pull request and add it to
   `skills/flavorbridge/references/sources.md`.
2. **Key odorants, not just volatiles.** An ingredient can contain hundreds of volatile
   compounds. List the ones that matter for its smell (high odor activity value, or
   confirmed by omission or recombination tests), not the most abundant ones.
3. **No invented molecules, no invented numbers.** If you are not sure, tag the line
   `[unverified]` and explain in the PR.
4. **Original writing only.** Do not copy text from books (flavor thesauri, pairing
   bibles, cookbooks) or from websites. Facts are free; their wording is not.
5. **Confidence levels.** Every bridge or pairing gets `established`, `plausible` or
   `speculative`, as defined at the top of `aromas.md`.
6. **Safety is not optional.** Anything involving raw, wild, preserved, cryogenic or
   concentrated ingredients must be consistent with `safety.md`.

## Adding an ingredient to `aromas.md`

Add a row to the right table:

```markdown
| Ingredient | key compound 1, key compound 2, ... | plain-word descriptors |
```

In your pull request, include:

- the source for each compound (author, year, journal, DOI or URL);
- whether the compound is a key odorant or only present;
- any new bridge it creates, with a confidence level.

## Adding a fix to `fixes.md`

Fix first, as numbered steps; then one sentence of why. Test it in a kitchen before
submitting, and say so in the PR.

## Changing `SKILL.md`

The skill must stay short (under ~8,000 characters, so it also fits a custom GPT
instructions field). If you change the `description`, re-run the prompts in
`tests/trigger-prompts.md` and update its review log.

## Building

```bash
./build.sh   # produces flavorbridge.skill
```

## Pull request checklist

- [ ] Sources added (in the PR and in `skills/flavorbridge/references/sources.md`)
- [ ] Confidence levels set
- [ ] No copied text
- [ ] `./build.sh` runs
- [ ] Trigger tests re-checked if `SKILL.md` changed
