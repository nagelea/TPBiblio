# Base packages for bibliometrix / biblioshiny
base_packages <- c(
  "shiny",
  "bibliometrix",
  "BibliometrixData",
  "ggplot2",
  "dplyr",
  "readr",
  "tidyr",
  "DT",
  "data.table",
  "plotly"
)

# Optional extras that cover less common biblioshiny features; disable by default to keep Binder build times short
extra_packages <- c(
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

install_missing <- function(pkgs) {
  missing <- setdiff(pkgs, rownames(installed.packages()))
  if (length(missing) > 0) {
    install.packages(missing)
  }
}

install_missing(base_packages)

install_extras <- tolower(Sys.getenv("BIBLIOSHINY_EXTRAS", unset = "false")) %in% c("1", "true", "yes")
if (install_extras) {
  install_missing(extra_packages)
} else {
  message(
    "Skipping optional biblioshiny extras to reduce build time. Set BIBLIOSHINY_EXTRAS=true to install."
  )
}
