# Session 4 – Inferential Statistics | Practical Tasks

## Overview
This repository contains the practical assignments for Session 3 of the Inferential Statistics training. The tasks focus on applying statistical methods in R to investigate relationships between variables, predict outcomes, and analyze time-to-event data.

Three datasets were analyzed using different inferential statistical approaches.

---

## Task 1 – Sleep Study
### Correlation and Linear Regression

**Objective:**  
Investigate the relationships between sleep duration, sleep quality, stress, and attention performance among university students.

### Tasks
- Examine the dataset structure using `str()` and `summary()`.
- Check for missing values.
- Visualize the relationship between sleep duration and attention score using a scatterplot.
- Perform Pearson correlation to assess the association between sleep hours and attention score.
- Perform Spearman correlation to investigate the relationship between stress and attention score.
- Calculate a correlation matrix for the sleep-related variables.
- Conduct simple linear regression using sleep duration as the predictor of attention score.
- Conduct multiple linear regression using sleep duration, sleep quality, and stress as predictors.
- Compare the two regression models using model-fit statistics and nested model comparison.

### Statistical Methods
- Descriptive Statistics
- Pearson Correlation
- Spearman Correlation
- Correlation Matrix
- Simple Linear Regression
- Multiple Linear Regression
- Model Comparison

---

## Task 2 – Exercise Study
### Logistic Regression

**Objective:**  
Investigate whether exercise duration, age, BMI, and motivation can predict the likelihood of recovery.

### Tasks
- Calculate the number of recovered and non-recovered participants.
- Calculate the overall recovery rate.
- Categorize exercise duration into two groups:
  - Less than 5 hours
  - 5 hours or more
- Create a frequency table to examine recovery status across exercise groups.
- Fit a binary logistic regression model using age, exercise duration, BMI, and motivation as predictors.
- Identify statistically significant predictors.
- Calculate odds ratios (ORs) and confidence intervals.
- Interpret the associations between predictors and recovery likelihood.

### Statistical Methods
- Frequency Tables
- Recovery Rate Calculation
- Binary Logistic Regression
- Odds Ratios (OR)
- Confidence Intervals

---

## Task 3 – Hospital Study
### Survival Analysis

**Objective:**  
Compare time to hospital discharge between Standard and Enhanced treatment groups.

### Tasks
- Calculate the number of patients in each treatment group.
- Identify observed discharge events and censored observations.
- Calculate descriptive statistics for hospital stay duration.
- Estimate Kaplan–Meier survival curves for both treatment groups.
- Perform a Log-rank test to compare the groups.
- Conduct Cox proportional hazards regression including treatment group, age, and severity score.
- Calculate and interpret hazard ratios (HRs) and confidence intervals.
- Assess the proportional hazards assumption.

### Statistical Methods
- Survival Data Preparation
- Kaplan–Meier Estimation
- Log-rank Test
- Cox Proportional Hazards Regression
- Hazard Ratios (HR)
- Proportional Hazards Diagnostics

---

## Repository Contents

The repository includes the R scripts used to perform the analyses, statistical outputs, tables, and visualizations generated from the datasets.

Results and interpretations are documented separately within the repository.

---

## Tools & Packages

**Language:** R

**Packages:**
- `readxl` – Import Excel datasets
- `ggplot2` – Data visualization
- `dplyr` – Data manipulation
- `survival` – Survival analysis
- `survminer` – Survival visualization

---

## Learning Objectives

- Understand the selection of statistical methods according to outcome variable types.
- Apply correlation and regression techniques to research datasets.
- Interpret regression coefficients, odds ratios, and hazard ratios.
- Perform statistical hypothesis testing.
- Compare statistical models.
- Analyze time-to-event data with censoring.
- Evaluate model assumptions and interpret statistical findings.

---

## Notes

All analyses were conducted in R using the datasets provided for the practical assignments. The scripts, outputs, and interpretations are included in this repository for reproducibility and educational purposes.

Statistical associations should not be interpreted as causal relationships unless supported by an appropriate study design.
