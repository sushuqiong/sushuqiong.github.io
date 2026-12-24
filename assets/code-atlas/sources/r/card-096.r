library(shiny)
ui <- fluidPage(
  titlePanel('BMI计算'),
  numericInput('height', '身高(cm):', 170),
  numericInput('weight', '体重(kg):', 65),
  h3('您的BMI:'), textOutput('bmi'))
server <- function(input, output) {
  output$bmi <- renderText({
    bmi <- input$weight / ((input$height / 100)^2)
    paste(round(bmi, 2), ifelse(bmi < 18.5, '(偏瘦)',
      ifelse(bmi < 24, '(正常)', ifelse(bmi < 28, '(超重)', '(肥胖)'))))
  })
}
shinyApp(ui, server)
