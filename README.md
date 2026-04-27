# Meta-Analysis Paper Materials

This repository contains a complete working package for the paper:

`Comparing Methods for Detecting and Adjusting Small-Study Effects in Meta-Analysis: A Reanalysis of Intravenous Magnesium Trials`

## Contents

- `paper/paper_draft.md`: full draft paper based on the agreed outline
- `paper/outline.md`: section-by-section outline with target emphasis
- `paper/methods_notes.md`: methods wording, including inclusion and exclusion criteria
- `analysis/reanalysis.R`: reproducible R script for the magnesium trial reanalysis
- `references/bibliography.md`: APA-style reference list

## Dataset

The applied part uses `metadat::dat.egger2001`, a published dataset on trials of intravenous magnesium for acute myocardial infarction.

## Reproducibility

Run the analysis script from the repository root:

```sh
Rscript analysis/reanalysis.R
```

The script saves:

- `results/model_summaries.csv`
- `results/results_summary.md`
- `figures/funnel_plot.png`
- `figures/forest_plot.png`

The paper draft already includes the main numerical results from a local run of the script.
