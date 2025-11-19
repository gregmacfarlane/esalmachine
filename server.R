library(shiny)

single_axle <- function(kips) { (kips / 18)^4}
tandem_axle <- function(kips) { (kips / 33.2)^4}


shinyServer(function(input, output, session) {
  output$axle_inputs <- renderUI({
    req(input$num_axles)
    axle_panels <- lapply(seq_len(input$num_axles), function(i) {
      wellPanel(
        h4(sprintf("Axle %d", i)),
        radioButtons(
          inputId = paste0("axle_type_", i),
          label = "Axle type",
          choices = c("Single", "Tandem"),
          selected = "Single",
          inline = TRUE
        ),
        numericInput(
          inputId = paste0("axle_kips_", i),
          label = "Load (kips)",
          value = 10,
          min = 0,
          step = 0.5
        )
      )
    })
    tagList(axle_panels)
  })

  output$truckfactor <- renderText({
    req(input$num_axles)
    num_axles <- input$num_axles
    axles <- seq_len(num_axles)
    types <- vapply(
      axles,
      function(i) input[[paste0("axle_type_", i)]],
      character(1),
      USE.NAMES = FALSE
    )
    kips <- vapply(
      axles,
      function(i) input[[paste0("axle_kips_", i)]],
      numeric(1),
      USE.NAMES = FALSE
    )
    esals <- numeric(num_axles)
    for (i in 1:num_axles) {
      if (types[i] == "Single") {
        esals[i] <- single_axle(kips[i])
      } else {
        esals[i] <- tandem_axle(kips[i])
      }
    }
    sum(esals)
  })

  output$axle_summary <- renderTable({
    req(input$num_axles)
    num_axles <- input$num_axles
    axles <- seq_len(num_axles)
    types <- vapply(
      axles,
      function(i) input[[paste0("axle_type_", i)]],
      character(1),
      USE.NAMES = FALSE
    )
    kips <- vapply(
      axles,
      function(i) input[[paste0("axle_kips_", i)]],
      numeric(1),
      USE.NAMES = FALSE
    )
    esals <- numeric(num_axles)
    for (i in 1:num_axles) {
      if (types[i] == "Single") {
        esals[i] <- single_axle(kips[i])
      } else {
        esals[i] <- tandem_axle(kips[i])
      }
    }
    data.frame(
      Axle = axles,
      Type = types,
      Kips = kips,
      EALF = esals,
      check.names = FALSE
    )
  })
})

