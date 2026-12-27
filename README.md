# StatsComputing-2627: Statistical Computing course site

Lecture notes, slides and workshops, built with [Quarto](https://quarto.org) and published
to GitHub Pages. Interactive R cells run in the reader's browser through
[quarto-live](https://r-wasm.github.io/quarto-live) (webR).

## Layout

```
StatsComputing_2627.Rproj  RStudio project: open this to work locally
_quarto.yml            site config: sidebar, theme, repo links, freeze
index.qmd              preface
lectures/weekNN.qmd    main lecture notes for each week (static + live R)
slides/weekNN.qmd      short revealjs deck for delivering the lecture
workshops/weekNN.qmd   workshop exercises with hints and solutions
assets/macros.qmd      shared LaTeX macros (from inst/common.tex)
projects/              project briefs and hints (old .Rmd, to convert)
appendices/            references.bib and material for reference pages
data/                  CSV files used by live cells
R/                     helper functions, including preview_site.R
_extensions/           quarto-live extension (committed)
_freeze/               frozen R output (committed; CI needs no R packages)
.github/workflows/     publish.yml: renders and deploys on every push to main
inst/                  archive, not rendered: old .Rnw decks (lectures-rnw/) and old lab package (lab-package/)
```

## One-time setup

1. Install Quarto (1.5 or later) and R with `knitr` and `rmarkdown`.
2. In the repository root run `quarto add r-wasm/quarto-live` and commit `_extensions/`.
3. On GitHub: Settings > Pages > Source: "Deploy from a branch", branch `gh-pages`.
   (The first run of the workflow creates that branch.)

## Viewing the site locally

Live R blocks need a web server. Opening an HTML file by double-clicking gives
"The OJS runtime does not work with file:// URLs". From the project root in R:

```r
install.packages("servr")   # once
servr::httd("_site")        # serves the rendered site and opens it in the browser
```

or `source("R/preview_site.R"); preview_site(render = TRUE)` to render and serve in one step.
`quarto preview` also works. The published GitHub Pages site needs neither: it is already served over https.

## Weekly routine

1. Copy `lectures/week01.qmd`, `slides/week01.qmd` and `workshops/week01.qmd` to `week02.qmd` and edit.
   Add `draft: true` to the front matter while a page is not ready.
2. Uncomment that week's section in the `sidebar` of `_quarto.yml`.
3. `quarto render`, then check with `servr::httd("_site")`. Rendering also updates `_freeze/`.
4. Commit everything, including `_freeze/`, and push to `main`.
   The site updates a few minutes later.

## Live code

````markdown
```{webr}
x <- rnorm(100)
hist(x)
```
````

Exercises use `#| exercise: name` with `::: {.hint exercise="name"}` and
`::: {.solution exercise="name"}` blocks. Pages with live cells need, right after the YAML header:

```
{{< include ../_extensions/r-wasm/live/_knitr.qmd >}}
```
