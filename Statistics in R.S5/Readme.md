# Session 8 – Logistic Regression Evaluation

## Practical Application: Heart Failure Prediction

### Overview
This session focuses on evaluating a binary logistic regression model and assessing its predictive performance using classification metrics and ROC analysis.

The exercises use a separate dataset, `Task_data_6.xlsx`, to predict heart failure based on patient characteristics.

---

## Dataset Information

The dataset contains the following variables:

| Variable | Description |
|---|---|
| `heart_failure` | Binary outcome (0 = No heart failure, 1 = Heart failure) |
| `age` | Patient age in years |
| `ejection_fraction` | Ejection fraction percentage |
| `creatinine` | Serum creatinine level |
| `hypertension` | Hypertension status (0 = No, 1 = Yes) |

---

## Exercise 1 – Confusion Matrix

### Objective
Build a binary logistic regression model to predict heart failure using the available predictors and evaluate its classification performance.

### Tasks
1. Fit a logistic regression model using `age`, `ejection_fraction`, `creatinine`, and `hypertension` as predictors.
2. Generate predicted probabilities for each patient.
3. Classify patients using a probability cutoff of 0.50.
4. Construct a confusion matrix comparing actual and predicted classifications.
5. Report the classification table.
6. Calculate overall classification accuracy.

---

## Exercise 2 – Classification Metrics

### Objective
Evaluate the classification performance of the logistic regression model using different performance metrics.

### Tasks
Using the classification results from Exercise 1:

1. Calculate Sensitivity.
2. Calculate Specificity.
3. Calculate Positive Predictive Value (PPV).
4. Calculate Negative Predictive Value (NPV).
5. Interpret each metric in the context of heart failure prediction.

---

## Exercise 3 – ROC Curve and AUC

### Objective
Evaluate the model's ability to distinguish between patients with and without heart failure across different classification thresholds.

### Tasks
1. Generate the ROC curve using the predicted probabilities from the logistic regression model.
2. Calculate the Area Under the Curve (AUC).
3. Plot and interpret the ROC curve.
4. Evaluate the model's overall discriminatory ability based on the AUC.

---

## Repository Contents

The files associated with this practical session will be uploaded to this repository, including:

- The original dataset (`Task_data_6.xlsx`)
- R scripts used to perform the analyses
- Classification and evaluation results
- Confusion matrix and classification metrics
- ROC curve visualization
- Practical exercise documentation

---

## Learning Objectives

By completing this session, the following concepts and evaluation methods are covered:

- Binary Logistic Regression
- Predicted Probabilities and Classification Thresholds
- Confusion Matrix
- Classification Accuracy
- Sensitivity and Specificity
- Positive and Negative Predictive Values
- ROC Curve
- Area Under the Curve (AUC)
- Model Performance Evaluation

---

**Session 8 – Logistic Regression Evaluation**  
*Practical application of classification model evaluation using heart failure prediction.*
