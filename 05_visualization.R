## =========================================================
## 05_visualization.R
## =========================================================

# Libraries
library(ggplot2)
library(dplyr)

final_TIS_df <- read.csv("Combined_TIS_scores.csv")

## ---------------------------------------------------------
## BAR PLOT- Median TIS Analysis
## ---------------------------------------------------------

median_TIS <- final_TIS_df %>%
  group_by(Cancer_Type) %>%
  summarise(
    Median_TIS = median(TIS_score)
  )

median_TIS

bar_plot <- ggplot(
  median_TIS,
  aes(
    x = reorder(Cancer_Type, Median_TIS),
    y = Median_TIS,
    fill = Cancer_Type
  )
) +
  geom_bar(
    stat = "identity",
    width = 0.7
  ) +
  theme_bw() +
  labs(
    title = "Median TIS Score by Cancer Type",
    x = "Cancer Type",
    y = "Median TIS"
  )

bar_plot

ggsave("figures/Median_TIS_barplot.png",
       plot = bar_plot,
  width = 8,
  height = 6,
  dpi = 300
)

## ---------------------------------------------------------
## HOT VS COLD CLASSIFICATION
## ---------------------------------------------------------

median_cutoff <- median(final_TIS_df$TIS_score)

final_TIS_df <- final_TIS_df %>%
  mutate(
    Immune_State = ifelse(
      TIS_score >= median_cutoff,
      "Hot",
      "Cold"
    )
  )

table(final_TIS_df$Immune_State)

hot_cold_plot <- ggplot(
  final_TIS_df,
  aes(
    x = Cancer_Type,
    fill = Immune_State
  )
) +
  geom_bar(position = "fill") +
  ylab("Proportion") +
  theme_bw() +
  labs(
    title = "Immune-Hot vs Immune-Cold Tumors"
  )

hot_cold_plot

ggsave("figures/Hot_vs_Cold_plot.png",
  plot = hot_cold_plot,
  width = 8,
  height = 6,
  dpi = 300
)


## ---------------------------------------------------------
## BOXPLOT
## ---------------------------------------------------------

box_plot <- ggplot(final_TIS_df,
       aes(x = Cancer_Type,
           y = TIS_score,
           fill = Cancer_Type)) +
  
  geom_boxplot(alpha = 0.7) +
  
  geom_jitter(
    width = 0.15,
    size = 2,
    alpha = 0.7
  ) +
  
  theme_bw() +
  
  labs(
    title = "TIS Score Across Cancer Types",
    x = "Cancer Type",
    y = "TIS Score"
  )

box_plot

ggsave("figures/TIS_boxplot.png",
  plot = box_plot,
  width = 8,
  height = 6,
  dpi = 300
)

## ---------------------------------------------------------
## VIOLIN PLOT
## ---------------------------------------------------------

violin_plot <- ggplot(final_TIS_df,
       aes(x = Cancer_Type,
           y = TIS_score,
           fill = Cancer_Type)) +
  
  geom_violin(trim = FALSE, alpha = 0.6) +
  
  geom_boxplot(
    width = 0.1,
    fill = "white"
  ) +
  
  theme_classic() +
  
  labs(
    title = "Distribution of TIS Scores",
    y = "TIS Score"
  )

violin_plot

ggsave("figures/violin_plot.png",
  plot = violin_plot,
  width = 8,
  height = 6,
  dpi = 300
)
