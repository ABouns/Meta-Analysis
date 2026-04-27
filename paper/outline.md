# Paper Outline

## Title

`Comparing Methods for Detecting and Adjusting Small-Study Effects in Meta-Analysis: A Reanalysis of Intravenous Magnesium Trials`

## Research Question

How informative are common methods for detecting and adjusting small-study effects in meta-analysis, and how should their results be interpreted in the intravenous magnesium trials on acute myocardial infarction?

## Structure

### 1. Introduction

- Explain why publication bias and small-study effects matter for meta-analysis.
- Introduce the magnesium case as a classic example of a misleading early meta-analytic conclusion.
- State the paper's aim: to compare common methods for detecting and adjusting small-study effects and to assess their limitations.

### 2. Conceptual Background

- Define publication bias.
- Define small-study effects and explain why they are broader than publication bias alone.
- Briefly explain:
  - funnel plots
  - Egger's regression test
  - trim-and-fill
  - selection or weight-function approaches as more advanced alternatives

### 3. Case Study and Analytic Strategy

- Describe the methodological literature selection process.
- State inclusion and exclusion criteria for both the literature review and the case-study dataset.
- Introduce `metadat::dat.egger2001`.
- Explain the analytic steps:
  - historical reanalysis of early trials, early trials plus `LIMIT-2`, and all trials including `ISIS-4`
  - main random-effects model
  - funnel plot inspection
  - Egger-type regression test
  - trim-and-fill sensitivity analysis

### 4. Results of the Reanalysis

- Report how the apparent magnesium benefit weakens as larger evidence is added.
- Report heterogeneity, funnel asymmetry, and trim-and-fill results.
- Emphasize that the methods suggest small-study effects, but do not by themselves prove publication bias.

### 5. Critical Comparison with Existing Literature

- Discuss when funnel plots can be misleading.
- Explain why Egger-type tests are sensitive to heterogeneity and study count.
- Discuss trim-and-fill as a convenient but assumption-heavy adjustment method.
- Contrast these methods with more model-based approaches such as weight-function models.
- Use the magnesium case to show how very large trials can change the meaning of asymmetry.

### 6. Conclusion

- Conclude that common methods are useful as sensitivity tools.
- Stress that they should not be treated as definitive evidence of publication bias.
- Note that triangulation across methods and substantive context is preferable.
