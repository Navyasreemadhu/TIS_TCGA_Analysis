## =========================================================
## 04_statistical_analysis.R
## =========================================================


## ANOVA
## =========================================================

anova_result <- aov(
  TIS_score ~ Cancer_Type,
  data = final_TIS_df
)

summary(anova_result)


## TUKEY Post-hoc ANALYSIS
## =========================================================

TukeyHSD(anova_result)
