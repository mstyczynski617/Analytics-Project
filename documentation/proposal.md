# Earnings after college and family income

## Descriptive question

How much do median adult earnings differ across college tiers and sectors among students from similar family-income backgrounds? A state higher-education board can compare U.S. college and college-group cohorts born from 1980 through 1991. For each tier and sector, the comparison uses students born in the same year at institutions with the same published median parental income. A persistent gap can identify a group for closer review.

## Predictive question

At enrollment, the board wants to predict a cohort's median adult earnings in dollars and whether its median will exceed the national median across reporting colleges for that birth cohort. Predictors are median parental income, the share from bottom-quintile families, the observed college tier and sector, region, and birth year. The two course models illustrate this decision retrospectively. Real deployment requires parent-income and enrollment information demonstrably available on the scoring date, a specified future earnings age and validation on subsequent cohorts.

## Prescriptive question

How should the board allocate a fixed access-grant budget across eligible colleges in its state to maximize the expected number of bottom-quintile students whose **own** adult earnings cross the national college-median benchmark for their cohort? Each college may receive at most 10% of the budget. The classifier describes a whole college cohort. The grant objective needs a separate estimate for eligible students and the additional benefit of awarding a grant.

Let B be the state budget, c_i the cost of one grant at college i, g_i the integer number of grants, and n_i the number of eligible applicants who could take up an award. Let delta_i be the estimated increase, caused by one grant, in the probability that a recipient's earnings exceed the benchmark. Under constant effects and no spillovers, maximize the sum of g_i times delta_i, with total spending equal to B, spending at each college at most 0.10B and 0 <= g_i <= n_i. If award sizes prevent exact spending, the board needs an explicit remainder rule. The cap requires at least ten eligible institutions with enough combined capacity. Variable effects would require grant-by-grant estimates. A state, budget, award costs, eligible counts, a common outcome age and credible grant-effect estimates are inputs for the later allocation study.

Table 3 includes bottom-parent-quintile transition rates to national **student** income quintiles. Their cutoffs differ from this project's median across **college** medians. A randomized grant offer or credible eligibility cutoff with linked earnings could estimate the incremental probability for the board's chosen target. A proposed alternative policy objective is simply to fund access at institutions with above-benchmark cohort outcomes. That alternative counts placements and answers a different question.

## Data viability

| Criterion | Evidence for this question |
| --- | --- |
| Access | Opportunity Insights lists Table 3 as a downloadable longitudinal college table. The repository contains the supplied CSV. |
| Reuse terms | The publisher offers public access. A separate license for redistribution of this standalone CSV was not located on its landing page. The original project repository already contains the copy used here. |
| Relevance | Both median individual child earnings and median parental household income are available. |
| Granularity | One reporting college or campus group per birth cohort. The board can compare institutions, with grouped systems identified. |
| Size | 29,580 rows before applying the population definition. |
| Variable mix | Earnings, parent income, bottom-quintile share, count, sector, tier, region and a derived binary outcome. |
| Correlation | The raw eligibility screen gives a Pearson correlation of 0.567 between parent and child medians and 0.539 between the parent median and the derived same-cohort label. Reproduce these values in the correlation table. |
| Definitions | The original Table 3 codebook explains units and categories. Tables 1 and 2 explain measurement windows and grouped campuses. |
| Provenance | Chetty, Friedman, Saez, Turner and Yagan, Opportunity Insights. See data_provenance.md. |
| Privacy | The public records describe cohorts and institutions. The unit and the checks use no student identifiers. |
| Future prescription | The 10% cap is implementable with a state roster, grant costs and capacities. Additional grant-effect data are required to estimate incremental outcomes. |

The national descriptive sample includes all reporting states and DC. No state or dollar budget has been assumed for the proposal.
