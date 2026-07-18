library(data.table)

set.seed(2026)
crops <- c("maize", "rice", "wheat")
regions <- sprintf("region_%02d", 1:24)
years <- 1990:2020

d <- CJ(crop = crops, region = regions, year = years)
d[, region_effect := rnorm(.N, sd = 0.12), by = region]
d[, gdd := rnorm(.N, mean = 1500 + 5 * (year - 1990), sd = 180)]
d[, edd := pmax(0, rnorm(.N, mean = 30 + 0.7 * (year - 1990), sd = 12))]
d[, precip := rnorm(.N, mean = 700, sd = 130)]
d[, empirical_prediction :=
    2.2 + region_effect + 0.00025 * gdd - 0.0045 * edd +
    0.00012 * precip]
d[, pbm_epic := empirical_prediction + rnorm(.N, sd = 0.18) +
    fifelse(crop == "rice", 0.10, 0)]
d[, pbm_pdssat := empirical_prediction + rnorm(.N, sd = 0.15) +
    fifelse(crop == "maize", -0.08, 0)]
d[, pbm_lpjml := empirical_prediction + rnorm(.N, sd = 0.13) +
    fifelse(crop == "wheat", 0.04, 0)]

true_weights <- data.table(
  crop = crops,
  empirical_prediction = c(0.66, 0.79, 0.22),
  pbm_epic = c(0.12, 0.08, 0.28),
  pbm_pdssat = c(0.10, 0.05, 0.20),
  pbm_lpjml = c(0.12, 0.08, 0.30)
)
d <- merge(d, true_weights, by = "crop", suffixes = c("", "_weight"))
d[, observed_log_yield :=
    empirical_prediction * empirical_prediction_weight +
    pbm_epic * pbm_epic_weight +
    pbm_pdssat * pbm_pdssat_weight +
    pbm_lpjml * pbm_lpjml_weight +
    rnorm(.N, sd = 0.06)]

keep <- c(
  "crop", "region", "year", "gdd", "edd", "precip",
  "observed_log_yield", "empirical_prediction",
  "pbm_epic", "pbm_pdssat", "pbm_lpjml"
)
fwrite(d[, ..keep], "data/sample/historical_sample.csv")
