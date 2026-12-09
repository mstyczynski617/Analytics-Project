# Software

The reviewed run used R 4.6.1, ggplot2 4.0.3 and jsonlite 2.0.0. The remaining analysis routines and the PDF graphics device ship with R. The optional here package selects the project root when installed. The master script also runs using relative paths from the root without that package.

For matching package versions, use the archived releases from CRAN, or install remotes and call remotes::install_version for ggplot2 and jsonlite with the version strings above. A zip command or the optional R package zip builds the flat Overleaf archive. Overleaf can compile main.tex using pdfLaTeX.
