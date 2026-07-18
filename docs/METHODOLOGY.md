# Methodology

This document summarizes the core empirical and projection framework. It is intentionally narrower than the working paper and does not reproduce the full data construction, robustness suite, or appendix.

## Stage 1: empirical climate-yield model

For each crop \(c \in \{\text{maize, rice, wheat}\}\), the empirical component is estimated using a fixed-effects panel model:

\[
\log(Y_{it}^{(c)}) =
\beta_1 \mathrm{GDD}_{it}
+ \beta_2 \mathrm{EDD}_{it}
+ \beta_3 \mathrm{PR}_{it}
+ \beta_4 \mathrm{PR}_{it}^{2}
+ \alpha_{s(i)}
+ \lambda_{st}
+ \varepsilon_{it}.
\]

Where:

- \(Y_{it}^{(c)}\) is observed crop yield in tonnes per hectare;
- \(\mathrm{GDD}_{it}\) is irrigation-weighted growing degree days;
- \(\mathrm{EDD}_{it}\) is irrigation-weighted exceedance degree days above 28 degrees Celsius;
- \(\mathrm{PR}_{it}\) is irrigation-weighted seasonal precipitation;
- \(\alpha_{s(i)}\) denotes season-location fixed effects; and
- \(\lambda_{st}\) denotes season-year fixed effects.

The model is estimated separately by crop. Standard errors are clustered at the location level. The squared precipitation term allows a nonlinear rainfall response. Crop-specific temperature thresholds and phenological windows are selected using geographic cross-validation.

The fitted empirical prediction, \(\widehat{y}_{it}^{\mathrm{emp}}\), becomes one component of the second-stage ensemble.

## Stage 2: constrained ensemble

Observed log yields are modeled as a weighted combination of the empirical prediction and three process-based crop-model outputs:

\[
\log(Y_{it}^{(c)}) =
\omega_{\mathrm{emp}}\widehat{y}_{it}^{\mathrm{emp}}
+ \omega_{\mathrm{EPIC}}\log(\widehat{Y}_{it}^{\mathrm{EPIC}})
+ \omega_{\mathrm{pDSSAT}}\log(\widehat{Y}_{it}^{\mathrm{pDSSAT}})
+ \omega_{\mathrm{LPJmL}}\log(\widehat{Y}_{it}^{\mathrm{LPJmL}})
+ u_{it}.
\]

The weights satisfy:

\[
\omega_m \geq 0 \quad \forall m,
\qquad
\sum_m \omega_m = 1.
\]

In matrix form:

\[
\min_{\boldsymbol{\omega}}
(\mathbf{y}-\mathbf{X}\boldsymbol{\omega})^\top
(\mathbf{y}-\mathbf{X}\boldsymbol{\omega})
\quad
\text{subject to }
\boldsymbol{\omega}\geq\mathbf{0},
\ \mathbf{1}^\top\boldsymbol{\omega}=1.
\]

Non-negativity prevents a model from entering as a negatively signed prediction. The sum-to-one restriction keeps the ensemble on the outcome scale and makes the weights interpretable as crop-specific predictive shares. The optimization is performed separately for maize, rice, and wheat.

## Geographic cross-validation

The model uses leave-one-region-out cross-validation:

1. hold out one geographic region;
2. re-estimate the empirical model using the remaining regions;
3. re-estimate the constrained ensemble weights;
4. predict yields in the held-out region; and
5. compare RMSE across the hybrid, empirical-only, and individual process-based models.

This evaluates both out-of-sample predictive accuracy and the geographic stability of the estimated weights.

## Projection framework

Future changes are measured relative to a 2015 baseline. The empirical component is:

\[
\widehat{\delta}_{it}^{\mathrm{emp}} =
\widehat{\beta}_1\Delta\mathrm{GDD}_{it}
+ \widehat{\beta}_2\Delta\mathrm{EDD}_{it}
+ \widehat{\beta}_3\Delta\mathrm{PR}_{it}
+ \widehat{\beta}_4\Delta\mathrm{PR}_{it}^{2}.
\]

For process-based model \(m\):

\[
\widehat{\delta}_{it}^{m} =
\log(\widehat{Y}_{it,\mathrm{future}}^{m})
- \log(\widehat{Y}_{i,2015}^{m}).
\]

The hybrid projection is:

\[
\widehat{\delta}_{it}^{\mathrm{hybrid}} =
\omega_{\mathrm{emp}}\widehat{\delta}_{it}^{\mathrm{emp}}
+ \omega_{\mathrm{EPIC}}\widehat{\delta}_{it}^{\mathrm{EPIC}}
+ \omega_{\mathrm{pDSSAT}}\widehat{\delta}_{it}^{\mathrm{pDSSAT}}
+ \omega_{\mathrm{LPJmL}}\widehat{\delta}_{it}^{\mathrm{LPJmL}}.
\]

The framework is applied to SSP1-2.6 and SSP3-7.0 projections through 2100. Scenario-specific model availability is handled transparently by renormalizing the available weights to sum to one.

## Interpretation

The empirical weight measures predictive content in observed yields that is not captured by the process-based components. It may reflect historical farmer adaptation, process-model misspecification, fixed-effect predictive structure, or other differences between observed and simulated yields. It should not be interpreted as a pure structural estimate of adaptation.

## Public-release boundary

This document reports the core specifications but intentionally excludes:

- dataset-specific cleaning and harmonization rules;
- full variable-construction algorithms;
- unpublished identification and sensitivity analyses;
- the complete cross-validation implementation;
- full-resolution projections; and
- manuscript appendices.

Those materials remain part of the active working-paper archive.
