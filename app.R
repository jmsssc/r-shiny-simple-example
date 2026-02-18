source("globals.R")
ui <- fluidPage(plotOutput("p"))
# server function for plotting y=x^2
server <- function(input, output, session) output$p <- renderPlot(ggplot(d, aes(x, y)) + geom_line())
shinyApp(ui, server)
