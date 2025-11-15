library(tm)
library(e1071)
source("helpers.R")

# Load data
df <- read.csv("spam_data.csv", stringsAsFactors = FALSE)

# Clean text
corpus <- clean_corpus(df$text)

# Document-Term Matrix
dtm <- DocumentTermMatrix(corpus)
dtm <- removeSparseTerms(dtm, 0.99)

# Train-test split
set.seed(123)
train_idx <- sample(1:nrow(dtm), 0.8 * nrow(dtm))

train_dtm <- as.matrix(dtm[train_idx, ])
test_dtm  <- as.matrix(dtm[-train_idx, ])

train_labels <- df$label[train_idx]
test_labels  <- df$label[-train_idx]

# Train Naive Bayes model
model <- naiveBayes(train_dtm, as.factor(train_labels))

# Save model
saveRDS(model, "spam_model.rds")

# Evaluate
preds <- predict(model, test_dtm)
acc <- mean(preds == test_labels)

cat("Model Accuracy:", acc, "\n")
cat("Confusion Matrix:\n")
print(table(Predicted = preds, Actual = test_labels))
