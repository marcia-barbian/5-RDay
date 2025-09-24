library(shiny)
library(ggplot2)

# ---------------- UI ----------------
ui <- fluidPage(
  titlePanel("Histograma Interativo"),
  
  sidebarLayout(
    sidebarPanel(
      sliderInput(
        inputId = "n",
        label   = "Número de observações:",
        min     = 10,
        max     = 1000,
        value   = 100,
        step    = 10
      ),
      sliderInput(
        inputId = "bins",
        label   = "Número de bins:",
        min     = 5,
        max     = 50,
        value   = 20
      )
    ),
    
    mainPanel(
      plotOutput("histPlot")
    )
  )
)

# ---------------- SERVER ----------------
server <- function(input, output, session) {
  
  output$histPlot <- renderPlot({
    # gera dados aleatórios
    x <- rnorm(input$n)
    
    ggplot(data.frame(x), aes(x)) +
      geom_histogram(bins = input$bins,
                     fill = "steelblue",
                     color = "white") +
      labs(
        title = paste("Histograma de", input$n, "observações"),
        x = "Valores",
        y = "Frequência"
      ) +
      theme_minimal(base_size = 16)
  })
}

# ---------------- APP ----------------
shinyApp(ui = ui, server = server)
