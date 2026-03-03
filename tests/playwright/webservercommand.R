if (!requireNamespace("remotes", quietly = TRUE)) {
  message("Installing 'remotes'")
  install.packages("remotes")
}

if (!requireNamespace("rlang")) {
  message("Installing 'rlang'")
  remotes::install_cran('rlang')
}


if (!rlang::is_installed("here")) {
  message("Installing 'here'")
  install.packages('here')
}

setwd(
  here::here()
)

remotes::install_deps(
  dependencies = TRUE,
  upgrade = "always"
)

if (!rlang::is_installed("pkgload")) {
  message("Installing 'pkgload'")
  remotes::install_cran('pkgload')
}


pkgload::load_all(
  export_all = FALSE,
  helpers = FALSE,
  attach_testthat = FALSE
)

options(
  shiny.port = 3000,
  shiny.host = "127.0.0.1"
)


tryCatch(
  {
    run_app()
  },
  error = function(e) {
    message("Shiny failed to start: ", conditionMessage(e))
    message(paste(capture.output(traceback()), collapse = "\n"))
    quit(status = 1)
  }
)
