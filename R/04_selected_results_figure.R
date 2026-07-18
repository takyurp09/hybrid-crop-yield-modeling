library(data.table)
library(ggplot2)

d <- fread("data/selected/preliminary_ssp370_end_of_century.csv")
long <- melt(
  d,
  id.vars = "crop",
  variable.name = "model",
  value.name = "yield_change"
)
long[, model := factor(
  model,
  levels = c("climate_only", "hybrid"),
  labels = c("Climate-only", "Hybrid")
)]
long[, crop := factor(crop, levels = c("Maize", "Rice", "Wheat"))]

p <- ggplot(long, aes(crop, yield_change, fill = model)) +
  geom_hline(yintercept = 0, color = "grey45", linewidth = 0.35) +
  geom_col(position = position_dodge(width = 0.72), width = 0.62) +
  geom_text(
    aes(
      y = yield_change + 0.65,
      label = sprintf("%.1f%%", yield_change)
    ),
    position = position_dodge(width = 0.72),
    vjust = 0.5,
    color = "white",
    fontface = "bold",
    size = 4
  ) +
  scale_fill_manual(
    values = c("Climate-only" = "#7F8C8D", "Hybrid" = "#147D92")
  ) +
  scale_y_continuous(limits = c(-16, 1), breaks = seq(-15, 0, 5)) +
  labs(
    title = "Preliminary End-of-Century Yield Changes under SSP3-7.0",
    subtitle = "Global median change relative to 2015; 2090-2100 average",
    x = NULL,
    y = "Yield change (%)",
    fill = "Model"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 15),
    plot.subtitle = element_text(color = "grey35"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    legend.position = "top"
  )

ggsave(
  "docs/figures/end_of_century_ssp370.png",
  p,
  width = 8,
  height = 4.7,
  dpi = 220,
  bg = "white"
)
