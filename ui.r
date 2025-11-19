library(shiny)

shinyUI(
  fluidPage(
    titlePanel("Axle Configuration Tool"),
    sidebarLayout(
      sidebarPanel(
        sliderInput(
          inputId = "num_axles",
          label = "Number of axles",
          min = 1,
          max = 10,
          value = 2,
          step = 1
        )
      ),
      mainPanel(
        h3("Axle Inputs"),
        uiOutput("axle_inputs"),
        h3("Summary"),
        tableOutput("axle_summary"),
        h3("Truck Factor"),
        shiny::textOutput("truckfactor")
      )
    )
  )
)

