## =========================================================
## 03_variability_analysis.R
## =========================================================

# Libraries
library(dplyr)

## TIS VARIABILITY ANALYSIS
## =========================================================

TIS_variability <- final_TIS_df %>%
  
  group_by(Cancer_Type) %>%
  
  summarise(
    
    Sample_Count = n(),
    
    Mean_TIS = mean(TIS_score),
    
    Median_TIS = median(TIS_score),
    
    SD_TIS = sd(TIS_score),
    
    Variance_TIS = var(TIS_score),
    
    IQR_TIS = IQR(TIS_score),
    
    Min_TIS = min(TIS_score),
    
    Max_TIS = max(TIS_score)
  )

## View results
TIS_variability
