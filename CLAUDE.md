# Standing rules for Claude Code

## Who I'm working with
The student is **not a programmer**. Claude writes and runs all code. Explain what you did in plain language, briefly, after each step. Avoid jargon or define it.

## Project
BUAN 314-370 reproducible exploratory data analysis in R. Layout is defined in README.md. Do not rename or reorganize folders without asking.

## Non-negotiable rules
1. **Never edit anything in `data/raw/`.** Raw files stay exactly as downloaded. All changes happen in scripts that write to `data/processed/`.
2. **Everything reproducible.** Every table and figure comes from a script. Running `source("scripts/00_run_all.R")` from the project root must rebuild everything from raw data.
3. **No hand-typed numbers** in reports; pull them from script output.
4. **Relative paths only** (use the `here` package). No absolute paths, no `setwd()`.
5. **Set a seed** (`set.seed(314)`) in any script using randomness.
6. **Numbered scripts** (`01_...R`, `02_...R`), each does one job, with a header comment saying what it reads and writes.
7. **Never invent data, sources, citations, or results.** If something is unknown, say so and ask.
8. **Ask before** choosing the dataset, dropping rows, imputing, or any decision that changes the analysis.

## Documentation duties (update as work happens, not at the end)
- `documentation/wrangling_log.md`: one row per cleaning step (what, why, rows before/after, script).
- `documentation/codebook.md`: one row per variable (name, type, units, allowed values, notes).
- `documentation/data_audit.md`: raw-data findings *before* any cleaning.
- `documentation/data_provenance.md`: source, URL, download date, license, citation.
- `documentation/prompt_log.md`: after each working session, append what the student asked and a summary of what came back, including mistakes or corrections.
- `documentation/postmortem.md`: only written at the end, from the student's perspective, with Claude's help if asked.

## Style
- tidyverse style, snake_case names, comments explaining *why*.
- Figures: saved with `ggsave()` to `output/figures/`, labeled axes, readable at report size.
- End every session by confirming the master script still runs cleanly.
- `docs/index.html` is a single hand-written HTML file (no build tools).
