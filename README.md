<div align="center">

<img src="assets/banner.svg" alt="FlavorBridge: a frying pan with aroma molecules rising like steam. Your AI sous-chef with a PhD in flavor chemistry." width="100%">

</div>

<div align="center">

**Your AI sous-chef with a PhD in flavor chemistry.**

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Claude Skill](https://img.shields.io/badge/Claude-skill-d97757.svg)](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/overview)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

</div>

FlavorBridge is a single skill that turns Claude into a cook who knows *why* food tastes
the way it does. It rescues split sauces at the stove, explains why strawberry and
tomato share a caramel molecule, and invents new dishes with a scoring table and a
tasting protocol, not just a vibe.

## Why?

- **Flavor is mostly smell, and smell is chemistry.** A few hundred key aroma
  compounds, often active at parts per billion, decide whether two ingredients click.
- **Shared molecules are a real lead.** Network studies of tens of thousands of recipes
  found that North American and Western European cuisines favor ingredients that share
  compounds, while East Asian and Southern European cuisines tend to avoid them
  (Ahn et al., 2011).
- **A third ingredient can bridge two strangers.** "Food bridging" explains pairings that
  share little directly but connect through a middle ingredient (Simas et al., 2017).
- **Science only helps if it changes what you do.** So FlavorBridge gives the fix first
  and one line of why, and keeps the lecture for people who ask for it.

## Who it's for

| You are... | You get... |
|---|---|
| A home cook | the fix in plain steps, household measures, one line of why |
| A professional chef | ratios, percentages, temperatures, holding times, yields, test protocols |
| A food scientist | key odorants, odor thresholds and activity values, mechanisms, sources |

It reads your wording and sets the depth. It answers in your language.

## Demos

Condensed excerpts of real answers. Full versions (one corrected yield, noted) are in [`examples/`](examples/).

### 1. Sauce rescue, for a chef in service

```text
> My beurre blanc keeps splitting when I hold it through a 2-hour service.
  Fix my process.

Holding beurre blanc for 2 h almost always fails for one of three reasons:
temperature drift, evaporation, or too little water phase from the start.

What you see                          Cause                     Fix on the pass
Greasy sheen, butterfat pooling       Too hot: above ~60 °C     Off heat, whisk in 1 tbsp cold
                                      the butterfat separates   cream, remount with cold butter
Fine at first, greasier over the      Evaporation: the water    Top up 10-15 g warm water per
first hour, then breaks               phase is gone             ~250 g butter every 20-30 min

Corrected process: don't reduce à sec, add ~10% cream as a stabilizer,
mount cold, probe it: never above 55 °C, hold at 50-55 °C...
```

### 2. Strawberry + tomato, explained by one molecule

```text
> Which key odorants explain the strawberry-tomato pairing, and is the
  food-pairing hypothesis actually supported by the data?

Short answer: the link rests mainly on two shared key odorants, furaneol
(caramel, cooked strawberry) and (Z)-3-hexenal (fresh-cut green).

Furaneol is a key odorant in both (Buttery et al. 1995; Kreissl & Schieberle
2017). Heat and sugar raise it, so roasting the tomato strengthens the bridge.
(Z)-3-hexenal forms seconds after cutting and fades with cooking: it matters
in raw, freshly cut preparations.

Is food pairing supported? Partly. Ahn et al. (2011) found it in North American
and Western European recipes; East Asian and Southern European ones tend to
avoid shared compounds. It is a good idea generator, not a law of liking.
```

### 3. Creation mode: a dessert that links coffee and pineapple

```text
> I want a dessert that links coffee and pineapple. What actually connects
  them, and how would you build the plate?

What connects them: furaneol, the caramel odorant, is a documented key odorant
in both. Roast the pineapple, caramelize the sugar, and they meet in the middle.
Constraint: raw pineapple bromelain stops gelatin setting and turns dairy bitter.

Ideas: 1. Roasted pineapple, coffee crémeux, dark caramel jus
        2. Brown-butter pineapple tatin, coffee ice cream
        3. Raw pineapple carpaccio, cold-brew coffee granita, lime ...

Worked recipe (20 portions): roasted pineapple in dark caramel (175-180 °C),
cold-infused coffee crémeux (12 h at 4 °C keeps the fruity top notes),
raw pineapple-lime salsa, coffee crumble. Allergens: milk, eggs, gluten.
Test before service: coffee infusion at 20 / 30 / 45 g per 500 g dairy.
```

## Does it actually help?

We tested it blind against the same model without the skill, on 10 questions from home
cooks, chefs and food scientists. **The first draft lost 6 out of 7.** It was anchored to
its own tables, leaked jargon and buried chefs under frameworks. After the fixes, the
skill won **7 of 10** (2 losses, 1 tie), including 2 of 3 questions written after the
fixes. Full method, scores, raw answers and limits: [tests/blind-eval.md](tests/blind-eval.md).

## Installation

### Claude Code

```bash
git clone https://github.com/BenjaminPolge/flavorbridge.git
mkdir -p ~/.claude/skills
cp -r flavorbridge/skills/flavorbridge ~/.claude/skills/
```

Restart Claude Code. The skill loads on its own whenever you talk about cooking.

### claude.ai (and the Claude desktop app)

1. Download `flavorbridge.skill` from the [latest release](https://github.com/BenjaminPolge/flavorbridge/releases/latest)
   (or run `./build.sh`).
2. Open **Settings → Capabilities → Skills**, click **Upload skill**, pick the file.
3. Make sure the skill is toggled on. Code execution must be enabled for skills.

### ChatGPT (custom GPT)

1. Create a GPT (**Explore GPTs → Create → Configure**).
2. Paste the content of `skills/flavorbridge/SKILL.md` (without the `---` frontmatter
   block) into **Instructions**. It is under 8,000 characters on purpose.
3. Upload every file of `skills/flavorbridge/references/` as **Knowledge**.
4. Add one line to the instructions: *"The reference files mentioned are in your
   knowledge; search them when the table says to load one."*

## How it works

```
skills/flavorbridge/
├── SKILL.md                    # principles, routing, honesty and safety rules (short)
└── references/                 # loaded only when the question needs them
    ├── aromas.md               # ingredients → key odorants, aroma bridges, odor thresholds
    ├── taste-balance.md        # 5 tastes, umami synergy, salt vs bitter, chemesthesis, temperature
    ├── cooking-chemistry.md    # Maillard, caramel, doneness, extraction, enzymes, emulsions, gels
    ├── wine-pairing.md         # structural rules, aromatic bridges, beer, sake, tea, no-alcohol
    ├── fixes.md                # too salty, too spicy, split sauces, burnt pots...
    ├── creation-mode.md        # the invention procedure and the tasting protocol
    ├── safety.md               # toxic ingredients, botulism, LN2, sous-vide, essential oils, allergens
    └── sources.md              # references for technical users
```

**Knowledge mode** (default): any cooking question gets a chef's answer first. Science
appears only when it changes what you should do, in one or two sentences.

**Creation mode**: ask it to invent something and it reasons through a procedure:

1. **Brief**: pivot ingredient, context, constraints (assumptions stated, max 3 questions).
2. **Aroma card**: key compounds of the pivot, families, taste profile, what cooking does.
3. **Candidates** from three strategies: food pairing (shared compounds), food bridging
   (a third ingredient in between), and contrast (sweet-salty, fat-acid, hot-cold...).
4. **Scoring**: aroma link, taste balance, texture, novelty, feasibility, clash risk.
5. **Recipe** in grams with temperatures, realistic yields and an allergen line.
6. **Test protocol**: spoon test and three doses before service.

A chef sees the ideas and a worked recipe, not the framework. Ask for the R&D version
(or talk like a food scientist) and you also get the aroma card, the scoring table and
the full sensory protocol: blind coding, a triangle test with its significance table,
and a tasting sheet.

**Honesty by design**: no invented molecules or citations. Every pairing claim is
weighed as *established*, *plausible* or *speculative* and said in plain words; a short
list of data points that could not be verified is tagged in the files. Shared compounds
are treated as a lead, not a proof, and the short aroma tables are never used to claim
that two foods "share nothing".

## Safety first

FlavorBridge never hands out the unsafe version of a method. It knows the classic
kitchen hazards and gives the safe route in one line: raw kidney beans, garlic in oil at
room temperature, low-acid home canning, sous-vide time and temperature, liquid nitrogen
and dry ice, essential oils, bitter almonds and apricot kernels, wild mushrooms, curing
salts. Every invented recipe ends with the EU 14 allergens it contains. It stays out of
medical diets and allergy diagnosis.

It is a cooking assistant, not a food-safety authority: for professional HACCP plans,
follow your local regulations.

## Contributing

The best contributions are **new ingredients for `aromas.md` with a published source**
(key-odorant studies, FlavorDB, textbooks), kitchen-tested fixes, and trigger tests.
Read [CONTRIBUTING.md](CONTRIBUTING.md): sources required, original wording only,
confidence level on every pairing.

## Credits & sources

- Ahn Y-Y, Ahnert SE, Bagrow JP, Barabási A-L. *Flavor network and the principles of
  food pairing.* Scientific Reports 1:196 (2011). [doi:10.1038/srep00196](https://doi.org/10.1038/srep00196)
- Simas T, Ficek M, Díaz-Guilera A, Obrador P, Rodríguez PR. *Food-Bridging: a new
  network construction to unveil the principles of cooking.* Frontiers in ICT 4:14
  (2017). [doi:10.3389/fict.2017.00014](https://doi.org/10.3389/fict.2017.00014)
- Garg N et al. *FlavorDB: a database of flavor molecules.* Nucleic Acids Research
  46(D1):D1210–D1216 (2018). [doi:10.1093/nar/gkx957](https://doi.org/10.1093/nar/gkx957)
- The key-odorant studies of the Grosch and Schieberle groups and many others: the full
  list is in [`sources.md`](skills/flavorbridge/references/sources.md).

All text in this repository is original. Facts come from the scientific literature;
no wording is taken from cookbooks or flavor thesauri.

---

For terminal lovers, the same logo in ASCII:

```text
                               )      (      )
                              (      )      (
                               )    (        )
                              (      )      (
                    .-'''''''''''''''''''''''''''''''''-.
                  .'      __              __            '.
                 /     __/  \__        __/  \             \
                |     /  \__/  \      /  \__/              |
                |     \__/  \__/      \__/  \              |=============================o
                 \       \__/            \__/             /
                  '.                                    .'
                    '-.________________________________.-'
███████╗██╗      █████╗ ██╗   ██╗ ██████╗ ██████╗ ██████╗ ██████╗ ██╗██████╗  ██████╗ ███████╗
██╔════╝██║     ██╔══██╗██║   ██║██╔═══██╗██╔══██╗██╔══██╗██╔══██╗██║██╔══██╗██╔════╝ ██╔════╝
█████╗  ██║     ███████║██║   ██║██║   ██║██████╔╝██████╔╝██████╔╝██║██║  ██║██║  ███╗█████╗
██╔══╝  ██║     ██╔══██║╚██╗ ██╔╝██║   ██║██╔══██╗██╔══██╗██╔══██╗██║██║  ██║██║   ██║██╔══╝
██║     ███████╗██║  ██║ ╚████╔╝ ╚██████╔╝██║  ██║██████╔╝██║  ██║██║██████╔╝╚██████╔╝███████╗
╚═╝     ╚══════╝╚═╝  ╚═╝  ╚═══╝   ╚═════╝ ╚═╝  ╚═╝╚═════╝ ╚═╝  ╚═╝╚═╝╚═════╝  ╚═════╝ ╚══════╝
```

---

<div align="center">

Made by **Benjamin Polge** · [benjaminpolge.com](https://benjaminpolge.com)

MIT licensed. Cook boldly, taste everything, cite your molecules.

</div>
