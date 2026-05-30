## =======================================================
## 01_data_cleaning.R
## =======================================================


## Load Libraries

library(dplyr)
library(readr)
library(purrr)
library(ggplot2)

## Set Working Directory
setwd("/Users/navyasreem/Desktop/Projects/TIS_project")

## Working on three different cancer types
cancer_types <- c("BRCA", "LUAD", "PRAD")


## FUNCTION TO CLEAN FILES
## =========================================================

clean_TCGA_data <- function(cancer_type) {
  cat("\nProcessing:", cancer_type, "\n")
  
  # Get all TSV files
  files <- list.files(
    path = cancer_type,
    pattern = "\\.tsv$",
    recursive = TRUE,
    full.names = TRUE
  )
  
  ## -------------------------------------------------------
  ## STEP 1: READ AND CLEAN FILES
  ## -------------------------------------------------------
  
  clean_file <- function(file) {
    df <- read.delim(
      file,
      header = TRUE,
      comment.char = "#"
    )
    
    df_clean <- df %>%
      filter(!grepl("^N_", gene_id)) %>%
      filter(!is.na(gene_id)) %>%
      select(gene_id, gene_name, tpm_unstranded)
    return(df_clean)
  }
  
  cleaned_list <- lapply(files, clean_file)
  
  ## -------------------------------------------------------
  ## STEP 2: RENAME SAMPLE COLUMNS
  ## -------------------------------------------------------
  
  cleaned_list_named <- lapply(seq_along(cleaned_list), function(i) {
    df <- cleaned_list[[i]]
    colnames(df)[colnames(df) == "tpm_unstranded"] <-
      paste0("sample_", i)
    return(df)
  })
  
  ## -------------------------------------------------------
  ## STEP 3: MERGE ALL SAMPLES
  ## -------------------------------------------------------
  
  merged_data <- reduce(
    cleaned_list_named,
    full_join,
    by = c("gene_id", "gene_name")
  )
  
  merged_data[is.na(merged_data)] <- 0
  
  return(merged_data)
}

BRCA_merged_data <- clean_TCGA_data("BRCA")
LUAD_merged_data <- clean_TCGA_data("LUAD")
PRAD_merged_data <- clean_TCGA_data("PRAD")
