library(shiny)
library(tm)
source("helpers.R")

# Load trained model
model <- readRDS("spam_model.rds")

# UI
ui <- fluidPage(
  titlePanel("Spam Email Classifier"),
  
  sidebarLayout(
    sidebarPanel(
      textAreaInput("email_input", "Enter Email Text:", height = "200px"),
      actionButton("predict_btn", "Predict")
    ),
    
    mainPanel(
      h3("Prediction Result:"),
      verbatimTextOutput("prediction_output")
    )
  )
)

# Server
server <- function(input, output) {
  
  observeEvent(input$predict_btn, {
    req(input$email_input)
    
    # Preprocess the input text
    corpus <- clean_corpus(input$email_input)
    dtm <- DocumentTermMatrix(corpus)
    dtm_matrix <- as.matrix(dtm)
    
    # Predict using trained model
    pred <- predict(model, dtm_matrix)
    
    output$prediction_output <- renderText({
      paste("The email is classified as:", pred)
    })
  })
}

shinyApp(ui = ui, server = server)
