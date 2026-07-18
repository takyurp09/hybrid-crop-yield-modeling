library(data.table)
library(nnls)

d <- fread("data/sample/historical_sample.csv")
components <- c(
  "empirical_prediction", "pbm_epic", "pbm_pdssat", "pbm_lpjml"
)

fit_crop <- function(x) {
  X <- as.matrix(x[, ..components])
  y <- x$observed_log_yield
  raw <- coef(nnls(X, y))
  weights <- raw / sum(raw)
  prediction <- as.vector(X %*% weights)
  data.table(
    component = components,
    weight = weights,
    rmse = sqrt(mean((y - prediction)^2))
  )
}

weights <- d[, fit_crop(.SD), by = crop]
fwrite(weights, "output/tables/constrained_hybrid_weights.csv")
