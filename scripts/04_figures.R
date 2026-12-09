# Draw the six descriptive charts and three model diagnostics from the saved numeric summaries.
library(ggplot2)
ink <- "#172D42"
rule <- "#D7E1E6"
source_note <- function(n) paste0("Opportunity Insights Table 3  |  ", number(n), " college-cohort records")
chart_theme <- theme_minimal(base_size = 13, base_family = "sans") +
  theme(plot.title = element_text(size = 17, face = "bold", colour = ink, margin = margin(b = 4)),
        plot.subtitle = element_text(size = 10, colour = "#465D69", margin = margin(b = 10)),
        plot.caption = element_text(colour = "#52636B", size = 9, hjust = 0, margin = margin(t = 9)),
        axis.title = element_text(size = 11), axis.text = element_text(size = 10, colour = ink),
        panel.grid.minor = element_blank(), panel.grid.major = element_line(colour = rule, linewidth = .35),
        legend.position = "top", legend.justification = "left", legend.title = element_blank(),
        plot.margin = margin(12, 16, 12, 14), plot.background = element_rect(fill = "white", colour = NA))
currency_k <- function(x) ifelse(x < 0, paste0("-$", abs(x)/1000, "k"), paste0("$", x/1000, "k"))
titles <- c(hist = "Half of college-cohort earnings medians were at or below %s",
            coverage = "Earnings coverage varied by birth year",
            trend = "Younger cohorts had lower recorded earnings in every sector",
            bands = "Earnings rose across much of the parent-income range",
            gaps = "Earnings gaps persisted among colleges with matched parent incomes",
            corr = "Family income tracked both earnings outcomes",
            fit = "Fitted earnings clustered around the observed medians",
            residual = "The largest earnings surprises were above the fitted values",
            lpm = "Above-median cohorts generally received higher model scores")
titles["hist"] <- sprintf(titles["hist"], dollars(pooled_cutoff))
hist_all <- aggregate(n ~ lower, hist_by_group, sum)
plots <- list()
plots$hist <- ggplot(hist_all, aes(lower + 2500, n)) +
  geom_col(width = 4750, fill = "#23658B") +
  geom_vline(xintercept = pooled_cutoff, linetype = "dashed", colour = "#A74820") +
  scale_x_continuous(labels = currency_k) +
  labs(title = titles["hist"], subtitle = "Each bar covers $5,000 of median earnings. Dashed line marks the pooled median.",
       x = "Median student earnings in 2014 (2015 dollars)", y = "College-cohort records", caption = source_note(nrow(d)))
plots$coverage <- ggplot(coverage, aes(cohort, share)) +
  geom_col(width = .67, fill = "#23658B") + scale_x_continuous(breaks = coverage$cohort) +
  scale_y_continuous(limits = c(0,1), labels = function(x) percent(x, 0)) +
  labs(title = titles["coverage"], subtitle = "Denominator is all reporting institutions on the roster in each birth year.",
       x = "Birth year", y = "Share with usable earnings", caption = source_note(nrow(college)))
plots$trend <- ggplot(trend, aes(cohort, earnings, colour = sector)) +
  geom_line(linewidth = 1) + geom_point(size = 2.1) + scale_colour_manual(values = sector_col) +
  scale_x_continuous(breaks = coverage$cohort) + scale_y_continuous(labels = currency_k) +
  labs(title = titles["trend"], subtitle = "Earnings were measured in 2014. The oldest cohort turned 34 and the youngest turned 23.",
       x = "Birth year", y = "Median of college earnings medians", caption = source_note(nrow(d)))
plots$bands <- ggplot(by_band, aes(band, earnings, colour = sector, group = sector)) +
  geom_line(linewidth = .85) + geom_point(aes(shape = small), size = 2.5) +
  scale_colour_manual(values = sector_col) + scale_shape_manual(values = c("FALSE" = 16, "TRUE" = 1), guide = "none") +
  scale_y_continuous(labels = currency_k) +
  labs(title = titles["bands"], subtitle = "Means of college medians across cohorts. Open points have fewer than 30 records.",
       x = "Median parent household income (2015 dollars)", y = "Mean college earnings median", caption = source_note(nrow(d)))
gplot <- comparisons[comparisons$group != "Selective public" & comparisons$matched > 0, ]
gplot$display <- reorder(gplot$group, gplot$gap)
plots$gaps <- ggplot(gplot, aes(gap, display, colour = sector)) +
  geom_vline(xintercept = 0, colour = "#475966") +
  geom_segment(aes(x = 0, xend = gap, yend = display), linewidth = .6, alpha = .55) +
  geom_point(aes(shape = small), size = 2.6, stroke = 1) + scale_colour_manual(values = sector_col) +
  scale_shape_manual(values = c("FALSE" = 16, "TRUE" = 1), guide = "none") + scale_x_continuous(labels = currency_k) +
  labs(title = titles["gaps"], subtitle = "Versus selective public colleges. Open points have fewer than 30 matches or 5 colleges.",
       x = "Mean matched earnings difference (2015 dollars)", y = NULL,
       caption = paste0(source_note(sum(gplot$matched)), " in matched comparison groups; the reference supplies peer means."))
plots$corr <- ggplot(cor_long, aes(x,y,fill = value)) +
  geom_tile(colour = "white", linewidth = .6) +
  geom_text(aes(label = sprintf("%.2f", value), colour = abs(value) > .63), size = 3.3) +
  scale_colour_manual(values = c("FALSE" = ink, "TRUE" = "white"), guide = "none") +
  scale_fill_gradient2(low = "#A54821", mid = "#F5F7F6", high = "#1C5780", limits = c(-1,1), guide = "none") +
  labs(title = titles["corr"], subtitle = "Pearson correlations. The above-median label is derived from student earnings.",
       x = NULL, y = NULL, caption = source_note(nrow(d)))
point_plot <- function(tab, kind) {
  p <- ggplot(tab, aes(x, y)) + geom_point(aes(size = n), colour = "#116F82", alpha = .63) +
    scale_size_area(max_size = 8, guide = "none") + scale_x_continuous(labels = currency_k) +
    scale_y_continuous(labels = currency_k) +
    labs(title = titles[kind], x = "Fitted median earnings (2015 dollars)", caption = source_note(nrow(d)))
  if (kind == "fit") {
    p + geom_abline(slope = 1, intercept = 0, colour = "#A74820", linetype = "dashed") +
      labs(y = "Observed median earnings", subtitle = "Each circle covers a $2,500 by $2,500 bin. Larger circles contain more rows. The diagonal marks perfect fit.")
  } else {
    p + geom_hline(yintercept = 0, colour = "#A74820", linetype = "dashed") +
      labs(y = "Observed minus fitted earnings", subtitle = "Larger circles contain more rows. A positive error means students earned more than the model predicted.")
  }
}
plots$fit <- point_plot(fit_points, "fit")
plots$residual <- point_plot(res_points, "residual")
outcome_col <- c("Above median" = "#008273", "At or below" = "#734A83")
plots$lpm <- ggplot(score_dist, aes(lower + .05, share, colour = actual)) +
  geom_line(linewidth = 1) + geom_point(size = 1.9) + scale_colour_manual(values = outcome_col) +
  geom_vline(xintercept = .5, linetype = "dashed", colour = "#A74820") +
  scale_y_continuous(labels = function(x) percent(x, 0)) +
  labs(title = titles["lpm"], subtitle = "Each group sums to 100%. Dashed line marks the 0.5 classification cutoff. Scores are uncapped.",
       x = "Linear probability model score", y = "Share of actual outcome group", caption = source_note(nrow(d)))
for (key_name in names(plots)) {
  p <- plots[[key_name]] + chart_theme
  if (key_name == "gaps") p <- p + theme(axis.text.y = element_text(size = 9))
  if (key_name == "corr") p <- p + theme(axis.text.x = element_text(angle = 20, hjust = 1, size = 9))
  plots[[key_name]] <- p
  ggsave(project_path("output", "figures", paste0(key_name, ".pdf")), p, width = 10.5, height = 6.1,
         device = grDevices::pdf, useDingbats = FALSE)
}
