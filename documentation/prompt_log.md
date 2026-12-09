# Project decision log

| Date (Pacific) | Student request or decision | Work and checks |
| --- | --- | --- |
| Dec 8, 2026 | Use mstyczynski617 for GitHub work. Analyze later earnings by tier and sector while accounting for parent income, using R. | Located the course instructions and Table 3. Checked the source codebook, the raw data key, the input header, the repository owner and the existing files. |
| Dec 8, 2026 | Delegated the benchmark choice and requested publication to the existing Analytics-Project repository. | Chose one national median per birth cohort because earnings are measured at different ages in the same calendar year. Also computed the pooled label for sensitivity. |
| Dec 8, 2026 | Approved using only reporting college-cohorts for outcome comparisons, retaining zero medians and auditing all college records. | Confirmed 24 aggregate rows, 3,459 missing college earnings rows, 26,097 modeled rows and six reported zero medians. |
| Dec 8, 2026 | “Yes, enable the course report on GitHub Pages.” | The signed-in account saved `main` and `/docs` as the publishing source. The public explorer returned 969 records and a $33,000 earnings median for Public colleges in 1980. |
| Dec 8, 2026 | “Okay, we're signed in. Please provide me an outline w/ step-by-step of what I need to do now then, if that's what I have left.” | Checked the report against the course requirements. The first clean GitHub build regenerated the R results but stopped at a LaTeX table. Fixed the table inputs, rebuilt the Overleaf archive, verified the PDF and prepared the remaining-work checklist. [First build](https://github.com/mstyczynski617/Analytics-Project/actions/runs/48248997485) · [Successful build](https://github.com/mstyczynski617/Analytics-Project/actions/runs/48250683901) |

The import audit found a title row in the supplied export. The import script recognizes both CSV header formats. Personal interpretations, judgments about the assistant and the recording belong to the student.

## Work completed under the project request

| Date (Pacific) | Record |
| --- | --- |
| Dec 8, 2026 | Checked the publisher's definitions, documented provenance and the variable dictionary, and audited all 29,580 input records. [Data and audit commit](https://github.com/mstyczynski617/Analytics-Project/commit/97be68ddf159227175508972899b5fae2abbf27c) |
| Dec 8, 2026 | Ran exact matching and a wider-band sensitivity check, fit the earnings regression and linear probability model in R, and generated the figure data. [Analysis commit](https://github.com/mstyczynski617/Analytics-Project/commit/85212a1e0e83381e6c9e827fc7038e56eb4215a8) |
| Dec 8, 2026 | Built nine figures, the interactive explorer, the LaTeX draft and a rehearsal slide deck. [Report and slides commit](https://github.com/mstyczynski617/Analytics-Project/commit/fd5c3d9bd46162317e887172bf2cc8c4c48e24b9) |
| Dec 8, 2026 | Ran the published scripts and inputs in a fresh directory. Compared tables, charts, slides and the 52 combinations in the explorer. [Replication record](replication_check.md) |

Add later prompts, changes and checks as they happen. The original request already supplied the research question and the three problem statements. There is no separate brainstorming exchange in this record.
