
# ============================================================
# SESSION 4 - INFERENTIAL STATISTICS
# COMPLETE PRACTICAL TASKS
#
# Task 1: Sleep Study
# Task 2: Exercise Study
# Task 3: Hospital Study
#
# Excel Support: XLSX / XLS
# ============================================================


# ============================================================
# 0. INITIAL SETUP
# ============================================================

# Install required packages

packages <- c(
  "readxl",
  "ggplot2",
  "dplyr",
  "survival",
  "survminer"
)

for (p in packages) {
  if (!requireNamespace(p, quietly = TRUE)) {
    install.packages(p)
  }
}

# Load packages

library(readxl)
library(ggplot2)
library(dplyr)
library(survival)
library(survminer)

# Create output folders

output_dir <- "Session_3_Outputs"

dir.create(output_dir, showWarnings = FALSE)

for (folder in c(
  "Task_1_Sleep",
  "Task_2_Exercise",
  "Task_3_Hospital"
)) {
  dir.create(
    file.path(output_dir, folder),
    recursive = TRUE,
    showWarnings = FALSE
  )
}

# Excel import function

import_excel <- function(task_name) {
  
  cat("\nSelect Excel file for:", task_name, "\n")
  
  file_path <- file.choose()
  
  data <- read_excel(file_path)
  
  data <- as.data.frame(data)
  
  cat("\nFile successfully imported:", file_path, "\n")
  
  return(data)
}

cat("\nSESSION 3 ANALYSIS STARTED\n")


# ============================================================
# TASK 1 - SLEEP STUDY
# Correlation and Linear Regression
# ============================================================

cat("\n====================================\n")
cat("TASK 1: SLEEP STUDY\n")
cat("====================================\n")

# 1. Import Excel dataset

sleep_data <- import_excel("Sleep Study")

# 2. Examine dataset

cat("\nDATA STRUCTURE:\n")
str(sleep_data)

cat("\nSUMMARY:\n")
print(summary(sleep_data))

cat("\nMISSING VALUES:\n")
print(colSums(is.na(sleep_data)))

# 3. Check required variables

sleep_vars <- c(
  "Sleep_Hours",
  "Sleep_Quality",
  "Stress_Score",
  "Attention_Score"
)

stopifnot(
  all(sleep_vars %in% names(sleep_data))
)

# 4. Convert variables to numeric

sleep_data[sleep_vars] <- lapply(
  sleep_data[sleep_vars],
  function(x) as.numeric(as.character(x))
)

# 5. Scatterplot

p1 <- ggplot(
  sleep_data,
  aes(
    x = Sleep_Hours,
    y = Attention_Score
  )
) +
  geom_point() +
  geom_smooth(method = "lm", se = TRUE) +
  labs(
    title = "Sleep Duration and Attention Score",
    x = "Sleep Hours",
    y = "Attention Score"
  ) +
  theme_minimal()

print(p1)

ggsave(
  file.path(output_dir, "Task_1_Sleep", "Scatterplot.png"),
  p1,
  width = 8,
  height = 6
)

# 6. Pearson Correlation

pearson_data <- sleep_data[
  complete.cases(
    sleep_data[c("Sleep_Hours", "Attention_Score")]
  ),
]

pearson_result <- cor.test(
  pearson_data$Sleep_Hours,
  pearson_data$Attention_Score,
  method = "pearson"
)

cat("\nPEARSON CORRELATION:\n")
print(pearson_result)

# 7. Spearman Correlation

spearman_data <- sleep_data[
  complete.cases(
    sleep_data[c("Stress_Score", "Attention_Score")]
  ),
]

spearman_result <- cor.test(
  spearman_data$Stress_Score,
  spearman_data$Attention_Score,
  method = "spearman",
  exact = FALSE
)

cat("\nSPEARMAN CORRELATION:\n")
print(spearman_result)

# 8. Correlation Matrix

correlation_matrix <- cor(
  sleep_data[sleep_vars],
  use = "pairwise.complete.obs",
  method = "pearson"
)

print(correlation_matrix)

write.csv(
  correlation_matrix,
  file.path(output_dir, "Task_1_Sleep", "Correlation_Matrix.csv")
)

# 9. Simple Linear Regression

model_simple <- lm(
  Attention_Score ~ Sleep_Hours,
  data = sleep_data
)

cat("\nSIMPLE LINEAR REGRESSION:\n")
print(summary(model_simple))

# 10. Multiple Linear Regression

model_multiple <- lm(
  Attention_Score ~ Sleep_Hours +
    Sleep_Quality +
    Stress_Score,
  data = sleep_data
)

cat("\nMULTIPLE LINEAR REGRESSION:\n")
print(summary(model_multiple))

# 11. Compare models using identical observations

comparison_data <- sleep_data[
  complete.cases(
    sleep_data[
      c(
        "Attention_Score",
        "Sleep_Hours",
        "Sleep_Quality",
        "Stress_Score"
      )
    ]
  ),
]

simple_comparison <- lm(
  Attention_Score ~ Sleep_Hours,
  data = comparison_data
)

multiple_comparison <- lm(
  Attention_Score ~ Sleep_Hours +
    Sleep_Quality +
    Stress_Score,
  data = comparison_data
)

model_comparison <- data.frame(
  Model = c("Simple", "Multiple"),
  R_squared = c(
    summary(simple_comparison)$r.squared,
    summary(multiple_comparison)$r.squared
  ),
  Adjusted_R_squared = c(
    summary(simple_comparison)$adj.r.squared,
    summary(multiple_comparison)$adj.r.squared
  ),
  AIC = c(
    AIC(simple_comparison),
    AIC(multiple_comparison)
  )
)

cat("\nMODEL COMPARISON:\n")
print(model_comparison)

cat("\nNESTED MODEL COMPARISON:\n")
nested_comparison <- anova(
  simple_comparison,
  multiple_comparison
)

print(nested_comparison)

write.csv(
  model_comparison,
  file.path(output_dir, "Task_1_Sleep", "Model_Comparison.csv"),
  row.names = FALSE
)

# 12. Regression diagnostic plots

png(
  file.path(
    output_dir,
    "Task_1_Sleep",
    "Regression_Diagnostics.png"
  ),
  width = 1200,
  height = 1000
)

par(mfrow = c(2, 2))
plot(multiple_comparison)

dev.off()

# 13. Save results

capture.output(
  str(sleep_data),
  summary(sleep_data),
  colSums(is.na(sleep_data)),
  pearson_result,
  spearman_result,
  summary(model_simple),
  summary(model_multiple),
  model_comparison,
  nested_comparison,
  file = file.path(
    output_dir,
    "Task_1_Sleep",
    "Statistical_Results.txt"
  )
)


# ============================================================
# TASK 2 - EXERCISE STUDY
# Logistic Regression
# ============================================================

cat("\n====================================\n")
cat("TASK 2: EXERCISE STUDY\n")
cat("====================================\n")

# 1. Import Excel dataset

exercise_data <- import_excel("Exercise Study")

# 2. Examine dataset

cat("\nDATA STRUCTURE:\n")
str(exercise_data)

cat("\nSUMMARY:\n")
print(summary(exercise_data))

cat("\nMISSING VALUES:\n")
print(colSums(is.na(exercise_data)))

# 3. Check variables

exercise_vars <- c(
  "Recovery_Status",
  "Age",
  "Exercise_Hours",
  "BMI",
  "Motivation_Score"
)

stopifnot(
  all(exercise_vars %in% names(exercise_data))
)

# 4. Convert predictors

numeric_vars <- c(
  "Age",
  "Exercise_Hours",
  "BMI",
  "Motivation_Score"
)

exercise_data[numeric_vars] <- lapply(
  exercise_data[numeric_vars],
  function(x) as.numeric(as.character(x))
)

# 5. Examine recovery coding

cat("\nRECOVERY STATUS VALUES:\n")

print(table(
  exercise_data$Recovery_Status,
  useNA = "ifany"
))

# 6. Convert recovery status to binary

recovery_text <- tolower(
  trimws(as.character(exercise_data$Recovery_Status))
)

positive_values <- c(
  "1",
  "yes",
  "recovered",
  "true"
)

negative_values <- c(
  "0",
  "no",
  "not recovered",
  "not_recovered",
  "false"
)

exercise_data$Recovery_Binary <- ifelse(
  is.na(recovery_text),
  NA_integer_,
  ifelse(
    recovery_text %in% positive_values,
    1L,
    ifelse(
      recovery_text %in% negative_values,
      0L,
      NA_integer_
    )
  )
)

unexpected_values <- unique(
  recovery_text[
    !is.na(recovery_text) &
      !recovery_text %in% c(
        positive_values,
        negative_values
      )
  ]
)

if (length(unexpected_values) > 0) {
  stop(
    paste(
      "Unknown Recovery_Status values:",
      paste(unexpected_values, collapse = ", ")
    )
  )
}

# 7. Recovery counts

recovery_counts <- table(
  factor(
    exercise_data$Recovery_Binary,
    levels = c(0, 1),
    labels = c("Not Recovered", "Recovered")
  )
)

cat("\nRECOVERY COUNTS:\n")
print(recovery_counts)

# 8. Overall recovery rate

recovery_rate <- mean(
  exercise_data$Recovery_Binary,
  na.rm = TRUE
) * 100

cat("\nOVERALL RECOVERY RATE:\n")
print(recovery_rate)

# 9. Exercise duration groups

exercise_data$Exercise_Group <- ifelse(
  is.na(exercise_data$Exercise_Hours),
  NA,
  ifelse(
    exercise_data$Exercise_Hours < 5,
    "Less than 5 hours",
    "5 hours or more"
  )
)

# 10. Frequency table

frequency_table <- table(
  exercise_data$Exercise_Group,
  exercise_data$Recovery_Binary,
  useNA = "no"
)

cat("\nFREQUENCY TABLE:\n")
print(frequency_table)

frequency_percentages <- prop.table(
  frequency_table,
  margin = 1
) * 100

cat("\nROW PERCENTAGES:\n")
print(round(frequency_percentages, 2))

# 11. Prepare complete observations

analysis_data <- exercise_data[
  complete.cases(
    exercise_data[
      c(
        "Recovery_Binary",
        "Age",
        "Exercise_Hours",
        "BMI",
        "Motivation_Score"
      )
    ]
  ),
]

if (length(unique(analysis_data$Recovery_Binary)) != 2) {
  stop("Both recovery categories are required for logistic regression.")
}

# 12. Logistic Regression

logistic_model <- glm(
  Recovery_Binary ~ Age +
    Exercise_Hours +
    BMI +
    Motivation_Score,
  data = analysis_data,
  family = binomial(link = "logit")
)

cat("\nLOGISTIC REGRESSION:\n")
print(summary(logistic_model))

# 13. Odds Ratios

odds_ratios <- exp(coef(logistic_model))

# 14. Confidence Intervals

logistic_ci <- exp(
  confint.default(logistic_model)
)

# 15. Results table

logistic_results <- data.frame(
  Variable = names(coef(logistic_model)),
  Coefficient = coef(logistic_model),
  Odds_Ratio = odds_ratios,
  CI_Lower = logistic_ci[, 1],
  CI_Upper = logistic_ci[, 2],
  P_Value = summary(logistic_model)$coefficients[, 4]
)

cat("\nLOGISTIC REGRESSION RESULTS:\n")
print(logistic_results)

# 16. Recovery visualization

recovery_plot_data <- analysis_data %>%
  group_by(Exercise_Group) %>%
  summarise(
    Recovery_Rate = mean(Recovery_Binary) * 100,
    .groups = "drop"
  )

p2 <- ggplot(
  recovery_plot_data,
  aes(
    x = Exercise_Group,
    y = Recovery_Rate
  )
) +
  geom_col() +
  labs(
    title = "Recovery Rate by Exercise Group",
    x = "Exercise Duration",
    y = "Recovery Rate (%)"
  ) +
  theme_minimal()

print(p2)

ggsave(
  file.path(
    output_dir,
    "Task_2_Exercise",
    "Recovery_Rate.png"
  ),
  p2,
  width = 8,
  height = 6
)

# 17. Save results

write.csv(
  logistic_results,
  file.path(
    output_dir,
    "Task_2_Exercise",
    "Logistic_Regression_Results.csv"
  ),
  row.names = FALSE
)

write.csv(
  frequency_table,
  file.path(
    output_dir,
    "Task_2_Exercise",
    "Recovery_Frequency.csv"
  )
)

capture.output(
  str(exercise_data),
  summary(exercise_data),
  recovery_counts,
  recovery_rate,
  frequency_table,
  frequency_percentages,
  summary(logistic_model),
  logistic_results,
  file = file.path(
    output_dir,
    "Task_2_Exercise",
    "Statistical_Results.txt"
  )
)



# ============================================================
# TASK 3 - HOSPITAL STUDY
# Survival Analysis
# ============================================================

cat("\n====================================\n")
cat("TASK 3: HOSPITAL STUDY\n")
cat("====================================\n")


# 1. Import Excel dataset

hospital_data <- import_excel("Hospital Study")


# 2. Examine dataset

cat("\nDATA STRUCTURE:\n")
str(hospital_data)

cat("\nSUMMARY:\n")
print(summary(hospital_data))

cat("\nMISSING VALUES:\n")
print(colSums(is.na(hospital_data)))


# 3. Check required variables
# Corrected names according to the actual Excel file

hospital_vars <- c(
  "Treatment_Group",
  "Age",
  "Severity_Score",
  "Hospital_Time",
  "Discharge_Status"
)

stopifnot(
  all(hospital_vars %in% names(hospital_data))
)


# 4. Convert variables to appropriate formats

hospital_data$Age <- as.numeric(
  as.character(hospital_data$Age)
)

hospital_data$Severity_Score <- as.numeric(
  as.character(hospital_data$Severity_Score)
)

hospital_data$Hospital_Time <- as.numeric(
  as.character(hospital_data$Hospital_Time)
)

hospital_data$Discharge_Status <- as.numeric(
  as.character(hospital_data$Discharge_Status)
)

hospital_data$Treatment_Group <- trimws(
  as.character(hospital_data$Treatment_Group)
)


# 5. Check treatment groups

cat("\nTREATMENT GROUPS:\n")
print(table(hospital_data$Treatment_Group))

hospital_data$Treatment_Group <- factor(
  hospital_data$Treatment_Group,
  levels = c("Standard", "Enhanced")
)


# 6. Check discharge status coding

cat("\nDISCHARGE STATUS VALUES:\n")
print(table(
  hospital_data$Discharge_Status,
  useNA = "ifany"
))

if (!all(
  na.omit(unique(hospital_data$Discharge_Status)) %in% c(0, 1)
)) {
  stop("Discharge_Status must contain only 0 and 1.")
}

# Assumption:
# 1 = Discharge observed (event)
# 0 = Censored observation


# 7. Number of patients in each treatment group

patient_counts <- table(
  hospital_data$Treatment_Group,
  useNA = "ifany"
)

cat("\nNUMBER OF PATIENTS IN EACH GROUP:\n")
print(patient_counts)


# 8. Number of observed and censored cases

discharge_counts <- table(
  factor(
    hospital_data$Discharge_Status,
    levels = c(0, 1),
    labels = c("Censored", "Discharged")
  )
)

cat("\nDISCHARGE AND CENSORED COUNTS:\n")
print(discharge_counts)


# 9. Descriptive statistics for hospital time

hospital_time_summary <- c(
  Mean = mean(hospital_data$Hospital_Time, na.rm = TRUE),
  Median = median(hospital_data$Hospital_Time, na.rm = TRUE),
  Minimum = min(hospital_data$Hospital_Time, na.rm = TRUE),
  Maximum = max(hospital_data$Hospital_Time, na.rm = TRUE),
  Range = diff(range(hospital_data$Hospital_Time, na.rm = TRUE))
)

cat("\nHOSPITAL TIME SUMMARY:\n")
print(hospital_time_summary)


# 10. Prepare survival analysis dataset

survival_data <- hospital_data[
  complete.cases(
    hospital_data[
      c(
        "Hospital_Time",
        "Discharge_Status",
        "Treatment_Group",
        "Age",
        "Severity_Score"
      )
    ]
  ),
]

if (nrow(survival_data) == 0) {
  stop("No complete observations available for survival analysis.")
}

if (any(survival_data$Hospital_Time < 0)) {
  stop("Hospital_Time cannot contain negative values.")
}

if (length(unique(survival_data$Treatment_Group)) < 2) {
  stop("Both treatment groups are required.")
}


# 11. Create survival object

survival_object <- Surv(
  time = survival_data$Hospital_Time,
  event = survival_data$Discharge_Status
)


# 12. Kaplan-Meier survival curves

km_fit <- survfit(
  survival_object ~ Treatment_Group,
  data = survival_data
)

cat("\nKAPLAN-MEIER RESULTS:\n")
print(summary(km_fit))


# 13. Plot Kaplan-Meier curves

km_plot <- ggsurvplot(
  km_fit,
  data = survival_data,
  risk.table = TRUE,
  pval = TRUE,
  conf.int = TRUE,
  xlab = "Hospital Time",
  ylab = "Probability of Remaining Hospitalized",
  title = "Kaplan-Meier Curves by Treatment Group",
  legend.title = "Treatment Group",
  legend.labs = c("Standard", "Enhanced"),
  palette = c("#2C7FB8", "#D95F0E"),
  ggtheme = theme_minimal()
)

print(km_plot)


# Save Kaplan-Meier plot

png(
  file.path(
    output_dir,
    "Task_3_Hospital",
    "Kaplan_Meier_Curves.png"
  ),
  width = 1200,
  height = 1000
)

print(km_plot)

dev.off()


# 14. Log-rank test

logrank_test <- survdiff(
  Surv(Hospital_Time, Discharge_Status) ~ Treatment_Group,
  data = survival_data
)

cat("\nLOG-RANK TEST:\n")
print(logrank_test)

logrank_p_value <- 1 - pchisq(
  logrank_test$chisq,
  df = length(logrank_test$n) - 1
)

cat("\nLOG-RANK P-VALUE:\n")
print(logrank_p_value)


# 15. Cox proportional hazards regression

cox_model <- coxph(
  Surv(Hospital_Time, Discharge_Status) ~
    Treatment_Group +
    Age +
    Severity_Score,
  data = survival_data
)

cat("\nCOX REGRESSION RESULTS:\n")
print(summary(cox_model))


# 16. Hazard Ratios and Confidence Intervals

cox_summary <- summary(cox_model)

hazard_ratios <- data.frame(
  Variable = rownames(cox_summary$coefficients),
  Hazard_Ratio = cox_summary$coefficients[, "exp(coef)"],
  CI_Lower = cox_summary$conf.int[, "lower .95"],
  CI_Upper = cox_summary$conf.int[, "upper .95"],
  P_Value = cox_summary$coefficients[, "Pr(>|z|)"]
)

cat("\nHAZARD RATIOS:\n")
print(hazard_ratios)


# 17. Check proportional hazards assumption

ph_test <- cox.zph(cox_model)

cat("\nPROPORTIONAL HAZARDS TEST:\n")
print(ph_test)


# 18. Save Cox diagnostic plot

png(
  file.path(
    output_dir,
    "Task_3_Hospital",
    "Proportional_Hazards_Diagnostic.png"
  ),
  width = 1200,
  height = 1000
)

plot(ph_test)

dev.off()


# 19. Save statistical results

capture.output(
  str(hospital_data),
  summary(hospital_data),
  colSums(is.na(hospital_data)),
  patient_counts,
  discharge_counts,
  hospital_time_summary,
  summary(km_fit),
  logrank_test,
  logrank_p_value,
  summary(cox_model),
  hazard_ratios,
  ph_test,
  file = file.path(
    output_dir,
    "Task_3_Hospital",
    "Statistical_Results.txt"
  )
)


# 20. Save tables

write.csv(
  as.data.frame(patient_counts),
  file.path(
    output_dir,
    "Task_3_Hospital",
    "Patient_Counts.csv"
  ),
  row.names = FALSE
)

write.csv(
  as.data.frame(discharge_counts),
  file.path(
    output_dir,
    "Task_3_Hospital",
    "Discharge_Counts.csv"
  ),
  row.names = FALSE
)

write.csv(
  as.data.frame(t(hospital_time_summary)),
  file.path(
    output_dir,
    "Task_3_Hospital",
    "Hospital_Time_Summary.csv"
  ),
  row.names = FALSE
)

write.csv(
  hazard_ratios,
  file.path(
    output_dir,
    "Task_3_Hospital",
    "Cox_Hazard_Ratios.csv"
  ),
  row.names = FALSE
)


# 21. Final message

cat("\n====================================\n")
cat("TASK 3 COMPLETED SUCCESSFULLY\n")
cat("====================================\n")

cat(
  "\nOutput folder:",
  normalizePath(
    file.path(output_dir, "Task_3_Hospital"),
    winslash = "/",
    mustWork = FALSE
  ),
  "\n"
)

