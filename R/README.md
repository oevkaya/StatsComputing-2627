# R helpers

- preview_site.R: serve the rendered site locally so live R blocks run (uses `servr`).
- archaeology.R, scores.R, optimisation.R, ggplot.R: helper functions copied from the previous
  StatCompLab package. They still use roxygen comments and some package code (ggplot2, shiny,
  spatstat.univar). Convert the ones a week needs to plain base R before sourcing them in a page.
