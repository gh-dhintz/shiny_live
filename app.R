library(shiny)

# Load mtcars data
data(mtcars)

# UI
ui <- fluidPage(
  titlePanel("MTCars Dashboard - Shinylive"),

  sidebarLayout(
    sidebarPanel(
      width = 3,
      h4("Controls"),

      selectInput("x_var",
                  "X Variable:",
                  choices = c("mpg", "cyl", "disp", "hp", "drat", "wt", "qsec"),
                  selected = "wt"),

      selectInput("y_var",
                  "Y Variable:",
                  choices = c("mpg", "cyl", "disp", "hp", "drat", "wt", "qsec"),
                  selected = "mpg"),

      selectInput("color_var",
                  "Color by:",
                  choices = c("cyl", "gear", "am", "vs"),
                  selected = "cyl"),

      hr(),

      sliderInput("cyl_filter",
                  "Filter by Cylinders:",
                  min = 4,
                  max = 8,
                  value = c(4, 8),
                  step = 2)
    ),

    mainPanel(
      width = 9,

      fluidRow(
        column(12,
          wellPanel(
            h4("Scatter Plot"),
            plotOutput("scatter_plot", height = "400px")
          )
        )
      ),

      fluidRow(
        column(6,
          wellPanel(
            h4("MPG Distribution"),
            plotOutput("mpg_hist", height = "300px")
          )
        ),
        column(6,
          wellPanel(
            h4("Summary Statistics"),
            tableOutput("summary_table")
          )
        )
      )
    )
  )
)

# Server
server <- function(input, output, session) {

  # Reactive filtered data
  filtered_data <- reactive({
    df <- mtcars
    df <- df[df$cyl >= input$cyl_filter[1] & df$cyl <= input$cyl_filter[2], ]
    df
  })

  # Scatter plot
  output$scatter_plot <- renderPlot({
    df <- filtered_data()

    # Get unique values for color grouping
    color_vals <- unique(df[[input$color_var]])
    colors <- rainbow(length(color_vals))

    # Create color vector
    plot_colors <- colors[match(df[[input$color_var]], color_vals)]

    # Create scatter plot
    plot(df[[input$x_var]], df[[input$y_var]],
         col = plot_colors,
         pch = 19,
         cex = 1.5,
         main = paste(input$y_var, "vs", input$x_var),
         xlab = input$x_var,
         ylab = input$y_var,
         cex.main = 1.5,
         cex.lab = 1.2)

    # Add legend
    legend("topright",
           legend = color_vals,
           col = colors,
           pch = 19,
           title = input$color_var,
           cex = 1.1)

    # Add grid
    grid()
  })

  # MPG histogram
  output$mpg_hist <- renderPlot({
    df <- filtered_data()

    hist(df$mpg,
         breaks = 10,
         col = "steelblue",
         border = "black",
         main = "MPG Distribution",
         xlab = "Miles per Gallon",
         ylab = "Frequency",
         cex.main = 1.5,
         cex.lab = 1.2)

    # Add grid
    grid()
  })

  # Summary table
  output$summary_table <- renderTable({
    df <- filtered_data()

    summary_df <- data.frame(
      Statistic = c("Mean", "Std Dev", "Min", "Max"),
      MPG = c(
        round(mean(df$mpg), 2),
        round(sd(df$mpg), 2),
        round(min(df$mpg), 2),
        round(max(df$mpg), 2)
      ),
      HP = c(
        round(mean(df$hp), 2),
        round(sd(df$hp), 2),
        round(min(df$hp), 2),
        round(max(df$hp), 2)
      ),
      WT = c(
        round(mean(df$wt), 2),
        round(sd(df$wt), 2),
        round(min(df$wt), 2),
        round(max(df$wt), 2)
      )
    )

    summary_df
  }, striped = TRUE, hover = TRUE)
}

# Run the app
shinyApp(ui = ui, server = server)
