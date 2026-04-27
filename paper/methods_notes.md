# Methods Notes

## Recommended Wording

This paper is a focused methodological review with an applied reanalysis rather than a full systematic review. The literature review therefore aimed to identify foundational and comparative methodological work on the detection and adjustment of publication bias or, more broadly, small-study effects in meta-analysis.

### Literature Inclusion Criteria

- Sources that directly discuss methods for detecting or adjusting publication bias or small-study effects in meta-analysis
- Foundational methodological papers on funnel plots, Egger-type regression tests, trim-and-fill, and selection or weight-function approaches
- Comparative or critical papers evaluating the strengths and limitations of these methods
- English-language sources with sufficient detail for methodological interpretation

### Literature Exclusion Criteria

- Sources that do not focus on publication bias or small-study effects in meta-analysis
- Papers that are purely descriptive and make no methodological contribution relevant to the present research question
- Duplicative sources that repeat the same argument without adding useful information
- Sources for which only a brief abstract was available and no adequate methodological details could be verified

### Case-Study Inclusion Criteria

- Trials contained in `metadat::dat.egger2001`
- Studies on intravenous magnesium for acute myocardial infarction
- Studies with sufficient treatment and control group outcome information to compute effect sizes

### Case-Study Exclusion Criteria

- Studies outside the published magnesium trial dataset
- Studies without sufficient outcome data for reanalysis
- Duplicate reports if present

### Analysis Plan

The applied part proceeds in four steps. First, the historical progression of the evidence is reanalyzed by comparing early trials, early trials plus `LIMIT-2`, and the full set of trials including `ISIS-4`. Second, a random-effects meta-analysis is fitted to all studies. Third, funnel plot asymmetry is examined visually and with Egger's regression test. Fourth, trim-and-fill is applied as a sensitivity analysis to assess how the pooled effect changes under an imputed missing-study scenario.

### Interpretation Note

Use the phrase `small-study effects` whenever possible. Funnel plot asymmetry, Egger's test, and trim-and-fill can be informative about possible publication bias, but they do not isolate publication bias from all other mechanisms that can generate asymmetry.
