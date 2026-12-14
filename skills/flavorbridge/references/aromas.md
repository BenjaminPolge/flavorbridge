# Aroma map: ingredients, key compounds, bridges

Use this file to explain why two ingredients work together, to find candidates in
creation mode, and to build an "aroma card" for a pivot ingredient.

## How to read this file

- Compounds are listed by their common name. Only compounds documented in the food
  science literature appear here. Never add a molecule that is not in this file or in
  a source you can name. If the user asks about an ingredient that is missing, say
  the analysis is from general knowledge and lower the confidence level.
- "Key" compounds are the ones that matter for the smell, not the most abundant ones.
  A compound present below its odor threshold contributes little or nothing.
- These tables are deliberately short: a few key odorants per food. Most foods contain
  hundreds of volatiles, and many are widely shared (hexanal and other lipid-derived
  aldehydes, Strecker aldehydes such as 3-methylbutanal and phenylacetaldehyde,
  short-chain acids, common esters, linalool). Absence from a row means "not listed
  here", never "absent from the food". Do not claim two foods share nothing on the basis
  of this file.
- Odor descriptors are given in plain words so they can be quoted to a cook.
- Confidence levels for every pairing claim:
  - **established**: the shared compound is a documented key odorant in both foods,
    and the pairing is common in cuisine or validated by tasting.
  - **plausible**: the compound is reported in both foods, but its weight in one of
    them is small or poorly documented, or the pairing is rarely cooked.
  - **speculative**: an inference (chemical family, similar descriptors, a single
    source). Say so and suggest a spoon test.
- Lines tagged **[unverified]** could not be confirmed against a published source when
  this file was written. Treat them as plausible at best and say so.

Main sources:
- Ahn Y-Y, Ahnert SE, Bagrow JP, Barabási A-L. "Flavor network and the principles of
  food pairing." *Scientific Reports* 1:196 (2011). doi:10.1038/srep00196
- Simas T, Ficek M, Díaz-Guilera A, Obrador P, Rodríguez PR. "Food-Bridging: A New
  Network Construction to Unveil the Principles of Cooking." *Frontiers in ICT* 4:14
  (2017). doi:10.3389/fict.2017.00014
- Garg N et al. "FlavorDB: a database of flavor molecules." *Nucleic Acids Research*
  46(D1):D1210–D1216 (2018). doi:10.1093/nar/gkx957
- The key-odorant literature from aroma extract dilution analysis (Grosch, Schieberle
  and colleagues), and Belitz, Grosch & Schieberle, *Food Chemistry*, chapter 5.
- Ingredient-specific sources are listed in sources.md.

---

## 1. Ingredients

### Fruits

| Ingredient | Key compounds | What they smell like |
|---|---|---|
| Strawberry | furaneol, mesifurane, ethyl butanoate, methyl butanoate, ethyl hexanoate, γ-decalactone, (Z)-3-hexenal, linalool | caramel-sweet, fruity ester, peachy, green |
| Pineapple | furaneol, methyl 2-methylbutanoate, ethyl 2-methylbutanoate, methyl hexanoate, ethyl hexanoate, δ-octalactone | caramel, fruity, coconut-like |
| Raspberry | raspberry ketone, α-ionone, β-ionone, (Z)-3-hexenol, furaneol | jammy, violet, green |
| Peach / apricot | γ-decalactone, δ-decalactone, γ-dodecalactone, linalool, β-ionone (apricot) | creamy peach, floral |
| Apple | ethyl 2-methylbutanoate, hexyl acetate, butyl acetate, (E)-2-hexenal, β-damascenone | fruity, green, cooked-apple |
| Pear | ethyl (E,Z)-2,4-decadienoate ("pear ester"), hexyl acetate | ripe pear |
| Banana | isoamyl acetate, isobutyl acetate, eugenol | "banana candy", faint clove |
| Cherry (sour) | benzaldehyde, linalool, eugenol | marzipan, floral, spice |
| Lychee | cis-rose oxide, geraniol, linalool, 2-phenylethanol | rose, floral |
| Mango | δ-3-carene, terpinolene (abundant, odor impact cultivar-dependent), ethyl butanoate, furaneol, lactones | resinous, fruity, caramel |
| Passion fruit | 3-mercaptohexanol, 3-mercaptohexyl acetate, ethyl butanoate | tropical, sweaty-fruity thiol |
| Grapefruit | nootkatone, 1-p-menthene-8-thiol, limonene | grapefruit peel, sulfury-tropical |
| Lemon | limonene, citral (neral + geranial), γ-terpinene, β-pinene | lemon peel, fresh |
| Orange | limonene, octanal, decanal, linalool, ethyl butanoate (juice), valencene | orange peel, waxy, juicy |
| Lime | limonene, citral, γ-terpinene | sharp citrus |
| Cucumber | (E,Z)-2,6-nonadienal, (E)-2-nonenal | cucumber, green |
| Melon / watermelon | (Z)-6-nonenal, (E,Z)-2,6-nonadienal, esters | melon rind, cucumber, fruity |
| Blackcurrant | 4-methoxy-2-methyl-2-butanethiol, 1,8-cineole, ethyl butanoate, (Z)-3-hexenal | catty, minty, fruity, green |
| Coconut | δ-octalactone, δ-decalactone | coconut, creamy |

### Vegetables, fungi, alliums

| Ingredient | Key compounds | What they smell like |
|---|---|---|
| Tomato (fresh) | (Z)-3-hexenal, hexanal, β-ionone, β-damascenone, 2-isobutylthiazole, 6-methyl-5-hepten-2-one, furaneol, methional, 1-penten-3-one, methyl salicylate | green leaf, vine, floral, caramel, cooked-potato |
| Celery (stalk, leaf) | 3-n-butylphthalide, sedanenolide, sedanolides; raw: (Z)-3-hexenal; boiled: sotolon, β-damascenone, β-ionone | celery, green-spicy; boiled: brothy, curry-like |
| Celeriac | assumed close to celery (same species, phthalide family) [unverified] | celery, nutty when roasted |
| Cauliflower, cabbage (cooked) | allyl isothiocyanate, dimethyl trisulfide, dimethyl sulfide, methanethiol | sulfury, cabbagey, sharp |
| Green bell pepper | 2-isobutyl-3-methoxypyrazine | green pepper (very low threshold) |
| Pea | 2-isopropyl-3-methoxypyrazine, hexanal | green pea, earthy |
| Carrot | terpinolene, β-caryophyllene, γ-bisabolene, 2-sec-butyl-3-methoxypyrazine; β-ionone mainly once cooked | woody-terpenic, earthy |
| Mushroom (button) | 1-octen-3-ol, 1-octen-3-one, 3-octanone | mushroom, earthy |
| Shiitake | fresh: 1-octen-3-ol, 1-octen-3-one; dried and rehydrated: lenthionine | earthy-mushroom; sulfury, garlicky when dried |
| Black truffle | dimethyl sulfide, 2-methylbutanal | sulfury, malty |
| White truffle | bis(methylthio)methane | garlicky-gassy (also the main note of most "truffle oil") |
| Garlic | diallyl disulfide, diallyl trisulfide, allyl methyl sulfide (from allicin) | garlic |
| Onion (raw) | (Z)-propanethial S-oxide (tear factor), dipropyl disulfide, thiosulfinates | pungent, sulfury |
| Sweet corn (cooked) | dimethyl sulfide, 2-acetyl-1-pyrroline | creamed corn, popcorn |
| Nori / seaweed | dimethyl sulfide | sea, cooked corn |
| Beetroot | geosmin, 2-sec-butyl-3-methoxypyrazine | earthy, "soil after rain" |

### Herbs and spices

| Ingredient | Key compounds | What they smell like |
|---|---|---|
| Basil | linalool, eugenol, estragole (methyl chavicol), 1,8-cineole | floral, clove, anise, cool |
| Clove | eugenol, β-caryophyllene, eugenyl acetate | clove |
| Cinnamon | cinnamaldehyde, eugenol, coumarin (high in cassia) | cinnamon, sweet hay |
| Vanilla | vanillin, p-hydroxybenzaldehyde, guaiacol, anisyl alcohol | vanilla, smoky, sweet |
| Rosemary | 1,8-cineole, α-pinene, camphor, borneol | eucalyptus, pine, camphor |
| Bay leaf | 1,8-cineole, linalool, eugenol | eucalyptus, floral, clove |
| Cardamom | 1,8-cineole, α-terpinyl acetate, linalool | eucalyptus, sweet-floral |
| Thyme | thymol, carvacrol, p-cymene | thyme, medicinal |
| Oregano | carvacrol, thymol | oregano, pizza |
| Peppermint | menthol, menthone | cooling mint |
| Spearmint | (R)-(−)-carvone | spearmint |
| Caraway | (S)-(+)-carvone, limonene | rye bread |
| Dill | carvone, dill ether, α-phellandrene | dill |
| Anise / fennel / star anise | (E)-anethole | anise, liquorice |
| Tarragon | estragole, (E)-anethole (minor) | anise, herbal |
| Coriander leaf | (E)-2-decenal, (E)-2-dodecenal, decanal | waxy, citrusy; "soapy" to some people |
| Coriander seed | linalool | floral, orange-like |
| Fenugreek (seed, leaf) | sotolon | curry, maple-like, caramel-spicy |
| Cumin | cuminaldehyde, γ-terpinene, p-cymene, β-pinene | cumin, sweaty-warm |
| Black pepper | rotundone, limonene, α-pinene, β-caryophyllene, linalool; piperine (pungency, not smell) | woody-peppery, citrus, pine |
| Sichuan pepper | linalool, limonene; hydroxy-α-sanshool (tingling, not smell) | floral-citrus |
| Ginger | zingiberene, citral, 1,8-cineole; gingerols / shogaols (pungency) | ginger, lemony |
| Lemongrass | citral | lemon |
| Lavender | linalool, linalyl acetate | lavender |
| Bergamot | linalyl acetate, linalool, limonene | Earl Grey |
| Saffron | safranal; picrocrocin (bitter taste) | hay, iodine-like |
| Hops | myrcene, linalool, geraniol, α-humulene | resinous, floral, citrus |
| Rose | β-damascenone, 2-phenylethanol, rose oxide, geraniol, citronellol | rose |
| Mustard / horseradish / wasabi | allyl isothiocyanate (formed when cut or wetted) | sharp, nose-clearing |

### Roasted, fermented, dairy, animal

| Ingredient | Key compounds | What they smell like |
|---|---|---|
| Coffee (roasted) | 2-furfurylthiol, guaiacol, 4-vinylguaiacol, 2-ethyl-3,5-dimethylpyrazine, methional, β-damascenone, furaneol, 2,3-butanedione | roasty, smoky, spicy, caramel, buttery |
| Cocoa / dark chocolate | 3-methylbutanal, 2-methylbutanal, tetramethylpyrazine, trimethylpyrazine, phenylacetaldehyde, linalool, furaneol | malty, nutty-roasty, honey, floral |
| Bread crust | 2-acetyl-1-pyrroline, 6-acetyl-1,2,3,4-tetrahydropyridine, 2,3-butanedione, methional, (E)-2-nonenal | roasty, popcorn, cracker |
| Basmati / jasmine rice, pandan, popcorn | 2-acetyl-1-pyrroline | popcorn, pandan |
| Toasted sesame | 2-furfurylthiol, pyrazines, guaiacol | roasted coffee-like, nutty |
| Roasted peanut | 2-acetyl-1-pyrroline, furaneol, 2,5-dimethylpyrazine, 2-ethyl-3,5-dimethylpyrazine (raw peanut: 2-isopropyl-3-methoxypyrazine) | roasted nut, popcorn, caramel; raw: earthy-green |
| Hazelnut | filbertone ((E)-5-methylhept-2-en-4-one), pyrazines when roasted | hazelnut |
| Almond (bitter) / apricot kernel | benzaldehyde | marzipan |
| Butter | 2,3-butanedione (diacetyl), δ-decalactone, δ-dodecalactone, butanoic acid | buttery, creamy, cheesy |
| Parmesan-type aged cheese | butanoic acid, ethyl butanoate, ethyl hexanoate, 3-methylbutanal, methional | cheesy, fruity, malty, brothy |
| Blue cheese | 2-heptanone, 2-nonanone, 1-octen-3-ol | blue cheese, mushroom |
| Camembert-type rind | 1-octen-3-ol (weakly documented), methional, dimethyl sulfide | mushroom, cabbagey |
| Soy sauce | HEMF ("homofuraneol"), methional, maltol, 4-ethylguaiacol, 2-phenylethanol | caramel, cooked-potato, smoky, rosy |
| Honey | phenylacetaldehyde, β-damascenone, 2-phenylethanol; methyl anthranilate (orange-blossom honey) | honey, floral, grape |
| Caramel | furaneol, maltol, cyclotene, 2,3-butanedione | caramel, burnt sugar, buttery |
| Roast beef | 2-methyl-3-furanthiol, methional, 12-methyltridecanal, pyrazines | meaty, cooked-potato, tallowy, roasty |
| Chicken (cooked) | (E,E)-2,4-decadienal, 2-methyl-3-furanthiol, methional | fried-fatty, meaty |
| Lamb / mutton fat | 4-methyloctanoic acid, 4-ethyloctanoic acid | "muttony", goaty |
| Smoked foods | guaiacol, 4-methylguaiacol, syringol | smoke |
| Oak-aged spirits and wines | whisky lactone (β-methyl-γ-octalactone), vanillin, eugenol, guaiacol | coconut, vanilla, clove, toast |
| Oyster (Pacific, *C. gigas*) | (E,Z)-2,6-nonadienal, 1-octen-3-one | cucumber-melon, sea, metallic-mushroom |

### Wine grapes (for pairing)

| Wine | Key compounds | What they smell like |
|---|---|---|
| Syrah / Shiraz, Grüner Veltliner | rotundone | black pepper |
| Sauvignon blanc | 3-mercaptohexanol, 3-mercaptohexyl acetate, 4-mercapto-4-methylpentan-2-one, 2-isobutyl-3-methoxypyrazine | grapefruit, passion fruit, boxwood, green pepper |
| Gewürztraminer | cis-rose oxide, linalool, geraniol | lychee, rose |
| Muscat | linalool, geraniol, nerol | grapey, floral |
| Riesling (aged) | TDN (1,1,6-trimethyl-1,2-dihydronaphthalene), β-damascenone | "petrol", honeyed |
| Cabernet Sauvignon | 2-isobutyl-3-methoxypyrazine, β-damascenone | green pepper, blackcurrant-jam |

---

## 2. Aroma bridges

A bridge is a compound (or a compound family) that links two or more ingredients.
In food-pairing logic, A and B share the compound. In food-bridging logic (Simas et
al. 2017), A and C share little, but both share compounds with B, so B can sit
between them on the plate.

| Bridge compound | Links | Confidence | Note for the cook |
|---|---|---|---|
| Furaneol (caramel, cooked-strawberry) | strawberry, pineapple, tomato, mango, coffee, caramel, roasted malt | established | Explains strawberry-tomato, pineapple-caramel. Heat and sugar push it up. |
| Rotundone (peppery) | black pepper, Syrah, Grüner Veltliner; also reported in marjoram, oregano, rosemary, thyme | established (pepper, wines); plausible (herbs) | Pepper on the steak, Syrah in the glass. About 1 in 5 people cannot smell it (Wood et al., *J. Agric. Food Chem.*, 2008). |
| 2-acetyl-1-pyrroline (popcorn) | pandan, basmati and jasmine rice, popcorn, bread crust, cooked corn | established | Pandan in rice pudding, corn with toasted bread. Fades fast after cooking. |
| Cis-rose oxide, geraniol (rose) | lychee, rose, Gewürztraminer, Muscat | established | Lychee-rose desserts; Gewürztraminer with lychee or ginger dishes. |
| β-damascenone (cooked apple, rose, honey) | apple, rose, honey, tomato, coffee, many wines | established | A quiet bridge: helps fruit, honey and tomato sit together. |
| Ionones (violet, raspberry) | raspberry, violet, apricot, tomato, carrot, black tea | established for raspberry-violet; plausible for the rest | Raspberry with violet; apricot with raspberry. |
| Lactones (creamy, peach, coconut) | peach, apricot, coconut, butter, cream, oak-aged spirits | established | Peach and cream; coconut and bourbon. |
| Thiols: 3-mercaptohexanol (passion fruit) and 4-mercapto-4-methylpentan-2-one (box, blackcurrant bud, grapefruit) | 3MH: Sauvignon blanc, passion fruit. 4MMP: Sauvignon blanc, grapefruit, blackcurrant bud | established | Sauvignon with passion-fruit or grapefruit dishes. Grapefruit's signature thiol is 1-p-menthene-8-thiol, not 3MH. |
| Methoxypyrazines (green pepper, pea) | green bell pepper, peas, Sauvignon blanc, Cabernet Sauvignon, green chilies | established | Sauvignon with peas, asparagus, green herbs. |
| Citral (lemon) | lemon, lime, lemongrass, ginger, lemon verbena | established | Ginger and lemon; lemongrass as a lemon stand-in. |
| 1,8-cineole (eucalyptus, cool) | rosemary, bay, cardamom, sage, basil, ginger | established | Cardamom with rosemary in a lamb rub; bay and cardamom in custards. |
| Linalool (floral, citrus) | coriander seed, lavender, bergamot, basil, hops, orange | established | Coriander seed with orange; lavender with bergamot (Earl Grey). |
| Eugenol (clove) | clove, basil, bay, cinnamon, banana, oak-aged spirits | established for herbs, spices and oak; plausible for banana (detected only in fresh banana paste) | Basil and clove; banana with warm spices. |
| Anethole / estragole (anise) | anise, fennel, star anise, tarragon, basil | established | Fennel with tarragon; Thai basil with star anise. |
| Benzaldehyde (marzipan) | bitter almond, cherry, apricot kernel, plum stone | established | Cherry and almond; apricot with amaretto. |
| Guaiacol (smoky) | smoked foods, coffee, vanilla, peaty whisky, toasted oak | established | Coffee rub on smoked meat; vanilla with smoky whisky. |
| 2-furfurylthiol (roasted coffee) | coffee, toasted sesame, boiled and stewed beef | established | Coffee with black sesame; a spoon of coffee in a beef stew. |
| 2,6-nonadienal (cucumber) | cucumber, melon, watermelon, Pacific oyster | established for cucumber-melon and Pacific oyster (absent from European flat oyster) | Cucumber-melon salads; cucumber mignonette on oysters. |
| 1-octen-3-ol (mushroom) | mushrooms, Camembert rind, blue cheese, some fish | established | Mushroom with soft-rind cheese. |
| Dimethyl sulfide (sea, cooked corn) | nori, cooked corn, black truffle, cooked cabbage | plausible | Corn with seaweed butter. |
| Sotolon (curry, fenugreek, maple-like) | fenugreek, vin jaune, aged and flor sherry, boiled celery | established (fenugreek, vin jaune); plausible (boiled celery) | Celery soup with a splash of vin jaune or sherry; fenugreek with walnut and aged wine. |
| Pyrazines (roasted) | roasted coffee, cocoa, roasted nuts, seared meat, bread crust | established | Any roasted pair: chocolate and peanut, coffee and hazelnut. |
| Strecker aldehydes (malty: 2- and 3-methylbutanal) | cocoa, aged cheese, bread crust, black truffle, roasted malt | established | Chocolate with aged cheese or malt. |

### Counter-examples worth knowing

- **Same formula, different smell.** (R)-carvone smells of spearmint, (S)-carvone of
  caraway. When a database lists "carvone" for two foods without the form, the link may
  be false. Check which enantiomer before calling it a bridge.
- **Same compound, different dose.** Many sulfur compounds are pleasant at trace level
  and repellent at higher concentration. A shared compound is a lead, not a verdict.
- **Food pairing is not universal.** Ahn et al. (2011) found that North American and
  Western European recipes tend to combine ingredients that share compounds, while
  East Asian and Southern European recipes tend to avoid it. Contrast is a strategy too.
- **Classic pairs with no shared key odorant.** Pear and blue cheese, or melon and ham,
  work on contrast (sweet vs salty, fresh vs funky), not on shared aroma.

---

## 3. Odor thresholds and odor activity values (for the technical user)

The odor activity value (OAV) is concentration divided by odor threshold in the same
matrix. OAV above 1 means the compound can be smelled; ranking by OAV, not by
concentration, tells you what drives an aroma. Thresholds below are orthonasal, in
water, orders of magnitude only: published values for the same compound often differ
10 to 100 times, and they rise in fat, ethanol or sugar-rich matrices.

| Compound | Approx. threshold in water | Why it matters |
|---|---|---|
| 1-p-menthene-8-thiol | ~0.00002–0.0001 µg/L | one of the most potent food odorants; grapefruit |
| 2-isobutyl-3-methoxypyrazine | ~0.002 µg/L | a few ng/L make a wine "green pepper" |
| β-damascenone | ~0.002 µg/L | tiny amounts lift fruit and honey notes |
| 1-octen-3-one | ~0.005 µg/L [unverified] | metallic-mushroom, oysters, blood-like notes |
| β-ionone | ~0.007 µg/L | violet, raspberry |
| rotundone | ~0.008 µg/L (0.016 in red wine) | pepper; about 1 in 5 people cannot smell it |
| geosmin | ~0.01 µg/L | beetroot earthiness; "muddy" off-flavor in fish |
| 2-furfurylthiol | ~0.01 µg/L | roasted coffee |
| 2-acetyl-1-pyrroline | ~0.05–0.1 µg/L | popcorn, fragrant rice, bread crust |
| methional | ~0.2 µg/L | cooked potato, brothy |
| (Z)-3-hexenal | ~0.25 µg/L [unverified] | fresh-cut green, tomato leaf |
| ethyl butanoate | ~1 µg/L | fruity |
| 1-octen-3-ol | ~1 µg/L | mushroom |
| linalool | ~6 µg/L | floral |
| eugenol | ~6–30 µg/L | clove |
| furaneol | ~10–60 µg/L (published values range from 0.03 to >1,000; pH-dependent) | caramel-strawberry |
| vanillin | ~20–200 µg/L | vanilla |
| limonene | ~10 µg/L (published values up to ~200) | citrus peel; abundant but often low OAV |

Practical reading for a cook: a compound with a very low threshold can dominate even
at trace level (one green-pepper pyrazine can shape a whole wine), while an abundant
compound such as limonene can matter less than its quantity suggests.

## 4. Building an aroma card (creation mode)

For a pivot ingredient, list:

1. Its 3 to 6 key compounds from the tables above, with descriptors.
2. Its dominant families (esters, terpenes, lactones, pyrazines, sulfur, aldehydes...).
3. Its taste profile (see taste-balance.md): sweet, sour, salty, bitter, umami, fat,
   texture, pungency.
4. How cooking changes it (see cooking-chemistry.md): fresh notes lost, roasted notes
   gained, enzymes triggered by cutting.
5. Two or three candidate bridges from section 2, with confidence levels.

If the pivot is not in this file, build the card from families and descriptors only,
mark it **speculative**, and say which data is missing.
