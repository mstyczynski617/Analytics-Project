# Compare college-cohorts and build the tables behind the figures. A college-cohort gets one vote.
sector_col <- c("Public" = "#215991", "Private nonprofit" = "#008273", "For-profit" = "#B95119")
coverage <- do.call(rbind, lapply(split(college, college$cohort), function(x) {
  y <- x$k_median[x$observed]
  data.frame(cohort = x$cohort[1], age = 2014 - x$cohort[1], possible = nrow(x),
             reported = length(y), missing = sum(!x$observed), share = mean(x$observed),
             benchmark = median(y), above = sum(y > median(y)), ties = sum(y == median(y)))
}))
rownames(coverage) <- NULL
save_table(coverage, "cohort_coverage_and_benchmarks")
summary_stats <- function(x) c(n = length(x), min = min(x), q25 = unname(quantile(x, .25)),
                                median = median(x), mean = mean(x), q75 = unname(quantile(x, .75)), max = max(x))
metrics_to_describe <- c("earnings","parent","low_share","count")
dist_stats <- as.data.frame(t(vapply(d[metrics_to_describe], summary_stats, numeric(7))))
save_table(data.frame(measure = rownames(dist_stats), dist_stats), "variable_distributions")
sector_summary <- do.call(rbind, lapply(split(d, d$sector), function(x) {
  data.frame(sector = x$sector[1], rows = nrow(x), colleges = length(unique(x$id)),
             median_earnings = median(x$earnings), median_parent = median(x$parent), above_share = mean(x$above))
}))
save_table(sector_summary, "sector_summary")
trend <- aggregate(earnings ~ cohort + sector, d, median)
trend$n <- as.vector(table(factor(d$cohort, levels = sort(unique(d$cohort))), d$sector))
save_table(trend, "sector_by_cohort")
band_breaks <- c(0, 25000, 50000, 75000, 100000, 125000, 150000, Inf)
band_names <- c("Under $25k", "$25-50k", "$50-75k", "$75-100k", "$100-125k", "$125-150k", "$150k+")
bands <- cut(d$parent, band_breaks, labels = band_names, right = FALSE)
band_df <- data.frame(d, band = bands)
by_band <- merge(aggregate(earnings ~ sector + band, band_df, mean),
                 aggregate(id ~ sector + band, band_df, length), by = c("sector","band"))
names(by_band)[4] <- "n"
by_band <- by_band[order(by_band$sector, by_band$band), ]
by_band$small <- by_band$n < 30
save_table(by_band, "parent_income_bands_by_sector")
cell_counts <- as.data.frame.matrix(table(d$tier, d$sector))
save_table(data.frame(tier = rownames(cell_counts), cell_counts, check.names = FALSE), "observed_tier_sector_cells")

# Match on birth year AND the published, $100-rounded parent median.
# Each target row receives the mean of the selective-public rows sharing its two keys.
# A gap averages over each target group's own matched rows. Coverage quantifies the overlap.
matched_comparison <- function(keys) {
  ref <- d[d$group == "Selective public", ]
  base <- aggregate(ref["earnings"], ref[keys], mean)
  names(base)[ncol(base)] <- "peer_earnings"
  eligible <- merge(d, base, by = keys, all.x = TRUE, sort = FALSE)
  do.call(rbind, lapply(split(eligible, eligible$group), function(x) {
    matched <- x[!is.na(x$peer_earnings), ]
    n <- nrow(matched)
    data.frame(group = as.character(x$group[1]), sector = as.character(x$sector[1]), total = nrow(x),
               matched = n, coverage = n/nrow(x), matched_colleges = length(unique(matched$id)),
               observed_mean = if (n) mean(matched$earnings) else NA,
               peer_mean = if (n) mean(matched$peer_earnings) else NA,
               gap = if (n) mean(matched$earnings - matched$peer_earnings) else NA,
               raw_mean = mean(x$earnings), raw_median = median(x$earnings),
               small = n < 30 || length(unique(matched$id)) < 5)
  }))
}
comparisons <- matched_comparison(c("cohort", "parent"))
comparisons <- comparisons[order(comparisons$gap, decreasing = TRUE, na.last = TRUE), ]
save_table(comparisons, "tier_comparisons")

# Wider brackets give a coverage sensitivity check; the exact match remains the main comparison.
d$parent_band_5k <- floor(d$parent/5000)
wider <- matched_comparison(c("cohort", "parent_band_5k"))
d$parent_band_5k <- NULL
save_table(wider, "tier_comparisons_5000_brackets")
stopifnot(abs(comparisons$gap[comparisons$group == "Selective public"]) < 1e-7)

pooled_cutoff <- median(d$earnings)
pooled_above <- as.integer(d$earnings > pooled_cutoff)
labels_by_cohort <- aggregate(data.frame(same_cohort = d$above, pooled = pooled_above,
                                        changed = as.integer(d$above != pooled_above)),
                              list(cohort = d$cohort), mean)
labels_by_cohort$n <- coverage$reported[match(labels_by_cohort$cohort, coverage$cohort)]
save_table(labels_by_cohort, "benchmark_sensitivity")
numeric_fields <- c("earnings","parent","low_share","cohort","count","grouped","above")
cor_labels <- c("Child earnings","Parent income","Low-income share","Birth year","Student count","Grouped campuses","Above median")
correlation <- cor(d[numeric_fields])
dimnames(correlation) <- list(cor_labels, cor_labels)
save_table(data.frame(variable = rownames(correlation), correlation, check.names = FALSE), "correlations")
cor_long <- as.data.frame(as.table(correlation), stringsAsFactors = FALSE)
names(cor_long) <- c("x","y","value")
cor_long$x <- factor(cor_long$x, levels = cor_labels)
cor_long$y <- factor(cor_long$y, levels = rev(cor_labels))
hist_by_group <- aggregate(list(n = d$id), list(cohort = d$cohort, sector = d$sector,
                           lower = floor(d$earnings/5000)*5000), length)
save_table(hist_by_group, "earnings_histogram")
# Exact subgroup medians for the explorer, including observations at zero.
explorer <- do.call(rbind, lapply(c("All", as.character(coverage$cohort)), function(yr) {
  do.call(rbind, lapply(c("All", sector_levels), function(s) {
    take <- (yr == "All" | as.character(d$cohort) == yr) & (s == "All" | as.character(d$sector) == s)
    data.frame(cohort = yr, sector = s, n = sum(take), median = if (any(take)) median(d$earnings[take]) else NA,
               above_share = if (any(take)) mean(d$above[take]) else NA)
  }))
}))
save_table(explorer, "explorer_summary")
