# Fit the course's two ordinary linear models on all eligible rows and export diagnostics.
# Tier and ownership enter together. This avoids implying that every tier exists in every sector.
m <- transform(d, parent_10k = parent/10000, low_10pp = low_share/.10,
               birth_year = relevel(factor(cohort), ref = "1985"))
rhs <- "parent_10k + low_10pp + group + region + birth_year"
income_fit <- lm(as.formula(paste("earnings ~", rhs)), data = m, na.action = na.fail)
class_fit <- lm(as.formula(paste("above ~", rhs)), data = m, na.action = na.fail)
X <- model.matrix(income_fit)
stopifnot(income_fit$rank == ncol(X), class_fit$rank == ncol(X), nobs(income_fit) == nrow(d))
# Cluster uncertainty by reporting college because the same college contributes several cohorts.
cluster_table <- function(fit, units) {
  design <- model.matrix(fit)
  n <- nrow(design)
  k <- ncol(design)
  scores <- rowsum(design * residuals(fit), group = d$id)
  g <- nrow(scores)
  bread <- chol2inv(chol(crossprod(design)))
  vcov_cr1 <- (g/(g-1)) * ((n-1)/(n-k)) * bread %*% crossprod(scores) %*% bread
  se <- sqrt(diag(vcov_cr1))
  b <- coef(fit)
  ci <- qt(.975, df = g - 1) * se
  data.frame(term = names(b), estimate = unname(b), cluster_se = se, lower_95 = b-ci, upper_95 = b+ci,
             units = units, row.names = NULL)
}
coefs <- cluster_table(income_fit, "dollars")
prob_coefs <- cluster_table(class_fit, "probability")
save_table(coefs, "earnings_coefficients")
save_table(prob_coefs, "lpm_coefficients")
income_hat <- fitted(income_fit)
errors <- residuals(income_fit)
scores <- fitted(class_fit)
decision <- as.integer(scores >= .5)
confusion <- as.data.frame(table(actual = factor(d$above, levels = 0:1), predicted = factor(decision, levels = 0:1)))
names(confusion)[3] <- "n"
save_table(confusion, "confusion_matrix")
perf <- data.frame(n = nrow(m), colleges = length(unique(d$id)), earnings_r2 = summary(income_fit)$r.squared,
                   earnings_rmse = sqrt(mean(errors^2)), earnings_mae = mean(abs(errors)),
                   mean_only_rmse = sqrt(mean((d$earnings - mean(d$earnings))^2)),
                   lpm_r2 = summary(class_fit)$r.squared, accuracy = mean(decision == d$above),
                   majority = max(mean(d$above), mean(1-d$above)), below_zero = sum(scores < 0),
                   above_one = sum(scores > 1), outside_share = mean(scores < 0 | scores > 1),
                   score_min = min(scores), score_max = max(scores), pooled_cutoff = pooled_cutoff,
                   labels_changed = sum(pooled_above != d$above))
save_table(perf, "model_performance")
stopifnot(sum(confusion$n) == nrow(m), sum(confusion$n[confusion$actual == confusion$predicted])/nrow(m) == perf$accuracy)
# Three genuine enrollment profiles from the same region and cohort. Choose by parent income only.
example_groups <- c("Selective public","Selective nonprofit","Two-year public")
cases <- do.call(rbind, lapply(example_groups, function(gr) {
  z <- m[m$region == "West" & m$cohort == 1985 & m$group == gr, ]
  z[order(abs(z$parent - 70000), z$id)[1], ]
}))
case_output <- data.frame(college = cases$college, cohort = cases$cohort, group = cases$group,
                          region = cases$region, parent = cases$parent, low_share = cases$low_share,
                          predicted_earnings = predict(income_fit, cases), lpm_score = predict(class_fit, cases),
                          predicted_yes = as.integer(predict(class_fit, cases) >= .5), actual_earnings = cases$earnings,
                          actual_yes = cases$above)
save_table(case_output, "example_predictions")
binned_points <- function(x, y, unit = 2500) {
  aggregate(list(n = rep(1L, length(x))), list(x = unit*(floor(x/unit)+.5), y = unit*(floor(y/unit)+.5)), sum)
}
fit_points <- binned_points(income_hat, d$earnings)
res_points <- binned_points(income_hat, errors)
score_dist <- aggregate(list(n = d$id), list(lower = round(floor(scores*10)/10, 1),
                                             actual = ifelse(d$above == 1, "Above median", "At or below")), length)
score_dist$share <- score_dist$n / ave(score_dist$n, score_dist$actual, FUN = sum)
stopifnot(sum(fit_points$n) == nrow(d), sum(res_points$n) == nrow(d), sum(score_dist$n) == nrow(d))
save_table(fit_points, "predicted_actual_bins")
save_table(res_points, "residual_bins")
save_table(score_dist, "lpm_score_bins")
term_explain <- function(term) {
  if (term == "(Intercept)") return("Reference level at both numeric inputs equal to zero (outside observed parent incomes)")
  if (term == "parent_10k") return("Per $10,000 more in median parent income")
  if (term == "low_10pp") return("Per 10 percentage points more students from bottom-quintile families")
  if (startsWith(term, "group")) return(paste(sub("^group", "", term), "versus selective public"))
  if (startsWith(term, "region")) return(paste(sub("^region", "", term), "versus Northeast"))
  paste("Birth cohort", sub("^birth_year", "", term), "versus 1985")
}
equations <- data.frame(comparison = vapply(coefs$term, term_explain, character(1)),
                        income_dollars = coefs$estimate, lpm_probability = prob_coefs$estimate,
                        lpm_percentage_points = 100*prob_coefs$estimate, row.names = NULL)
save_table(equations, "equation_terms")
term_text <- data.frame(Interpretation = equations$comparison, Dollars = round(equations$income_dollars,2),
                        Probability = round(equations$lpm_probability,5), check.names = FALSE)
write_md(c("# Fitted equations", "",
           "For each model, start with the intercept, add each numeric coefficient times its input and add one coefficient for each applicable category. Omitted categories contribute zero. Every row below gives one comparison with the other predictors fixed. Multiply a probability difference by 100 to express it in percentage points.",
           "", md_table(term_text), "", "Use the unrounded coefficient CSVs for calculations. Both fits and all reported diagnostics use the same college-cohort observations."), "model_equations.md")
