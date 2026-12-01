
# ============================================================
# SESSION 8 - LOGISTIC REGRESSION EVALUATION
# Dataset: Task_data_6.xlsx
# ============================================================


# 1. INSTALL AND LOAD PACKAGES

packages <- c(
  "readxl",
  "dplyr",
  "caret",
  "pROC",
  "ggplot2"
)

installed <- rownames(installed.packages())

for (pkg in packages) {
  if (!pkg %in% installed) {
    install.packages(pkg)
  }
}

library(readxl)
library(dplyr)
library(caret)
library(pROC)
library(ggplot2)


# 2. IMPORT DATASET

# Select the Excel file manually
data <- read_excel(file.choose())

# Check dataset
head(data)
str(data)
summary(data)

# Check missing values
colSums(is.na(data))


# 3. DATA PREPARATION

required_variables <- c(
  "heart_failure",
  "age",
  "ejection_fraction",
  "creatinine",
  "hypertension"
)

# Check whether all required variables exist
if (!all(required_variables %in% names(data))) {
  stop("Some required variables are missing from the dataset.")
}

# Select required variables
analysis_data <- data %>%
  select(all_of(required_variables)) %>%
  mutate(
    heart_failure = as.integer(heart_failure),
    hypertension = as.integer(hypertension)
  )

# Remove incomplete observations
analysis_data <- analysis_data[
  complete.cases(analysis_data),
]

# Check outcome categories
if (!all(unique(analysis_data$heart_failure) %in% c(0, 1)) ||
    length(unique(analysis_data$heart_failure)) != 2) {
  stop("heart_failure must contain both 0 and 1.")
}

# Check hypertension categories
if (!all(unique(analysis_data$hypertension) %in% c(0, 1))) {
  stop("hypertension must contain only 0 and 1.")
}

cat("Number of observations:", nrow(analysis_data), "\n")


# ============================================================
# EXERCISE 1 - CONFUSION MATRIX
# ============================================================


# 4. FIT LOGISTIC REGRESSION MODEL

logistic_model <- glm(
  heart_failure ~ age +
    ejection_fraction +
    creatinine +
    hypertension,
  data = analysis_data,
  family = binomial(link = "logit")
)

# Display model results
summary(logistic_model)


# 5. PREDICT PROBABILITIES

predicted_probability <- predict(
  logistic_model,
  newdata = analysis_data,
  type = "response"
)

# Display predicted probabilities
head(predicted_probability)


# 6. CLASSIFY PATIENTS USING CUTOFF = 0.50

predicted_class <- ifelse(
  predicted_probability >= 0.50,
  1,
  0
)

# Convert predictions to factors
actual_class <- factor(
  analysis_data$heart_failure,
  levels = c(0, 1)
)

predicted_class <- factor(
  predicted_class,
  levels = c(0, 1)
)


# 7. CONSTRUCT CONFUSION MATRIX

conf_matrix <- confusionMatrix(
  data = predicted_class,
  reference = actual_class,
  positive = "1",
  mode = "everything"
)

print(conf_matrix)


# 8. CLASSIFICATION TABLE

classification_table <- table(
  Actual = actual_class,
  Predicted = predicted_class
)

cat("\nCLASSIFICATION TABLE:\n")
print(classification_table)


# 9. CALCULATE OVERALL ACCURACY

accuracy <- sum(
  predicted_class == actual_class
) / length(actual_class)

cat("\nOVERALL ACCURACY:\n")
print(round(accuracy, 4))


# ============================================================
# EXERCISE 2 - CLASSIFICATION METRICS
# ============================================================


# 10. EXTRACT CONFUSION MATRIX VALUES

TN <- conf_matrix$table["0", "0"]
FP <- conf_matrix$table["1", "0"]
FN <- conf_matrix$table["0", "1"]
TP <- conf_matrix$table["1", "1"]

# 11. CALCULATE METRICS

sensitivity <- TP / (TP + FN)

specificity <- TN / (TN + FP)

PPV <- TP / (TP + FP)

NPV <- TN / (TN + FN)

# 12. CREATE METRICS TABLE

metrics_table <- data.frame(
  Metric = c(
    "Sensitivity",
    "Specificity",
    "PPV",
    "NPV",
    "Accuracy"
  ),
  Value = c(
    sensitivity,
    specificity,
    PPV,
    NPV,
    accuracy
  )
)

metrics_table$Percentage <- round(
  metrics_table$Value * 100,
  2
)

cat("\nCLASSIFICATION METRICS:\n")
print(metrics_table)


# ============================================================
# EXERCISE 3 - ROC CURVE AND AUC
# ============================================================


# 13. CALCULATE ROC CURVE

roc_model <- roc(
  response = actual_class,
  predictor = predicted_probability,
  levels = c("0", "1"),
  direction = "<",
  quiet = TRUE
)

# 14. CALCULATE AUC

auc_value <- auc(roc_model)

cat("\nAREA UNDER THE CURVE (AUC):\n")
print(round(as.numeric(auc_value), 4))


# 15. PLOT ROC CURVE

roc_plot <- ggroc(
  roc_model,
  legacy.axes = TRUE,
  linewidth = 1.2
) +
  geom_abline(
    intercept = 0,
    slope = 1,
    linetype = "dashed"
  ) +
  labs(
    title = "ROC Curve - Heart Failure Prediction",
    subtitle = paste(
      "AUC =",
      round(as.numeric(auc_value), 3)
    ),
    x = "False Positive Rate (1 - Specificity)",
    y = "Sensitivity"
  ) +
  theme_minimal()

print(roc_plot)


# ============================================================
# 16. FINAL RESULTS
# ============================================================

cat("\n========== FINAL SUMMARY ==========\n")

cat("Sample Size:", nrow(analysis_data), "\n")

cat("True Positives:", TP, "\n")
cat("True Negatives:", TN, "\n")
cat("False Positives:", FP, "\n")
cat("False Negatives:", FN, "\n")

cat("Accuracy:", round(accuracy * 100, 2), "%\n")
cat("Sensitivity:", round(sensitivity * 100, 2), "%\n")
cat("Specificity:", round(specificity * 100, 2), "%\n")
cat("PPV:", round(PPV * 100, 2), "%\n")
cat("NPV:", round(NPV * 100, 2), "%\n")
cat("AUC:", round(as.numeric(auc_value), 4), "\n")


# ============================================================
# 17. EXPORT RESULTS
# ============================================================

write.csv(
  metrics_table,
  "Session8_Classification_Metrics.csv",
  row.names = FALSE
)

write.csv(
  classification_table,
  "Session8_Confusion_Matrix.csv"
)

ggsave(
  "Session8_ROC_Curve.png",
  plot = roc_plot,
  width = 8,
  height = 6,
  dpi = 300
)

cat("\nAll results have been exported successfully.\n")
