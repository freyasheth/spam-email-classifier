# 📧 Spam Email Classifier (R + Naive Bayes + Shiny)
### By Freya Sheth • B.Tech in Data Science & AI • IIT Guwahati

This project implements a complete **Spam Email Classification** system using the **Naive Bayes algorithm** in R.  
It includes an end-to-end workflow from text preprocessing to model training, evaluation, and a Shiny-based interactive UI for real-time prediction.

---

## 🔍 Overview

The goal of this project is to classify email text into:

- **spam** — unsolicited, promotional, or potentially harmful emails  
- **ham** — normal, genuine messages  

This is a classic NLP (Natural Language Processing) problem and commonly part of Data Science coursework.

---

## 🧠 Model & Methods

The project uses:

- **Text Preprocessing**
  - Lowercasing  
  - Removing numbers & punctuation  
  - Stopword removal  
  - Stemming (`SnowballC`)  
  - Whitespace cleanup  

- **Feature Extraction**
  - Binary **Document-Term Matrix** using `tm`  

- **Classification Model**
  - **Naive Bayes** (`e1071` package)  
  - 80–20 train/test split  
  - Accuracy + confusion matrix evaluation  

- **Deployment**
  - Saved model (`spam_model.rds`)  
  - Interactive **Shiny app** for real-time predictions  

---

## 📂 Project Structure
spam-email-classifier/
│
├── analysis.Rmd # Full RMarkdown analysis + model training pipeline
├── app.R # Shiny app for real-time text classification
├── helpers.R # Text cleaning and preprocessing utilities
├── model_train.R # Script to train Naive Bayes classifier
├── spam_data.csv # Dataset (spam/ham email samples)
├── spam_model.rds # Saved model for Shiny
└── README.md # Project documentation

---

## ▶️ Running the Project

### **1. Install required packages**
```r
install.packages(c("tm", "SnowballC", "e1071", "shiny"))
```
### **2. Train the model
(Only needed if re-training)
```r
source("model_train.R")
```
This generates the file: spam_model.rds
### **3. Run the Shiny App
```r
shiny::runApp()
```
You will see a clean UI where you can paste an email and classify it as Spam or Ham.

### Example Output (Model Evaluation)
- Accuracy: ~90–96% (varies by dataset size)
- Confusion matrix included in analysis.Rmd
## Dataset
- The dataset consists of labeled email messages (spam or ham).
- A larger dataset improves accuracy and reduces sparsity in the DTM.
## Features
- End-to-end ML text classification pipeline
- Simple, interpretable Naive Bayes model
- Real-time prediction using Shiny
- Clean modular R scripts
- Perfect for academic ML/NLP demonstration
