# Time Series Forecasting and Panel Data Analysis in R

An R and R Markdown project exploring seasonal forecasting, time-series decomposition, and fixed-effects panel-data modelling. The analyses use the classic monthly `AirPassengers` series, Australian retail turnover data, and a simulated company panel.

**Author:** Stephen Austine
**Language:** R
**Formats:** R Markdown (`.Rmd`), HTML, and PDF

> The reports combine code, visualizations, and written interpretation. The project is intended as a practical, reproducible starting point for exploring these methods; model results depend on the data, model specification, and software versions used.

## Table of contents

- [Project overview](#project-overview)
- [At a glance](#at-a-glance)
- [Analysis 1: AirPassengers forecasting](#analysis-1-airpassengers-forecasting)
- [Analysis 2: STL decomposition](#analysis-2-stl-decomposition)
- [Analysis 3: Fixed-effects panel model](#analysis-3-fixed-effects-panel-model)
- [Figures](#figures)
- [Repository contents](#repository-contents)
- [Data](#data)
- [Requirements](#requirements)
- [Installation](#installation)
- [Run the reports](#run-the-reports)
- [Reproducibility and interpretation](#reproducibility-and-interpretation)
- [Known limitations](#known-limitations)
- [Possible extensions](#possible-extensions)
- [Author](#author)
- [License and reuse](#license-and-reuse)

## Project overview

This repository brings together three related but distinct analyses:

1. **Seasonal ARIMA forecasting:** a Box–Jenkins workflow for monthly international airline passengers, including transformations, differencing, model selection, residual diagnostics, and forecast comparisons.
2. **STL decomposition:** an exploration of trend, seasonal variation, and remainder in Australian retail turnover for cafes, restaurants, and catering services in Victoria.
3. **Panel-data modelling:** a simulated dataset of companies observed over multiple years, used to demonstrate a within (fixed-effects) regression with `plm`.

The analyses are in separate R Markdown notebooks, so they can be read and run independently. They do not form one combined model or share a single input dataset.

## At a glance

| Analysis | Input data | Main method | Notebook |
|---|---|---|---|
| Airline passenger forecasting | `AirPassengers`, included with R | Log transformation, differencing, seasonal ARIMA, ETS comparison | [`notebooks/ARIMA_Modeling_AirPassengers.Rmd`](notebooks/ARIMA_Modeling_AirPassengers.Rmd) |
| Retail turnover decomposition | `aus_retail`, supplied by `fpp3` | Seasonal plots and robust STL decomposition | [`notebooks/Time_Series_Decomposition_STL.Rmd`](notebooks/Time_Series_Decomposition_STL.Rmd) |
| Company panel regression | Simulated in the notebook | Within / fixed-effects panel regression | [`notebooks/Panel_Data_Stock_Returns_Fixed_Effects.Rmd`](notebooks/Panel_Data_Stock_Returns_Fixed_Effects.Rmd) |

## Analysis 1: AirPassengers forecasting

The first report studies the built-in monthly `AirPassengers` time series, which records international airline passengers from 1949 to 1960. It follows a practical Box–Jenkins sequence:

1. Plot the original series and inspect its trend, seasonality, and changing variance.
2. Apply a logarithm to reduce the increase in seasonal amplitude as the series grows.
3. Apply a first difference and a seasonal difference at lag 12 to address the trend and annual seasonal pattern.
4. Inspect the ACF and PACF of the differenced series to guide candidate model choices.
5. Fit candidate seasonal ARIMA specifications and compare them with `auto.arima` using information criteria.
6. Check the selected model's residual plots, residual ACF, and Ljung–Box test.
7. Forecast a 12-month horizon and compare ARIMA and ETS predictions using a held-out period.

The report's selected full-series specification is **ARIMA(0,1,1)(0,1,1)[12]** on the log-transformed data. The report presents a Ljung–Box p-value around 0.34 at 24 lags and compares forecast accuracy on a final 12-month test window. These are results reported for this particular dataset and modelling setup—not guarantees of future forecast performance.

The forecast calculations are made on the logarithmic scale. When interpreting predictions in passenger units, exponentiate the log-scale forecast values. Forecast intervals also need to be transformed consistently if reporting them on the original scale.

**Notebook:** [`notebooks/ARIMA_Modeling_AirPassengers.Rmd`](notebooks/ARIMA_Modeling_AirPassengers.Rmd)

## Analysis 2: STL decomposition

The second report uses `aus_retail` from the `fpp3` package. It selects the monthly turnover series for **Cafes, restaurants and catering services** in **Victoria**, from **1982 Q4 through 2018 Q4**.

The notebook:

- Plots the turnover series to examine long-run movement and recurring seasonal patterns.
- Uses a seasonal plot to compare variation across years and discuss whether seasonal amplitude appears to grow with the series.
- Fits an STL model with a periodic seasonal component and robust fitting:

  ```r
  model(STL(Turnover ~ season(window = "periodic"), robust = TRUE))
  ```

- Plots the resulting trend, seasonal, and remainder components.

STL is a decomposition method: it separates the observed series into components to support interpretation. The notebook does not produce a forecasting evaluation for this retail series. Its comments about trends, seasonal peaks, or historical slowdowns are descriptive observations from the selected data and should not be read as causal conclusions.

**Notebook:** [`notebooks/Time_Series_Decomposition_STL.Rmd`](notebooks/Time_Series_Decomposition_STL.Rmd)

## Analysis 3: Fixed-effects panel model

The third notebook creates a synthetic panel with **50 companies** observed across **10 years (2010–2019)**. It generates an interest rate, market capitalization, a company-specific effect, and a simulated stock-return outcome. A fixed-effects model is then intended to estimate how the time-varying predictors relate to returns while controlling for stable company-level differences.

The model formula shown in the notebook is:

```r
stock_return ~ interest_rate + market_cap
```

The within estimator focuses on changes within a company over time. Consequently, stable firm attributes are absorbed by the fixed effects rather than estimated as separate coefficients. This is a demonstration using generated data, not evidence about real companies, financial markets, or investment performance.

**Notebook:** [`notebooks/Panel_Data_Stock_Returns_Fixed_Effects.Rmd`](notebooks/Panel_Data_Stock_Returns_Fixed_Effects.Rmd)

> **Before running this notebook:** the data frame is created as `panel_data`, while the model call currently names `stocks`. Change `data = stocks` to `data = panel_data` in the model call to use the generated data frame.

## Figures

The `images/` directory contains figures associated with the AirPassengers analysis:

### Series transformations

| Figure | What it shows |
|---|---|
| [`airpassengers_time_series.png`](images/airpassengers_time_series.png) | Original monthly passenger counts, with an upward trend and seasonal variation. |
| [`log_transformed_airpassengers.png`](images/log_transformed_airpassengers.png) | The passenger series after a logarithmic transformation. |
| [`first_differenced_log_series.png`](images/first_differenced_log_series.png) | First differences of the log series. |
| [`first_and_seasonal_differenced_log_series.png`](images/first_and_seasonal_differenced_log_series.png) | First and lag-12 seasonal differences of the log series. |

### Model identification and forecasts

| Figure | What it shows |
|---|---|
| [`acf_pacf_differenced_series.png`](images/acf_pacf_differenced_series.png) | ACF and PACF plots used to inspect the differenced series. |
| [`residual_diagnostics_best_model.png`](images/residual_diagnostics_best_model.png) | Residual diagnostics for the selected seasonal ARIMA model. |
| [`arima_vs_ets_12_month_forecast.png`](images/arima_vs_ets_12_month_forecast.png) | A 12-month ARIMA and ETS forecast comparison. |

These are saved image files for convenient viewing; knitting a notebook may regenerate plots in its output document.

## Repository contents

```text
.
├── data/
│   └── README.md
├── earlier-versions/
│   └── ARIMA_Modeling_AirPassengers_Draft.Rmd
├── images/
│   ├── acf_pacf_differenced_series.png
│   ├── airpassengers_time_series.png
│   ├── arima_vs_ets_12_month_forecast.png
│   ├── first_and_seasonal_differenced_log_series.png
│   ├── first_differenced_log_series.png
│   ├── log_transformed_airpassengers.png
│   └── residual_diagnostics_best_model.png
├── notebooks/
│   ├── ARIMA_Modeling_AirPassengers.Rmd
│   ├── Panel_Data_Stock_Returns_Fixed_Effects.Rmd
│   └── Time_Series_Decomposition_STL.Rmd
├── install_packages.R
├── LICENSE
└── README.md
```

### File guide

| Path | Purpose |
|---|---|
| `notebooks/ARIMA_Modeling_AirPassengers.Rmd` | Main airline-passenger modelling report. |
| `notebooks/Time_Series_Decomposition_STL.Rmd` | Retail-turnover plotting and STL decomposition. |
| `notebooks/Panel_Data_Stock_Returns_Fixed_Effects.Rmd` | Synthetic company panel and fixed-effects regression example. |
| `earlier-versions/ARIMA_Modeling_AirPassengers_Draft.Rmd` | Earlier version of the ARIMA report, retained for reference. |
| `images/` | Saved figures for the AirPassengers analysis. |
| `data/README.md` | Notes on data included and data that is not committed. |
| `install_packages.R` | Installs any listed CRAN packages that are not already installed. |
| `LICENSE` | MIT License terms for this project. |

## Data

No separate raw data files are required for the two time-series examples:

- `AirPassengers` is distributed with R.
- `aus_retail` is available through the `fpp3` package.
- The panel-data example generates its own synthetic observations in the notebook.

The repository does not include large or private external data files. If you adapt a notebook to use another dataset, keep that data in an appropriate local path, update the code that reads it, and check that you have permission to share it before committing it.

## Requirements

- R 4.2 or newer is recommended.
- RStudio is optional, but offers an integrated environment for editing and knitting R Markdown files.
- The reports require R Markdown packages and the analysis packages listed below.
- The ARIMA notebook declares `pdf_document` output, so a working LaTeX installation is needed to knit it to PDF. Alternatively, change its output format to HTML or render it with an appropriate format.

The package installer lists these CRAN packages:

| Package | Used for |
|---|---|
| `dplyr` | Data manipulation and filtering. |
| `forecast` | ARIMA and ETS models, forecasts, and forecast accuracy utilities. |
| `fpp3` | Forecasting tools and the `aus_retail` dataset. |
| `plm` | Panel-data model estimation. |
| `tseries` | Time-series utilities, including the ADF test. |

R Markdown rendering also requires `rmarkdown` and `knitr`. Install them if they are not already available:

```r
install.packages(c("rmarkdown", "knitr"))
```

## Installation

Clone the repository and change into its directory:

```sh
git clone https://github.com/Stephen-Austine/Time-Series-Forecasting-ARIMA-ETS-STL-Decomposition-and-Panel-Data-in-R.git
cd Time-Series-Forecasting-ARIMA-ETS-STL-Decomposition-and-Panel-Data-in-R
```

Then open the project directory in R or RStudio and install the analysis packages:

```r
source("install_packages.R")
```

The installer checks which of its listed packages are missing before installing them. It does not install R itself, RStudio, LaTeX, or the R Markdown rendering packages.

## Run the reports

Run commands from the repository root. To render each notebook to its declared output format:

```r
rmarkdown::render("notebooks/ARIMA_Modeling_AirPassengers.Rmd")
rmarkdown::render("notebooks/Time_Series_Decomposition_STL.Rmd")
rmarkdown::render("notebooks/Panel_Data_Stock_Returns_Fixed_Effects.Rmd")
```

The first report is configured for PDF output, while the other two are configured for HTML. Rendering the panel-data report requires the `panel_data` correction described above.

To render the ARIMA report as HTML without changing its YAML header, specify the output format:

```r
rmarkdown::render(
  "notebooks/ARIMA_Modeling_AirPassengers.Rmd",
  output_format = "html_document"
)
```

You can also open an `.Rmd` file in RStudio and use **Knit**. Generated report files are normally written alongside the source notebook unless an output directory is specified.

## Reproducibility and interpretation

- The panel-data notebook sets a random seed (`set.seed(14)`) so its simulated values are repeatable in a compatible R environment.
- Package versions can affect defaults, printed summaries, model selection, and rendered output. Record your R and package versions when exact reproduction matters.
- The AirPassengers analysis uses a chronological holdout: the final 12 months are reserved for test accuracy after fitting on earlier observations. A holdout result is specific to this split and should not be treated as a general performance guarantee.
- The STL analysis is descriptive. Decomposition components help summarize patterns but do not by themselves establish why those patterns occurred.
- A high Ljung–Box p-value means the test did not find strong evidence of residual autocorrelation at the selected lags; it does not prove that a model is correct.
- Forecasts are uncertain and can perform poorly when the future differs from the history used to fit a model.
- The simulated panel model demonstrates an estimator and should not be used to make financial or policy decisions.

## Known limitations

- The panel notebook currently passes `stocks` to `plm()`, although the generated data frame is named `panel_data`. Update the model call as described in [Analysis 3](#analysis-3-fixed-effects-panel-model) before knitting.
- The ARIMA report's prose includes example metrics and interpretation. Re-running the code is preferable to relying on copied numerical output, especially after changing the data, model, or package versions.
- The saved figures in this repository focus on the AirPassengers report; the STL and panel reports generate their own plots when rendered.
- The notebooks are standalone reports rather than a packaged R project with automated tests or a single shared workflow.

## Possible extensions

Ideas for further exploration include:

- Compare alternative seasonal ARIMA orders and document the selection criteria.
- Evaluate forecast accuracy across multiple time-series splits rather than one holdout period.
- Compare forecasts on both log and original scales, including appropriately transformed prediction intervals.
- Explore STL options and assess whether transformations improve residual behavior.
- Correct the panel notebook data-frame name, then compare fixed-effects and random-effects specifications.
- Add explicit checks for missing data, stationarity assumptions, and model residual behavior.
- Record package versions with a lockfile if long-term reproducibility is important.

## Author

Created and maintained by **Stephen Austine**.

## License and reuse

This project is distributed under the [MIT License](LICENSE). You may use, copy, modify, distribute, sublicense, and sell copies of the software under the terms of that license; include the required copyright and permission notice in substantial copies.

If you find the project useful, please star this repository and reference or link to it when reusing the work. These are appreciated requests, not extra conditions of the MIT License.

Copyright (c) 2026 Stephen Austine
