required <- c("data.table", "ggplot2", "nnls")
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) {
  stop("Install required packages first: ", paste(missing, collapse = ", "))
}

dir.create("data/sample", recursive = TRUE, showWarnings = FALSE)
dir.create("output/tables", recursive = TRUE, showWarnings = FALSE)
dir.create("output/figures", recursive = TRUE, showWarnings = FALSE)

source("R/01_generate_sample_data.R")
source("R/02_fit_hybrid_model.R")
source("R/03_project_yield_changes.R")

message("Demo complete. See output/tables and output/figures.")
