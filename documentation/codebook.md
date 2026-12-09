# Analysis codebook

| field | meaning | source | unit | rule | type | observed | missing_share |
| --- | --- | --- | --- | --- | --- | --- | --- |
| id | College or campus-group identifier | super_opeid | ID | Positive ID | integer | 1 to 41893 | 0 |
| college | Published college or campus-group name | name | name | Published name | character | 2461 distinct | 0 |
| cohort | Birth year | cohort | year | 1980-1991 | integer | 1980 to 1991 | 0 |
| state | State assigned to the reporting institution | state | postal code | 50 states and DC | character | 51 distinct | 0 |
| region | Census region | region | category | 1 Northeast, 2 Midwest, 3 South, 4 West | factor | 4 distinct | 0 |
| sector | Institutional ownership | type | category | 1 public, 2 private nonprofit, 3 for-profit | factor | 3 distinct | 0 |
| tier | Published selectivity and type tier | tier_name | category | See the Table 3 tier definitions | character | 12 distinct | 0 |
| group | Observed tier and ownership combination | tier and type | category | Occupied combinations only | factor | 16 distinct | 0 |
| grouped | Multiple campuses share this college ID | multi | 0/1 | 1 grouped, 0 otherwise | integer | 0 to 1 | 0 |
| count | Published cohort student count | count | students | Positive count | integer | 50 to 30940 | 0 |
| parent | Median parent household income | par_median | 2015 dollars | Rounded to the nearest $100 | integer | 10900 to 301100 | 0 |
| low_share | Share with parents in the bottom national income quintile | par_q1 | fraction | 0 to 1 | numeric | 0.000218839 to 0.713061400 | 0 |
| earnings | Median child individual earnings in 2014, including zeros | k_median | 2015 dollars | Rounded to the nearest $100 | integer | 0 to 121300 | 0 |
| above | College median strictly above the national median for its birth cohort | k_median within cohort | 0/1 | 1 strictly above, 0 at or below | integer | 0 to 1 | 0 |

Definitions are from Opportunity Insights, Table 3, supplemented by Table 1 for the income measurement window and Table 2 for the location assigned to grouped campuses.

[Table 3 definitions](https://opportunityinsights.org/wp-content/uploads/2018/04/Codebook-MRC-Table-3.pdf)
