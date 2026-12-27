# Preview the course site locally with working live R blocks.
#
# Live (webR) blocks do not run when an HTML file is opened by double-clicking,
# because the browser then uses a file:// address. They need a small web server.
# GitHub Pages is a web server, so the published site works without this step.
#
# Usage, from the project root (open StatsComputing_2627.Rproj first):
#   source("R/preview_site.R")
#   preview_site()               # serve the already rendered _site/ folder
#   preview_site(render = TRUE)  # run `quarto render` first, then serve
#
# Stop the server with servr::daemon_stop() or by restarting R.

preview_site <- function(site_dir = "_site", render = FALSE) {
  if (render) {
    status <- system2("quarto", "render")
    if (status != 0) stop("quarto render failed")
  }
  if (!dir.exists(site_dir)) {
    stop("No ", site_dir, "/ folder yet. Run preview_site(render = TRUE) first.")
  }
  if (!requireNamespace("servr", quietly = TRUE)) {
    install.packages("servr")
  }
  servr::httd(site_dir)
}
