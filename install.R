# Install all packages required to run bibliometrix and biblioshiny on Binder
packages <- c(
  "shiny",
  "bibliometrix",
  "BibliometrixData",
  "ggplot2",
  "dplyr",
  "readr",
  "tidyr",
  "DT",
  "data.table",
  "plotly",
  # biblioshiny UI and widgets
  "shinycssloaders",
  "wordcloud2",
  "shinyWidgets",
  "shinyjs",
  "shinydashboard",
  "shinydashboardPlus",
  "fresh",
  "waiter",
  "sparkline",
  # visualization helpers
  "visNetwork",
  "ggraph",
  "tidygraph",
  "graphlayouts",
  "ggforce",
  "viridis",
  "tweenr",
  "polyclip",
  "gridExtra",
  # mapping and images
  "ggmap",
  "maps",
  "png",
  "jpeg",
  "bitops",
  # reporting and export
  "bookdown",
  "servr",
  "pagedown",
  "webshot2",
  # supporting dependencies
  "RCurl",
  "BH",
  "anytime",
  "AsioHeaders",
  "websocket",
  "chromote",
  "RcppArmadillo"
)

# Install missing packages only
installed <- rownames(installed.packages())
missing <- setdiff(packages, installed)
if (length(missing) > 0) {
  install.packages(missing)
}
