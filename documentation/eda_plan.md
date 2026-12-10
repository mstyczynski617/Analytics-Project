# Exploration record

The student owns the expectation and interpretation columns. Use the linked tables to check each numerical answer and record your interpretation in your own words. Expectations recorded after seeing these tables should be labeled retrospective.

| Sub-question | Output in output/tables | Measure or comparison | What I expect | What I found |
| --- | --- | --- | --- | --- |
| What is the distribution of earnings medians? | variable_distributions.csv, earnings_histogram.csv | College-cohort quartiles and histogram | | From 26,097 records, there was an average of $28,236 and the median was $26,400. The middle fell between $19,200 and $34,700 and the highest value was $121,300.|
| How do family incomes and bottom-quintile shares vary? | variable_distributions.csv | Parent median and bottom-quintile fraction | | |
| Which tiers actually occur in each sector? | observed_tier_sector_cells.csv | Counts by tier and sector | | |
| How different are the unadjusted sector medians? | sector_summary.csv | Medians of college medians | | |
| Does the pattern persist at similar family incomes? | parent_income_bands_by_sector.csv | Within each band, average earnings median by sector | | |
| How much do individual tier-sector groups differ from selective public colleges at the same parental income and age? | tier_comparisons.csv | Exact matches and mean gaps | | |
| How many institutions support each matched comparison? | tier_comparisons.csv | Matched rows, distinct IDs and coverage | | |
| Do wider parent-income brackets change the conclusion? | tier_comparisons_5000_brackets.csv | Repeat the matching with $5,000 brackets | | |
| How much did the national benchmark and reporting coverage vary by birth year? | cohort_coverage_and_benchmarks.csv | Median and counts per birth year | | |
| How does that pattern differ by sector? | sector_by_cohort.csv | Sector median within each cohort | | |
| How does a pooled benchmark affect labels? | benchmark_sensitivity.csv | Share of changed rows by cohort | | |
| How closely are income, access and the binary target associated? | correlations.csv | Pearson matrix on complete rows | | |

**Two spreadsheet checks.** In the processed CSV, filter cohort to 1980 and take the median of earnings. For a second check, filter sector to Public and compare the median of earnings with the corresponding sector_summary cell. In both checks the denominator is college-cohort rows.
