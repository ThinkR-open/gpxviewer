#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd
app_server <- function(input, output, session) {
  # Your application server logic
  global <- reactiveValues()
  mod_upload_server(
    "upload_1",
    global = global
  )
  mod_visualize_server(
    "visualize_1",
    global = global
  )
}
