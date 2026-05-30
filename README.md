---
title: "Tumor Inflammation Signature (TIS) Analysis Across TCGA Cancer Types"
date: "2026-05-14"
---

## Overview

This project performs a comparative Tumor Inflammation Signature (TIS) analysis across multiple TCGA cancer cohorts using RNA-seq expression data.

The analysis focuses on three cancer types:

- BRCA (Breast Invasive Carcinoma)
- LUAD (Lung Adenocarcinoma)
- PRAD (Prostate Adenocarcinoma)

The Tumor Inflammation Signature (TIS) is an 18-gene expression signature associated with adaptive immune resistance, interferon-gamma signaling, T-cell infiltration, and response to immunotherapy. The analysis was inspired by:

Danaher et al. 2018 
"Pan-cancer adaptive immune resistance as defined by the Tumor Inflammation Signature (TIS): results from The Cancer Genome Atlas (TCGA)."

---

## Objectives

- Process TCGA RNA-seq TPM expression data
- Extract TIS-associated immune genes
- Calculate TIS scores for tumor samples
- Compare inflammatory immune signatures across cancers
- Visualize tumor immune landscapes
- Perform statistical analysis of TIS variation

---

## Tumor Inflammation Signature (TIS)

The TIS score is based on 18 immune-related genes associated with:

- IFN-γ signaling
- T-cell infiltration
- Antigen presentation
- Immune checkpoint activation

### TIS genes

```r
"PSMB10","HLA-DQA1","HLA-DRB1","CMKLR1",
"HLA-E","NKG7","CD8A","CCL5","CXCL9",
"CD27","CXCR6","IDO1","STAT1","TIGIT",
"LAG3","CD274","PDCD1LG2","CD276"

---