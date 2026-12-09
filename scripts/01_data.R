# Read the original CSV, audit all 84 fields, then write the approved analysis sample and codebook.
candidates <- c(Sys.getenv("MRC_CSV", unset = ""), project_path("mrc_table3.csv"),
                project_path("data", "raw", "mrc_table3.csv"))
input <- candidates[nzchar(candidates) & file.exists(candidates)][1]
if (is.na(input)) {
  pinned <- paste0("https://raw.githubusercontent.com/mstyczynski617/Analytics-Project/",
                   "8491a92c468c1140f0e061ddc384e79224f4f9f0/mrc_table3.csv")
  staged <- tempfile(tmpdir = project_path("data", "raw"))
  download.file(pinned, staged, mode = "wb", quiet = TRUE)
  if (unname(tools::md5sum(staged)) != "bc2fdf5d97c42cf5f98cccd67800b774") {
    stop("Downloaded bytes differ from the pinned project input.")
  }
  input <- project_path("data", "raw", "mrc_table3.csv")
  if (file.exists(input) || !file.rename(staged, input)) stop("Could not install the raw input safely.")
}
title_line <- trimws(readLines(input, n = 1, warn = FALSE))
if (title_line != "mrc_table3" && !startsWith(title_line, "super_opeid,cohort,")) {
  stop("Unexpected CSV header. Use Opportunity Insights Table 3.")
}
raw <- read.csv(input, skip = as.integer(title_line == "mrc_table3"),
                na.strings = c("", ".", "NA"), stringsAsFactors = FALSE, check.names = FALSE)
key <- c("super_opeid", "cohort")
stopifnot(identical(dim(raw), c(29580L, 84L)), !anyNA(raw[key]), !anyDuplicated(raw[key]),
          setequal(raw$cohort, 1980:1991))
profile <- function(column) {
  x <- raw[[column]]
  obs <- x[!is.na(x)]
  stats <- if (is.numeric(x)) c(min(obs), median(obs), mean(obs), max(obs)) else rep(NA_real_, 4)
  modes <- if (is.numeric(x)) "" else {
    common <- head(sort(table(obs), decreasing = TRUE), 3)
    paste(paste0(names(common), " (", as.integer(common), ")"), collapse = ", ")
  }
  data.frame(field = column, type = class(x)[1], missing = sum(is.na(x)),
             missing_share = mean(is.na(x)), distinct = length(unique(obs)), min = stats[1],
             median = stats[2], mean = stats[3], max = stats[4], frequent_categories = modes)
}
audit <- do.call(rbind, lapply(names(raw), profile))
save_table(audit, "raw_column_audit")
college <- raw[raw$super_opeid > 0, ]
needed_fields <- c("k_median", "par_median", "par_q1", "tier", "type", "region", "cohort")
college$observed <- complete.cases(college[needed_fields])
missing_by_field <- data.frame(field = needed_fields,
                               missing = vapply(college[needed_fields], function(x) sum(is.na(x)), integer(1)))
save_table(missing_by_field, "missing_model_fields")
stopifnot(all(college$observed == !is.na(college$k_median)))
observed <- college[college$observed, ]
sector_levels <- c("Public", "Private nonprofit", "For-profit")
region_levels <- c("Northeast", "Midwest", "South", "West")
group_labels <- c("1_2" = "Ivy Plus nonprofit", "2_1" = "Other elite public", "2_2" = "Other elite nonprofit",
                  "3_1" = "Highly selective public", "4_2" = "Highly selective nonprofit",
                  "5_1" = "Selective public", "6_2" = "Selective nonprofit",
                  "7_1" = "Nonselective four-year public", "8_2" = "Nonselective four-year nonprofit",
                  "9_1" = "Two-year public", "9_2" = "Two-year nonprofit", "10_3" = "Four-year for-profit",
                  "11_3" = "Two-year for-profit", "12_1" = "Under two years, public",
                  "12_2" = "Under two years, nonprofit", "12_3" = "Under two years, for-profit")
group_code <- paste(observed$tier, observed$type, sep = "_")
d <- data.frame(id = observed$super_opeid, college = observed$name, cohort = observed$cohort,
                state = observed$state, region = factor(region_levels[observed$region], levels = region_levels),
                sector = factor(sector_levels[observed$type], levels = sector_levels),
                tier = observed$tier_name, group = unname(group_labels[group_code]),
                grouped = observed$multi, count = observed$count, parent = observed$par_median,
                low_share = observed$par_q1, earnings = observed$k_median, stringsAsFactors = FALSE)
d$group <- relevel(factor(d$group), ref = "Selective public")
# Exactly one row for each reporting college and birth year. Every college counts once within its cohort.
cohort_benchmark <- ave(d$earnings, d$cohort, FUN = median)
d$above <- as.integer(d$earnings > cohort_benchmark)
stopifnot(nrow(college) == 29556L, nrow(d) == 26097L, length(unique(d$id)) == 2463L,
          !anyNA(d), !anyDuplicated(d[c("id", "cohort")]), nlevels(d$group) == length(group_labels),
          all(d$low_share >= 0 & d$low_share <= 1), all(d$parent > 0), all(d$earnings >= 0),
          all(d$count > 0), all(d$grouped %in% 0:1), all(d$above %in% 0:1),
          all(d$state %in% c(state.abb, "DC")), sum(d$earnings == 0) == 6L)
write.csv(d, project_path("data", "processed", "college_cohorts.csv"), row.names = FALSE)
ledger <- data.frame(step = c("Read CSV", "Keep specific colleges", "Require recorded model fields", "Label and derive"),
                     before = c(nrow(raw), nrow(raw), nrow(college), nrow(d)),
                     after = c(nrow(raw), nrow(college), nrow(d), nrow(d)),
                     reason = c("Recognize the optional title line before the 84-field header.",
                                "National aggregates with IDs -999 and -1 are outside the population.",
                                "A missing earnings median cannot supply a target. All missing model inputs occur in these same rows.",
                                "Decode tier-sector combinations and region, retain reported zeros and create the same-cohort label."))
ledger$removed <- ledger$before - ledger$after
stopifnot(sum(ledger$removed) + nrow(d) == nrow(raw))
save_table(ledger, "row_accounting")
write_md(c("# Wrangling log", "", md_table(ledger), "",
           "The original CSV stays intact. The coverage table includes every positive-ID record. Each retained row receives weight one.",
           "Figures pool only for display. The two diagnostic scatterplots round each coordinate down to a $2,500 cell and place its center on the plot. Classification bins have width 0.10. The explorer uses $5,000 earnings bins. All models use the original values.",
           "All dollar figures use 2015 purchasing power. Ties to the cohort threshold receive zero. Scripts/01 through 05 reproduce these steps."), "wrangling_log.md")
examples <- function(df, cols) md_table(head(df[, cols, drop = FALSE], 3))
write_md(c("# Input audit", "", sprintf("The supplied file contains %s records and %s columns. The ID and birth-year pair has zero duplicates.", number(nrow(raw)), ncol(raw)), "",
           "The complete field profile gives types, missing shares, distinct values, numerical summaries and frequent categories. [Raw audit](../output/tables/raw_column_audit.csv)", "",
           "### National aggregates", "", examples(raw[raw$super_opeid <= 0, ], c("super_opeid","cohort","name")), "",
           "### College rows with unavailable earnings", "", examples(college[!college$observed, ], c("super_opeid","cohort","name","k_median","par_median")), "",
           "### Published zero earnings medians", "", examples(observed[observed$k_median == 0, ], c("super_opeid","cohort","name","k_median")), "",
           "### Missing inputs among college records", "", md_table(missing_by_field), "",
           "The source rounds the earnings median to $100. A reported zero is retained. Some IDs represent groups of campuses. Codes for sector and region are categorical labels."), "data_audit.md")
dictionary <- data.frame(
  field = names(d),
  meaning = c("College or campus-group identifier", "Published college or campus-group name", "Birth year",
              "State assigned to the reporting institution", "Census region", "Institutional ownership",
              "Published selectivity and type tier", "Observed tier and ownership combination",
              "Multiple campuses share this college ID", "Published cohort student count",
              "Median parent household income", "Share with parents in the bottom national income quintile",
              "Median child individual earnings in 2014, including zeros", "College median strictly above the national median for its birth cohort"),
  source = c("super_opeid","name","cohort","state","region","type","tier_name","tier and type",
             "multi","count","par_median","par_q1","k_median","k_median within cohort"),
  unit = c("ID","name","year","postal code","category","category","category","category","0/1","students","2015 dollars","fraction","2015 dollars","0/1"),
  rule = c("Positive ID","Published name","1980-1991","50 states and DC","1 Northeast, 2 Midwest, 3 South, 4 West",
           "1 public, 2 private nonprofit, 3 for-profit","See the Table 3 tier definitions","Occupied combinations only",
           "1 grouped, 0 otherwise","Positive count","Rounded to the nearest $100","0 to 1","Rounded to the nearest $100",
           "1 strictly above, 0 at or below"))
dictionary$type <- vapply(d, function(x) class(x)[1], character(1))
dictionary$observed <- vapply(d, function(x) if (is.numeric(x)) {
  paste(format(signif(range(x), 7), trim = TRUE, scientific = FALSE), collapse = " to ")
} else paste(length(unique(x)), "distinct"), character(1))
dictionary$missing_share <- vapply(d, function(x) mean(is.na(x)), numeric(1))
save_table(dictionary, "codebook")
write_md(c("# Analysis codebook", "", md_table(dictionary), "",
           "Definitions are from Opportunity Insights, Table 3, supplemented by Table 1 for the income measurement window and Table 2 for the location assigned to grouped campuses.",
           "", "[Table 3 definitions](https://opportunityinsights.org/wp-content/uploads/2018/04/Codebook-MRC-Table-3.pdf)"), "codebook.md")
