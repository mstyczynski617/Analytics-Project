# Family income and earnings after college

**Styczynski · BUAN 314-370 · R**

How much do students' later earnings differ across college tiers and sectors after accounting for parent income? Among matched records, public two-year colleges averaged **$5,257 below** selective public colleges, highly selective public colleges averaged **$4,932 above**, and selective private nonprofits averaged **$112 above**. Each comparison matches birth year and published median parent income. The three estimates use 2,422, 78 and 2,464 matched college-cohorts, respectively. The population includes attendees who did not graduate.

## Project materials

| Item | Open |
| --- | --- |
| Interactive report | [Open the live report on GitHub Pages](https://mstyczynski617.github.io/Analytics-Project/) · [Offline HTML download](https://github.com/mstyczynski617/Analytics-Project/raw/refs/heads/main/docs/index.html) |
| Static report | [Read the compiled draft](report/college_earnings_draft.pdf) · [Open the project in Overleaf](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fraw.githubusercontent.com%2Fmstyczynski617%2FAnalytics-Project%2Fmain%2Freport%2Foverleaf_project.zip) · [Download the Overleaf ZIP](https://github.com/mstyczynski617/Analytics-Project/raw/refs/heads/main/report/overleaf_project.zip) · [Editable LaTeX](report/static/main.tex) |
| Presentation | [Figure slides in PDF](presentation/college_earnings_slides.pdf) · [Timing and recording status](presentation/README.md) |
| Numeric results | [Matched tier comparisons](output/tables/tier_comparisons.csv) · [Model metrics](output/tables/model_performance.csv) · [Example predictions](output/tables/example_predictions.csv) |
| Finishing the submission | [Step-by-step checklist](documentation/submission_checklist.md) · [AI collaboration worksheet](documentation/postmortem.md) · [Dated evidence](documentation/postmortem_evidence.md) |
| Documentation | [Proposal](documentation/proposal.md) · [Source](documentation/data_provenance.md) · [Codebook](documentation/codebook.md) · [Audit](documentation/data_audit.md) · [Cleaning](documentation/wrangling_log.md) · [Exploration record](documentation/eda_plan.md) · [Equations](documentation/model_equations.md) · [Decision log](documentation/prompt_log.md) · [Personal postmortem worksheet](documentation/postmortem.md) |

## Questions for a state higher-education board

1. **Descriptive.** Among U.S. students born in 1980–1991, how much do college-cohort median adult earnings differ across tiers and sectors at similar median parent incomes? Match the birth year and median parental income, rounded by the publisher to $100.
2. **Predictive.** At enrollment, estimate a college cohort's median adult earnings and whether it will exceed the national median across colleges for its birth year. Inputs are family-income composition, tier, sector, region and birth cohort. Both ordinary linear models use the full analysis sample as required by the course. The historical records contain information gathered through ages 19–22. An enrollment-time deployment needs a verified snapshot of the inputs and separate performance testing.
3. **Prescriptive.** How should a board divide a fixed access-grant budget across its state's colleges to maximize the expected number of bottom-quintile students whose own adult earnings clear the benchmark, with no college receiving over 10%? This proposal requires grant costs, eligible capacity and evidence of individual grant effects.

## Run in R or RStudio

1. Download the repository ZIP from the green **Code** button and extract it, or clone this repository. Keep the supplied mrc_table3.csv at the project root.
2. Open the folder as an existing RStudio project, or set R's working directory to the extracted folder containing README.md.
3. Once per computer, install the two analysis packages with `install.packages(c("ggplot2", "jsonlite"))`. On a system without a zip command, also install the `zip` R package to rebuild the Overleaf ZIP.
4. Run `source("scripts/00_run_all.R")` from the R console. The local reference run takes about five seconds. The HTML and PDF slides open directly. For the course PDF, upload the Overleaf ZIP as a new project and compile main.tex.

The pinned input is already in this repository. If absent locally, the script can download that revision into data/raw and verify it. The source is Opportunity Insights Table 3. A standalone redistribution license is not stated on the catalog entry. [Source and exact checksum](documentation/data_provenance.md)

## Reproduction map

| Run order and script | Reads | Writes | R packages |
| --- | --- | --- | --- |
| [00_run_all.R](scripts/00_run_all.R) | Project root | Creates output folders and runs steps 01–05 | base, optional here |
| [01_data.R](scripts/01_data.R) | Original Table 3 CSV | Processed data, codebook, raw audit, row ledger | base, stats, utils, tools |
| [02_explore.R](scripts/02_explore.R) | College records and complete observations | Distributions, coverage, matched gaps, overlap, correlations and explorer counts | base, stats |
| [03_models.R](scripts/03_models.R) | Complete observations | Two fits, college-clustered coefficient tables, confusion matrix, scenarios, diagnostics and equations | base, stats |
| [04_figures.R](scripts/04_figures.R) | Exploration and model summaries | Nine vector PDF charts in output/figures | ggplot2, grDevices |
| [05_reports.R](scripts/05_reports.R) | Computed tables, plots and hand-written templates | docs/index.html, LaTeX tables, Overleaf ZIP and presentation PDF | jsonlite, grid, grDevices, utils, optional zip |

Raw inputs stay intact. The analysis-ready table is written to data/processed. Output tables and plotted quantities come from the same scripts. The report and slides live under report and presentation. [Software versions](documentation/software.md) · [Replication checks](documentation/replication_check.md)

## AI assistance and student review

OpenAI Codex wrote, ran and checked the R code and built the report drafts. The student chose the research question, supplied the three decision problems, approved the analysis population and delegated the benchmark choice. The student completes the final interpretation and recommendation, personal postmortem and on-camera presentation. The published models were evaluated in sample.
