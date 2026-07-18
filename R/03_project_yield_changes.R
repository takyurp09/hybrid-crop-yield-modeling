library(data.table)
library(ggplot2)

weights <- fread("output/tables/constrained_hybrid_weights.csv")
years <- 2015:2100
scenarios <- c("SSP1-2.6", "SSP3-7.0")
crops <- c("maize", "rice", "wheat")

projection <- CJ(crop = crops, scenario = scenarios, year = years)
projection[, warming := fifelse(
  scenario == "SSP1-2.6",
  1.8 * (year - 2015) / 85,
  4.0 * (year - 2015) / 85
)]
projection[, empirical_change := -warming * fifelse(
  crop == "rice", 3.5, fifelse(crop == "maize", 2.7, 1.6)
)]
projection[, process_change := -warming * fifelse(
  crop == "rice", 1.8, fifelse(crop == "maize", 1.5, 1.2)
)]

emp_weight <- weights[component == "empirical_prediction", .(crop, weight)]
projection <- merge(projection, emp_weight, by = "crop")
projection[, hybrid_change :=
    weight * empirical_change + (1 - weight) * process_change]

summary <- projection[year == 2100, .(
  empirical_change,
  process_change,
  hybrid_change
), by = .(crop, scenario)]
fwrite(summary, "output/tables/illustrative_2100_projection.csv")

p <- ggplot(
  projection,
  aes(year, hybrid_change, color = crop)
) +
  geom_hline(yintercept = 0, color = "grey70") +
  geom_line(linewidth = 0.9) +
  facet_wrap(~scenario) +
  labs(
    title = "Illustrative Hybrid Yield Projections",
    subtitle = "Synthetic demonstration; not results from the working paper",
    x = NULL,
    y = "Yield change relative to 2015 (%)",
    color = "Crop"
  ) +
  theme_minimal(base_size = 11)

ggsave(
  "output/figures/illustrative_hybrid_projections.png",
  p,
  width = 8,
  height = 4.5,
  dpi = 180
)
