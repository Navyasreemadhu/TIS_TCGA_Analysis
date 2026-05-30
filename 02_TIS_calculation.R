## =========================================================
## 02_TIS_calculation.R
## =========================================================

# Libraries
library(dplyr)

## TIS GENES
## =========================================================

tis_genes <- c(
  "PSMB10","HLA-DQA1","HLA-DRB1","CMKLR1",
  "HLA-E","NKG7","CD8A","CCL5","CXCL9",
  "CD27","CXCR6","IDO1","STAT1","TIGIT",
  "LAG3","CD274","PDCD1LG2","CD276"
)

## FUNCTION TO CALCULATE TIS SCORE
## =========================================================

calculate_TIS <- function(cancer_type) {
  merged_data <- clean_TCGA_data(cancer_type)
  
  ## -------------------------------------------------------
  ## STEP 4: LOG2 TRANSFORMATION
  ## -------------------------------------------------------
  
  merged_data_log <- merged_data %>%
    mutate(across(
      starts_with("sample_"),
      ~ log2(. + 1)
    ))
  
  ## -------------------------------------------------------
  ## STEP 5: EXTRACT TIS GENES
  ## -------------------------------------------------------
  
  tis_data <- merged_data_log %>%
    filter(gene_name %in% tis_genes)
  
  ## Check missing genes
  missing_genes <- setdiff(tis_genes, tis_data$gene_name)
  
  if(length(missing_genes) > 0) {
    cat("Missing genes:", missing_genes, "\n")
  }
  
  ## Remove duplicates
  tis_data <- tis_data %>%
    group_by(gene_name) %>%
    summarise(
      across(starts_with("sample_"), mean),
      .groups = "drop"
    )
  
  ## -------------------------------------------------------
  ## STEP 6: COMPUTE TIS SCORE
  ## -------------------------------------------------------
  
  tis_score <- colMeans(
    tis_data %>%
      select(starts_with("sample_"))
  )
  
  ## -------------------------------------------------------
  ## STEP 7: Z-SCORE NORMALIZATION
  ## -------------------------------------------------------
  
  tis_scaled <- tis_data %>%
    mutate(across(
      starts_with("sample_"),
      scale
    ))
  
  tis_Z_score <- colMeans(
    tis_scaled %>%
      select(starts_with("sample_"))
  )
  
  ## -------------------------------------------------------
  ## STEP 8: FINAL DATAFRAME
  ## -------------------------------------------------------
  
  result_df <- data.frame(
    sample = names(tis_score),
    TIS_score = as.numeric(tis_score),
    TIS_Zscore = as.numeric(tis_Z_score),
    Cancer_Type = cancer_type
  )
  
  return(result_df)
}


## RUN FOR MULTIPLE CANCER TYPES
## =========================================================

cancer_types <- c("BRCA", "LUAD", "PRAD")

all_results <- lapply(cancer_types, calculate_TIS)

final_TIS_df <- bind_rows(all_results)

## View results
head(final_TIS_df)

## Save results
write.csv(
  final_TIS_df,
  "Combined_TIS_scores.csv",
  row.names = FALSE
)