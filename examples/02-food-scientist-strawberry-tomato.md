# Example 2 · Food scientist: strawberry, tomato and furaneol

Real output generated with the v1.0 release candidate of FlavorBridge during the blind evaluation (see [tests/blind-eval.md](../tests/blind-eval.md)), unedited. The technical wording switches the skill to scientist depth: key odorants, thresholds, citations and the limits of the food-pairing hypothesis. The blind judge flagged one overclaim in it: "roasted tomato with strawberry... read as one flavor" is a plausible idea nobody has tested. SKILL.md now asks the skill to hedge such asides.

---

**User**

> Which key odorants explain the strawberry–tomato pairing, and is the food-pairing hypothesis actually supported by the data?

**Claude (with FlavorBridge)**

**Short answer:** the strawberry–tomato link rests mainly on two shared key odorants, **furaneol** (caramel, cooked-strawberry) and **(Z)-3-hexenal** (fresh-cut green). The food-pairing hypothesis is supported only partly: it holds as a statistical tendency in some cuisines, not as a general law of liking.

**Shared key odorants**

| Compound | Strawberry | Tomato | Approx. threshold in water | Comment |
|---|---|---|---|---|
| Furaneol (4-hydroxy-2,5-dimethyl-3(2H)-furanone) | Key odorant, high OAV in ripe fruit | Key odorant (Buttery, Takeoka & Ling, *J. Agric. Food Chem.* 43:1638, 1995; Kreissl & Schieberle, *J. Agric. Food Chem.*, 2017) | ~10–60 µg/L, but published values range from 0.03 to >1,000 µg/L and depend on pH | The main bridge. Heat and sugar raise it, which is why roasted tomato with strawberry, or strawberry with balsamic-tomato reductions, read as one flavor |
| (Z)-3-hexenal | Key green note | Key green note (Kreissl & Schieberle, 2017) | ~0.25 µg/L (treat as approximate) | Formed by lipoxygenase seconds after cutting; labile, so it matters in raw and freshly cut preparations and fades with cooking or holding |

Other candidates: β-damascenone (very low threshold, ~0.002 µg/L) is a key tomato odorant and a common bridge between fruits. Linalool is a strawberry odorant and widespread in fruit. Both are probably part of the overlap, but I would not rank them as drivers of this particular pairing without OAV data from the same study.

What is *not* shared matters as much. Strawberry is dominated by esters (ethyl and methyl butanoate, ethyl hexanoate) and mesifurane. Tomato carries 2-isobutylthiazole (green-vine), methional (cooked potato), 1-penten-3-one and 6-methyl-5-hepten-2-one. On top of that, glutamate gives tomato umami and an acid–sugar balance that strawberry echoes. Part of the pairing is therefore structural (sweet–sour–umami), not aromatic.

**Is food pairing supported?**

- **Ahn et al. (*Sci. Rep.* 1:196, 2011, doi:10.1038/srep00196)**, using a ~1,500-compound network over ~56,000 recipes, found that North American and Western European recipes combine ingredients that share compounds more often than chance. East Asian and Southern European recipes tend to avoid shared compounds. So the hypothesis is cuisine-dependent, and in some cuisines its opposite holds.
- **Simas et al. (*Front. ICT* 4:14, 2017, doi:10.3389/fict.2017.00014)** proposed food *bridging*: pairs that share little can be linked by a third ingredient. That fits recipe data better than direct pairing in several cuisines.
- **Methodological limits** (the reason "supported" needs qualifying):
  1. The networks use binary presence/absence of compounds (databases such as FlavorDB, Garg et al., *Nucleic Acids Res.* 2018). Concentration, odor threshold and OAV are ignored, so key odorants are mixed with abundant but sensorially silent volatiles.
  2. Ubiquitous volatiles (hexanal, Strecker aldehydes, short-chain acids, common esters) inflate overlaps.
  3. Stereochemistry is often lost: (R)- and (S)-carvone smell of spearmint and caraway respectively.
  4. The evidence comes from recipe co-occurrence, which is correlational and driven by culture. It is not a sensory test of liking.
  5. Matrix effects (fat, sugar, ethanol) shift thresholds by orders of magnitude.

**Bottom line:** strawberry–tomato is one of the better-grounded cases, because the shared compounds are genuine key odorants in both foods (established). The general hypothesis is a useful heuristic for generating candidates in Western-style cuisine, not a predictor of liking. Sensory testing (triangle tests, liking scales) has to decide. Contrast pairings with no shared key odorant (pear and blue cheese, melon and ham) are just as legitimate.
