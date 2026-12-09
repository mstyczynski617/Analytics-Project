# Wrangling log

| step | before | after | reason | removed |
| --- | --- | --- | --- | --- |
| Read CSV | 29580 | 29580 | Recognize the optional title line before the 84-field header. |    0 |
| Keep specific colleges | 29580 | 29556 | National aggregates with IDs -999 and -1 are outside the population. |   24 |
| Require recorded model fields | 29556 | 26097 | A missing earnings median cannot supply a target. All missing model inputs occur in these same rows. | 3459 |
| Label and derive | 26097 | 26097 | Decode tier-sector combinations and region, retain reported zeros and create the same-cohort label. |    0 |

The original CSV stays intact. The coverage table includes every positive-ID record. Each retained row receives weight one.
Figures pool only for display. The two diagnostic scatterplots round each coordinate down to a $2,500 cell and place its center on the plot. Classification bins have width 0.10. The explorer uses $5,000 earnings bins. All models use the original values.
All dollar figures use 2015 purchasing power. Ties to the cohort threshold receive zero. Scripts/01 through 05 reproduce these steps.
