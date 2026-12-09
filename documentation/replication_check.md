# Replication checks

The public repository's six R scripts, HTML template and main TeX source were retrieved into a fresh directory. All eight files were matched to their Git blob IDs before running. The independently held copy of the original CSV matched the Git blob at the input revision recorded in the provenance file.

| Check | Result |
| --- | --- |
| Run the master from a fresh R process | All five numbered steps completed in about 4.7 seconds on the reference computer (`source("scripts/00_run_all.R")` from the repository root). |
| Compare output tables | All 25 CSV tables were byte-identical across runs. |
| Compare the processed CSV and the interactive report | Both files were byte-identical across runs. |
| Compare rendered figures | Each of the nine PDF figures had identical page pixels at the verification resolution. |
| Compare presentation pages | All fifteen rendered pages matched. |
| Inspect the Overleaf archive | All sixteen files matched the underlying TeX sources and figure PDFs. Every referenced table and chart was present. |
| Independently recompute three exact-match gaps | Highly selective public +$4,932.26 (78 matches), selective private nonprofit +$111.80 (2,464), and two-year public −$5,256.65 (2,422). |
| Independently check the interactive data | All 52 birth-cohort and sector selections matched the original CSV for both record count and median. |
| Compile the editable report | After correcting the table input commands, the clean GitHub build ran the R analysis, compiled the LaTeX twice and produced a 15-page draft. References begin on page 13. [Build record](https://github.com/mstyczynski617/Analytics-Project/actions/runs/48250683901) |
| Check the public explorer | Changing both controls to 1980 and Public returned 969 records, median earnings of $33,000 and 35.5% above the national cohort benchmark. Restoring both to All returned 26,097 records and a $26,400 median. [Explorer results](../output/tables/explorer_summary.csv) |

The earnings figures are averages of matched college-cohort medians. The formal course submission still requires the student's personal work and a PDF compiled in Overleaf.
