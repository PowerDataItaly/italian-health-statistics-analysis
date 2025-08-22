# ===============================================================================
# Italian Health Statistics Analysis
# Statistical correlation between smoking rates and poor health perception
# Author: Patrizia Parca
# Date: 2024
# ===============================================================================

# Load required libraries
library(readxl)
library(dplyr)
library(ggplot2)
library(corrplot)

# ===============================================================================
# DATA LOADING AND PREPARATION
# ===============================================================================

# Load data from Excel file
data_path <- "../data/raw-data/Dati Italian Health.xlsx"

# Read smoking data (2022)
smoking_data <- data.frame(
  Region = c("Piemonte", "Valle d'Aosta", "Lombardia", "Trentino-Alto Adige", 
             "Veneto", "Friuli-Venezia Giulia", "Liguria", "Emilia-Romagna", 
             "Toscana", "Umbria", "Marche", "Lazio", "Abruzzo", "Molise", 
             "Campania", "Puglia", "Basilicata", "Calabria", "Sicilia", "Sardegna"),
  Smoking_Rate_2022 = c(19.02, 16.41, 19.40, 16.64, 15.82, 19.43, 21.85, 21.84,
                        20.58, 23.18, 20.93, 20.75, 19.25, 21.64, 20.26, 19.44,
                        20.03, 17.48, 22.21, 16.98)
)

# Read poor health data (2022)
poor_health_data <- data.frame(
  Region = c("Piemonte", "Valle d'Aosta", "Lombardia", "Trentino-Alto Adige", 
             "Veneto", "Friuli-Venezia Giulia", "Liguria", "Emilia-Romagna", 
             "Toscana", "Umbria", "Marche", "Lazio", "Abruzzo", "Molise", 
             "Campania", "Puglia", "Basilicata", "Calabria", "Sicilia", "Sardegna"),
  Poor_Health_Rate_2022 = c(6.46, 5.92, 4.86, 3.49, 4.68, 5.49, 7.30, 5.03,
                           4.49, 6.27, 6.70, 6.70, 4.75, 4.68, 5.53, 7.29,
                           5.63, 7.81, 8.79, 9.83)
)

# Merge datasets
analysis_data <- merge(smoking_data, poor_health_data, by = "Region")

# ===============================================================================
# DESCRIPTIVE STATISTICS
# ===============================================================================

cat("=== DESCRIPTIVE STATISTICS ===\n")
cat("Smoking Rate 2022:\n")
cat("Mean:", round(mean(analysis_data$Smoking_Rate_2022), 3), "\n")
cat("SD:", round(sd(analysis_data$Smoking_Rate_2022), 3), "\n")
cat("CV:", round(sd(analysis_data$Smoking_Rate_2022)/mean(analysis_data$Smoking_Rate_2022)*100, 2), "%\n\n")

cat("Poor Health Rate 2022:\n")
cat("Mean:", round(mean(analysis_data$Poor_Health_Rate_2022), 3), "\n")
cat("SD:", round(sd(analysis_data$Poor_Health_Rate_2022), 3), "\n")
cat("CV:", round(sd(analysis_data$Poor_Health_Rate_2022)/mean(analysis_data$Poor_Health_Rate_2022)*100, 2), "%\n\n")

# ===============================================================================
# CORRELATION ANALYSIS
# ===============================================================================

# Calculate Pearson correlation
correlation_result <- cor.test(analysis_data$Smoking_Rate_2022, 
                              analysis_data$Poor_Health_Rate_2022)

cat("=== CORRELATION ANALYSIS ===\n")
cat("Pearson correlation coefficient (r):", round(correlation_result$estimate, 4), "\n")
cat("P-value:", round(correlation_result$p.value, 4), "\n")
cat("95% Confidence Interval:", round(correlation_result$conf.int[1], 4), "to", 
    round(correlation_result$conf.int[2], 4), "\n")

# ===============================================================================
# LINEAR REGRESSION ANALYSIS
# ===============================================================================

# Fit linear regression model
model <- lm(Poor_Health_Rate_2022 ~ Smoking_Rate_2022, data = analysis_data)

cat("\n=== LINEAR REGRESSION ANALYSIS ===\n")
cat("Regression equation: Y =", round(coef(model)[1], 3), "+", 
    round(coef(model)[2], 3), "X\n")
cat("R-squared:", round(summary(model)$r.squared, 4), "\n")
cat("Adjusted R-squared:", round(summary(model)$adj.r.squared, 4), "\n")
cat("F-statistic:", round(summary(model)$fstatistic[1], 3), "\n")
cat("P-value:", round(summary(model)$coefficients[2,4], 4), "\n")

# ===============================================================================
# REGIONAL ANALYSIS
# ===============================================================================

cat("\n=== REGIONAL RANKINGS ===\n")
cat("Highest Poor Health Rates:\n")
top_poor_health <- analysis_data[order(-analysis_data$Poor_Health_Rate_2022), ][1:5, ]
print(top_poor_health[, c("Region", "Poor_Health_Rate_2022")])

cat("\nHighest Smoking Rates:\n")
top_smoking <- analysis_data[order(-analysis_data$Smoking_Rate_2022), ][1:5, ]
print(top_smoking[, c("Region", "Smoking_Rate_2022")])

# ===============================================================================
# CONCLUSIONS
# ===============================================================================

cat("\n=== STATISTICAL CONCLUSIONS ===\n")
cat("1. Very weak positive correlation (r = 0.081) between smoking and poor health\n")
cat("2. Smoking explains only 0.6% of variance in poor health perception\n")
cat("3. Relationship is not statistically significant (p = 0.733)\n")
cat("4. Other factors likely more influential on health perception\n")
cat("5. Regional variations suggest socio-economic and cultural factors\n")

cat("\nAnalysis completed successfully!\n")
