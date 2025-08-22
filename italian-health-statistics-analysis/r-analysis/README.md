# 🔬 R Statistical Analysis

**Advanced statistical correlation analysis between smoking rates and poor health perception across Italian regions**

## 📊 Analysis Overview

This section contains the complete statistical analysis performed in R to investigate the relationship between smoking rates and self-reported poor health across 20 Italian regions in 2022.

## 📁 Files Structure
r-analysis/
├── scripts/
│   └── health_correlation_analysis.R    # Main R analysis script
├── outputs/
│   ├── correlation_results.txt          # Detailed statistical results
│   ├── regression_summary.txt           # Linear regression analysis
│   └── italian_health_analysis_report.pdf # Original academic report
└── README.md                            # This file
## 🎯 Research Questions

1. **Primary**: What is the correlation between smoking rates and poor health perception?
2. **Secondary**: Can smoking rates predict poor health outcomes at regional level?
3. **Exploratory**: Which regions show highest/lowest health performance?

## 📈 Key Statistical Methods

### **Descriptive Statistics**
- Mean, Standard Deviation, Coefficient of Variation
- Regional rankings and distributions
- Data quality assessment

### **Correlation Analysis**
- **Bravais-Pearson correlation coefficient**
- Significance testing (p-value)
- 95% Confidence intervals

### **Linear Regression**
- **Least squares method**
- R-squared calculation
- Residual analysis
- Model validation

### **Regional Comparison**
- Cross-sectional analysis
- Outlier identification
- Performance rankings

## 🔍 Key Findings

| Statistic | Value | Interpretation |
|-----------|-------|----------------|
| **Correlation (r)** | 0.081 | Very weak positive correlation |
| **R-squared** | 0.006 | Only 0.6% variance explained |
| **P-value** | 0.733 | Not statistically significant |
| **Sample Size** | 20 | All Italian regions |

### **Regression Equation**
Poor Health Rate = 4.89 + 0.061 × Smoking Rate
## 🗺️ Regional Insights

### **Highest Poor Health Rates**
1. **Sardegna**: 9.83%
2. **Sicilia**: 8.79%
3. **Calabria**: 7.81%

### **Highest Smoking Rates**
1. **Umbria**: 23.18%
2. **Emilia-Romagna**: 21.84%
3. **Liguria**: 21.85%

### **Key Observation**
The regions with highest poor health do **NOT** match regions with highest smoking rates, confirming the weak correlation.

## 💡 Statistical Conclusions

### **Primary Finding**
- **Smoking rates are NOT predictive** of poor health perception at regional level
- **Correlation is negligible** (r = 0.081) and not significant (p = 0.733)

### **Implications**
- **Other factors** (socio-economic, cultural, healthcare access) likely more influential
- **Regional variations** suggest complex multifactorial determinants
- **Public health policies** should consider broader determinants beyond smoking

### **Methodological Strengths**
- **Complete regional coverage** (all 20 regions)
- **Rigorous statistical methods** (Pearson correlation, linear regression)
- **Proper significance testing** and confidence intervals
- **Comprehensive descriptive analysis**

## 🚀 How to Run the Analysis

### **Prerequisites**
```r
# Required R packages
install.packages(c("readxl", "dplyr", "ggplot2", "corrplot"))
Execution
# Set working directory to r-analysis/scripts/
setwd("r-analysis/scripts/")

# Run the complete analysis
source("health_correlation_analysis.R")
Expected Output

Console output with all statistical results
Numerical summaries and correlation matrices
Regional rankings and comparisons

📊 Integration with Power BI
The statistical results from this R analysis are integrated into the Power BI dashboard:

Correlation coefficient (0.081) displayed as KPI card
R-squared value (0.6%) shown in statistical summary
P-value (0.733) indicating non-significance
Scatter plot visualization confirms weak correlation visually

🎓 Academic Rigor
This analysis follows academic statistical standards:

✅ Proper hypothesis testing
✅ Assumption checking
✅ Effect size reporting
✅ Confidence intervals
✅ Multiple analytical approaches
✅ Clear interpretation of results

📚 References

Pearson, K. (1896). Mathematical contributions to the theory of evolution
Cohen, J. (1988). Statistical power analysis for the behavioral sciences
R Core Team (2024). R: A language and environment for statistical computing


Analysis Author: Patrizia Parca
Analysis Date: August 2024
Statistical Software: R version 4.x
Methodology: Pearson correlation and linear regression analysis
