# Hybrid Modeling for Improved Crop Yield Estimation

[![Status: Working Paper](https://img.shields.io/badge/status-working%20paper-1f6f8b)](#project-status)
[![R](https://img.shields.io/badge/R-analysis-276DC3?logo=r)](R/)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

**Muhammad Taky Tahmid, James Rising, and Mark Cane**

This repository is the public research companion to:

> Tahmid, M. T., Rising, J., and Cane, M. (2026). *Hybrid Modeling for Improved Crop Yield Estimation*. Working paper in preparation.

The project asks whether empirical and process-based crop models can be combined to produce climate-risk estimates that are both anchored in observed yields and informed by crop physiology. We estimate crop-specific constrained ensembles for maize, rice, and wheat, evaluate them using geographic cross-validation, and apply the fitted models to future climate and crop-model projections.

## Why combine modeling traditions?

| Empirical yield models | Process-based crop models |
|---|---|
| Recover relationships observed in realized farm outcomes | Represent crop physiology and agronomic mechanisms |
| Reflect historical behavioral responses and adaptation | Can simulate conditions outside the historical climate range |
| May extrapolate poorly under unprecedented warming | Often hold management fixed and may understate extreme-heat damages |

The hybrid framework uses the predictive information in both approaches rather than treating either as universally superior.

## Study design

- **Crops:** maize, rice, and wheat
- **Historical calibration:** matched subnational yield, ERA5 climate, and ISIMIP3a crop-model outputs
- **Empirical climate variables:** growing degree days, exceedance degree days, precipitation, and precipitation squared
- **Process-based models:** EPIC, pDSSAT, and LPJmL
- **Validation:** leave-one-region-out cross-validation
- **Projection period:** 2015-2100
- **Scenarios:** SSP1-2.6 and SSP3-7.0
- **Climate-model ensemble:** five GCMs where all required inputs are available

See [Methodology](docs/METHODOLOGY.md) for the econometric specifications, ensemble constraints, validation design, and projection equations.

## Selected preliminary results

> **Working-paper notice:** The figures below are selected preliminary results from an active manuscript. Values, labels, and specifications may change during revision. Please do not treat them as final published estimates.

### 1. The data assign different weights across crops

The constrained ensemble assigns substantial weight to the empirical component for rice and maize, while wheat receives more weight from the process-based models. The weights are non-negative and sum to one within each crop.

![Constrained model weights by crop](docs/figures/constrained_weights_by_crop.png)

### 2. End-of-century losses differ across modeling approaches

Under SSP3-7.0, the preliminary hybrid estimates imply global median end-of-century yield changes of approximately **-6.7% for maize, -11.0% for rice, and -3.1% for wheat**, relative to 2015. The hybrid estimates are less negative than the climate-only projections for all three crops in this scenario.

![Preliminary end-of-century yield changes](docs/figures/end_of_century_ssp370.png)

### 3. Projected losses develop gradually but vary widely across locations

Solid lines show the climate-only model and dashed lines show the hybrid model. Shaded bands summarize the interquartile range across spatial units.

![Yield trajectories under SSP3-7.0](docs/figures/yield_trajectories_ssp370.png)

### 4. Climate-model uncertainty remains important

The ensemble mean masks meaningful variation across GCMs, particularly for rice. The displayed band is a selected uncertainty diagnostic and does not represent the full CMIP6 distribution.

![GCM uncertainty under SSP3-7.0](docs/figures/gcm_uncertainty_ssp370.png)

## Public demonstration

The included R workflow uses synthetic data to demonstrate the model-combination logic without releasing raw, licensed, or large research datasets.

```r
install.packages(c("data.table", "ggplot2", "nnls"))
source("run_demo.R")
```

The demo:

1. creates a synthetic panel for maize, rice, and wheat;
2. estimates non-negative crop-specific ensemble weights;
3. normalizes the weights to sum to one; and
4. generates illustrative scenario projections.

The demo is designed for code review and **does not reproduce the numerical results shown above**.

## Repository structure

```text
R/
  01_generate_sample_data.R    Synthetic public demonstration data
  02_fit_hybrid_model.R        Constrained crop-specific ensembles
  03_project_yield_changes.R   Illustrative scenario projections
  04_selected_results_figure.R Selected preliminary result figure
data/
  sample/                      Synthetic demonstration inputs
  selected/                    Small selected working-paper result extract
docs/
  METHODOLOGY.md               Econometric and projection specifications
  figures/                     Selected preliminary figures
output/
  figures/                     Outputs from the public demonstration
  tables/                      Demonstration weights and summaries
run_demo.R                     Runs the complete synthetic example
```

## Data and code availability

The full analysis uses large public and licensed datasets that are not redistributed here:

- subnational crop-yield observations;
- ERA5 historical climate data;
- ISIMIP3a historical process-based crop simulations;
- ISIMIP3b future crop-model projections;
- crop calendars and harvested-area weights; and
- administrative boundary files.

The following remain private while the paper is in preparation:

- raw and harmonized research data;
- the complete production pipeline;
- unpublished appendix and robustness code;
- intermediate model objects; and
- full-resolution projection outputs.

This selective release allows reviewers to assess the research question, econometric structure, core model-combination logic, and representative outputs without prematurely releasing the full replication package. Additional code and documentation will be released as the manuscript progresses.

## Citation

Please cite the working paper rather than the repository:

```text
Tahmid, M. T., Rising, J., and Cane, M. (2026).
Hybrid Modeling for Improved Crop Yield Estimation.
Working paper in preparation.
```

## Contact

Muhammad Taky Tahmid  
University of Delaware  
[tahmid@udel.edu](mailto:tahmid@udel.edu)

## License

Repository code is released under the [MIT License](LICENSE). External datasets remain subject to their providers' terms.
