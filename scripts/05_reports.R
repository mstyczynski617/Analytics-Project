# Populate the hand-written HTML and LaTeX, then render the figure slides using the same R plots.
data_for_page <- list(n = nrow(d), titles = as.list(titles), hist = hist_by_group,
                      coverage = coverage, trend = trend, bands = by_band, band_names = band_names,
                      gaps = comparisons, corr = cor_long, cor_labels = cor_labels, fit = fit_points,
                      residual = res_points, score_bins = score_dist, explorer = explorer, performance = perf,
                      confusion = confusion, cases = case_output, equation = equations)
json <- as.character(jsonlite::toJSON(data_for_page, auto_unbox = TRUE, digits = 9, na = "null"))
json <- gsub("<", "\\u003c", json, fixed = TRUE)
html <- readLines(project_path("report", "web_template.html"), warn = FALSE, encoding = "UTF-8")
slot <- grep("__PROJECT_DATA__", html, fixed = TRUE)
stopifnot(length(slot) == 1)
html[slot] <- paste0('<script type="application/json" id="data">', json, '</script>')
writeLines(html, project_path("docs", "index.html"), useBytes = TRUE)

# Escape report text per character so a dollar in a label stays a literal dollar in TeX.
esc <- function(x) {
  specials <- setNames(c("\\&","\\%","\\$","\\#","\\_","\\{","\\}","\\textasciitilde{}",
                         "\\textasciicircum{}","\\textbackslash{}"), c("&","%","$","#","_","{","}","~","^","\\"))
  vapply(as.character(x), function(s) {
    ch <- strsplit(s,"",fixed=TRUE)[[1]]; hit <- ch %in% names(specials)
    ch[hit] <- unname(specials[ch[hit]]); paste0(ch, collapse = "")
  }, USE.NAMES = FALSE, FUN.VALUE = character(1))
}
g <- function(name) comparisons[comparisons$group == name, , drop = FALSE]
pub2 <- g("Two-year public"); priv4 <- g("Selective nonprofit"); high4 <- g("Highly selective public")
cell <- function(a,p) confusion$n[as.character(confusion$actual)==a & as.character(confusion$predicted)==p]
facts <- c(Nobs = number(nrow(d)), Ncollege = number(length(unique(d$id))),
           Nraw = number(nrow(raw)), Nspec = number(nrow(college)), Neq = number(sum(raw$super_opeid <= 0)),
           Nmissing = number(sum(!college$observed)), Nzero = number(sum(d$earnings == 0)),
           Ngrouped = number(length(unique(d$id[d$grouped==1]))),
           TwoGap = dollars(abs(pub2$gap)), TwoN = number(pub2$matched), TwoAll = number(pub2$total),
           TwoObs = dollars(pub2$observed_mean), TwoPeer = dollars(pub2$peer_mean), TwoCover = percent(pub2$coverage),
           PrivGap = dollars(priv4$gap), PrivN = number(priv4$matched), HighGap = dollars(high4$gap), HighN = number(high4$matched),
           RankIncome = sprintf("%.3f",correlation["Parent income","Child earnings"]),
           RankLabel = sprintf("%.3f",correlation["Parent income","Above median"]),
           Earliest = dollars(coverage$benchmark[1]), Latest = dollars(tail(coverage$benchmark,1)),
           EarlyN = number(coverage$reported[1]), LateN = number(tail(coverage$reported,1)),
           Pooled = dollars(pooled_cutoff), Changed = number(perf$labels_changed),
           ChangedShare = percent(perf$labels_changed/nrow(d)), FitRsq = sprintf("%.3f",perf$earnings_r2),
           ClassRsq = sprintf("%.3f",perf$lpm_r2), Rmse = dollars(perf$earnings_rmse), Mae = dollars(perf$earnings_mae),
           NullRmse = dollars(perf$mean_only_rmse), Accuracy = percent(perf$accuracy), Baseline = percent(perf$majority),
           LowProb = number(perf$below_zero), HighProb = number(perf$above_one), OutShare = percent(perf$outside_share),
           MinProb = sprintf("%.3f",perf$score_min), MaxProb = sprintf("%.3f",perf$score_max),
           TrueNeg = number(cell("0","0")), TruePos = number(cell("1","1")), FalseNeg = number(cell("1","0")),
           FalsePos = number(cell("0","1")), ParSlope = dollars(coefs$estimate[coefs$term=="parent_10k"]),
           LowSlope = dollars(abs(coefs$estimate[coefs$term=="low_10pp"])),
           ParProb = sprintf("%.2f",100*prob_coefs$estimate[prob_coefs$term=="parent_10k"]),
           LowPct = sprintf("%.2f",abs(100*prob_coefs$estimate[prob_coefs$term=="low_10pp"])),
           BandedTwo = dollars(abs(wider$gap[wider$group=="Two-year public"])),
           BandedN = number(wider$matched[wider$group=="Two-year public"]),
           WestCase = dollars(case_output$predicted_earnings[3]), WestScore=sprintf("%.3f",case_output$lpm_score[3]))
texdir <- project_path("report","static")
writeLines(paste0("\\newcommand{\\",names(facts),"}{",esc(facts),"}"), file.path(texdir,"values.tex"))
texrows <- function(frame) apply(frame,1,function(x) paste0(paste(esc(x),collapse=" & ")," \\\\"))
gaps_tex <- data.frame(group = comparisons$group, gap = dollars(comparisons$gap), n = number(comparisons$matched),
                       covered = percent(comparisons$coverage), colleges = number(comparisons$matched_colleges))
writeLines(texrows(gaps_tex), file.path(texdir,"matched_rows.tex"))
case_tex <- data.frame(college = case_output$college, parent = dollars(case_output$parent),
                       share = percent(case_output$low_share), fitted = dollars(case_output$predicted_earnings),
                       observed = dollars(case_output$actual_earnings), score = sprintf("%.3f",case_output$lpm_score))
writeLines(texrows(case_tex), file.path(texdir,"case_rows.tex"))
terms_tex <- data.frame(term = equations$comparison, income = formatC(equations$income_dollars,format="f",digits=2,big.mark=","),
                        score = sprintf("%.5f",equations$lpm_probability), pp = sprintf("%.2f",equations$lpm_percentage_points))
writeLines(texrows(terms_tex), file.path(texdir,"coefficient_rows.tex"))
dict_tex <- dictionary[c("field","meaning","unit","observed","missing_share")]
dict_tex$missing_share <- percent(dict_tex$missing_share,0)
writeLines(texrows(dict_tex), file.path(texdir,"dictionary_rows.tex"))
sector_tex <- data.frame(sector=sector_summary$sector,n=number(sector_summary$rows),
                         earnings=dollars(sector_summary$median_earnings),parent=dollars(sector_summary$median_parent),
                         above=percent(sector_summary$above_share))
writeLines(texrows(sector_tex), file.path(texdir,"sector_rows.tex"))

# Each figure page repeats the exact plot, dimensions and visual encoding from output/figures.
library(grid)
slide_text <- function(title, lines, footer = "BUAN 314-370  /  State higher-education board") {
  grid.newpage()
  grid.rect(gp = gpar(fill = "#FAFCFC", col = NA))
  grid.rect(x=.075, y=.84, width=.01, height=.16, gp=gpar(fill="#008273",col=NA))
  grid.text(paste(strwrap(title, width=52), collapse="\n"), x=.10, y=.85, just=c("left","center"),
            gp=gpar(fontfamily="sans",fontface="bold",fontsize=25,col=ink))
  for (i in seq_along(lines)) {
    grid.text(paste(strwrap(lines[i], width=76), collapse="\n"), x=.10,y=.60-.15*(i-1),
              just=c("left","center"),gp=gpar(fontfamily="sans",fontsize=16,col=ink))
  }
  grid.text(footer,x=.10,y=.07,just="left",gp=gpar(fontfamily="sans",fontsize=10,col="#52636B"))
}
pdf(project_path("presentation","college_earnings_slides.pdf"),width=10.5,height=6.1,useDingbats=FALSE)
slide_text("Family income and earnings after college",
           c("How do college tiers and sectors compare at similar parental incomes?",
             "United States, 1980-1991 birth cohorts","Styczynski  |  BUAN 314-370"))
slide_text("Three questions for the state board",
           c("Describe earnings gaps between college-cohorts with similar family incomes.",
             "Predict a cohort's earnings median and whether it clears its national birth-cohort benchmark.",
             "Design a future access-grant allocation with a 10% spending cap per college."))
slide_text("Earnings are measured at different ages",
           c(paste(facts["Ncollege"],"colleges or campus groups contributed",facts["Nobs"],"observed cohort records."),
             "Individual earnings were measured in 2014. Students turned 23 to 34 that year.",
             "The federal records include attendees who did not graduate."))
for (id in c("coverage","hist","trend","bands","gaps","corr")) print(plots[[id]])
slide_text("Family income only partly explains the tier gaps",
           c(paste("Two-year public college medians averaged",facts["TwoGap"],"below their selective-public peers across",facts["TwoN"],"matches."),
             paste("Selective nonprofits averaged",facts["PrivGap"],"above across",facts["PrivN"],"matches."),
             "Every match shares a birth year and a published median parent income."))
slide_text("Two models describe the observed cohorts",
           c(paste("Earnings regression: root mean squared error",facts["Rmse"],"and R-squared",facts["FitRsq"]),
             paste("Linear probability model:",facts["Accuracy"],"accuracy. The majority baseline was",facts["Baseline"]),
             "Both measures use the same rows that fitted the models."))
for (id in c("fit","residual","lpm")) print(plots[[id]])
slide_text("A grant decision needs evidence on recipients",
           c("The grant target concerns the individual student's earnings and how an award would change them.",
             "The state needs costs, eligible applicant counts and an estimated grant effect for each college.",
             "At least ten colleges with enough capacity are needed to spend a fixed budget under the 10% cap."))
dev.off()

# Assemble a flat Overleaf project with the exact charts. No path changes or shell setup are needed in Overleaf.
tex_files <- list.files(texdir, pattern = "\\.tex$", full.names = TRUE)
figure_files <- file.path(project_path("output","figures"), paste0(names(plots),".pdf"))
archive_inputs <- c(tex_files, figure_files)
zip_path <- project_path("report","overleaf_project.zip")
if (nzchar(Sys.which("zip"))) {
  tmpzip <- tempfile(tmpdir = project_path("report"), fileext = ".zip")
  status <- utils::zip(tmpzip, archive_inputs, flags = "-jq")
  if (status != 0L || !file.copy(tmpzip, zip_path, overwrite=TRUE)) stop("Overleaf ZIP creation failed.")
  unlink(tmpzip)
} else if (requireNamespace("zip", quietly = TRUE)) {
  zip::zipr(zip_path, archive_inputs, mode = "cherry-pick", include_directories = FALSE)
} else {
  message("The TeX sources and figures are ready. Install the R package 'zip' to rebuild the Overleaf ZIP on this system.")
}
