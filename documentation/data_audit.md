# Input audit

The supplied file contains 29,580 records and 84 columns. The ID and birth-year pair has zero duplicates.

The complete field profile gives types, missing shares, distinct values, numerical summaries and frequent categories. [Raw audit](../output/tables/raw_column_audit.csv)

### National aggregates

| super_opeid | cohort | name |
| --- | --- | --- |
| -999 | 1980 | Not Attending College at Ages 19-22 |
| -999 | 1981 | Not Attending College at Ages 19-22 |
| -999 | 1982 | Not Attending College at Ages 19-22 |

### College rows with unavailable earnings

| super_opeid | cohort | name | k_median | par_median |
| --- | --- | --- | --- | --- |
| 30955 | 1980 | ASA Institute Of Business & Computer Technology |  |  |
| 30955 | 1981 | ASA Institute Of Business & Computer Technology |  |  |
| 11484 | 1980 | Advanced Institute Of Hair Design |  |  |

### Published zero earnings medians

| super_opeid | cohort | name | k_median |
| --- | --- | --- | --- |
| 7947 | 1989 | Beth Medrash Govoha Of America | 0 |
| 7947 | 1990 | Beth Medrash Govoha Of America | 0 |
| 7947 | 1991 | Beth Medrash Govoha Of America | 0 |

### Missing inputs among college records

| field | missing |
| --- | --- |
| k_median | 3459 |
| par_median | 3459 |
| par_q1 | 3459 |
| tier |    0 |
| type |    0 |
| region |    0 |
| cohort |    0 |

The source rounds the earnings median to $100. A reported zero is retained. Some IDs represent groups of campuses. Codes for sector and region are categorical labels.
