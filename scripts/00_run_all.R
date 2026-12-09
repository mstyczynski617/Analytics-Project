# Run from the repository root with source("scripts/00_run_all.R") or Rscript.
# Each step uses the input from the preceding step. All data work is in R.
stopifnot(file.exists("scripts/00_run_all.R"))
needed <- c("ggplot2", "jsonlite")
missing_packages <- needed[!vapply(needed, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages)) stop("Install these R packages first: ", paste(missing_packages, collapse = ", "))
project_path <- file.path
if (requireNamespace("here", quietly = TRUE)) {
  here::i_am("scripts/00_run_all.R")
  project_path <- here::here
}
for (folder in c("data/raw", "data/processed", "output/figures", "output/tables",
                 "documentation", "docs", "report/static", "presentation")) {
  dir.create(project_path(folder), recursive = TRUE, showWarnings = FALSE)
}
save_table <- function(x, name) {
  write.csv(x, project_path("output", "tables", paste0(name, ".csv")), row.names = FALSE, na = "")
}
write_md <- function(lines, file) writeLines(lines, project_path("documentation", file), useBytes = TRUE)
dollars <- function(x) ifelse(x < 0, paste0("-$", formatC(abs(x), format = "f", digits = 0, big.mark = ",")),
                              paste0("$", formatC(x, format = "f", digits = 0, big.mark = ",")))
number <- function(x) formatC(x, format = "f", digits = 0, big.mark = ",")
percent <- function(x, digits = 1) paste0(formatC(100*x, format = "f", digits = digits), "%")
md_table <- function(x) {
  row_text <- function(v) paste0("| ", paste(ifelse(is.na(v), "", v), collapse = " | "), " |")
  c(row_text(names(x)), row_text(rep("---", ncol(x))), apply(x, 1, row_text))
}
for (step in c("01_data.R", "02_explore.R", "03_models.R", "04_figures.R", "05_reports.R")) {
  message("Running ", step)
  source(project_path("scripts", step), local = TRUE, encoding = "UTF-8")
}
message("Finished. Open docs/index.html, or start with output/tables/tier_comparisons.csv.")
