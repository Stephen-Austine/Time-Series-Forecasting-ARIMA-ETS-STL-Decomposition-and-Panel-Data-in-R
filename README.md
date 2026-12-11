# Time Series Forecasting in R: SARIMA, ETS, STL Decomposition and Panel Data (AirPassengers)

> Box-Jenkins modelling of the classic AirPassengers series, plus seasonal decomposition and a fixed-effects panel-data example.

**Language:** R / R Markdown  
**Author:** Stephen Austine

## Table of contents

- [Overview](#overview)
- [Key features](#key-features)
- [Results & figures](#results--figures)
- [Contents](#contents)
- [Repository structure](#repository-structure)
- [File guide](#file-guide)
- [Data](#data)
- [Requirements & setup](#requirements--setup)
- [How to reproduce](#how-to-reproduce)
- [License](#license)

## Overview

This project covers three time-series themes: (1) a complete **Box-Jenkins workflow** on `AirPassengers`, (2) **time-series decomposition** with STL using the `fpp3` toolchain, and (3) **panel-data modelling** of simulated stock returns with company fixed effects.

## Key features

- Stabilising variance (log transform) and removing trend and seasonality with first and seasonal differences, checked with the ADF test.
- ACF/PACF reading, comparing candidate SARIMA models by AIC/BIC and against `auto.arima`.
- Selected model: **ARIMA(0,1,1)(0,1,1)[12]** - Ljung-Box p-value 0.34 (24 lags), AIC -483.2, BIC -474.8, residuals look like white noise.
- 12-month forecasts from ARIMA and ETS with prediction intervals.
- Panel data: simulated companies x years, interest rates and market capitalisation as drivers, company effects as fixed effects (`plm`).

## Results & figures

> **About the figures.** All figures were produced by running the code in this repository (or are taken from the rendered HTML reports it contains).

### Making the series stationary

![Raw monthly airline passengers: clear upward trend and growing seasonal swings](images/airpassengers_time_series.png)

*Raw monthly airline passengers: clear upward trend and growing seasonal swings.*

![The log transform stabilises the seasonal variance](images/log_transformed_airpassengers.png)

*The log transform stabilises the seasonal variance.*

![First difference removes the trend but seasonality remains](images/first_differenced_log_series.png)

*First difference removes the trend but seasonality remains.*

![First + seasonal (lag 12) differencing gives a stationary series](images/first_and_seasonal_differenced_log_series.png)

*First + seasonal (lag 12) differencing gives a stationary series.*

### Identification, diagnostics and forecasts

![ACF and PACF of the differenced series guide the choice of MA terms](images/acf_pacf_differenced_series.png)

*ACF and PACF of the differenced series guide the choice of MA terms.*

![Residuals and their ACF for the selected SARIMA model - no significant autocorrelation](images/residual_diagnostics_best_model.png)

*Residuals and their ACF for the selected SARIMA model - no significant autocorrelation.*

![12-month forecasts: SARIMA (left) and ETS (right)](images/arima_vs_ets_12_month_forecast.png)

*12-month forecasts: SARIMA (left) and ETS (right).*

## Contents

| File | Topic |
|---|---|
| `ARIMA_Modeling_AirPassengers.Rmd` | Full Box-Jenkins analysis with interpretation. |
| `Time_Series_Decomposition_STL.Rmd` | Time plot, variance structure, and STL decomposition (`fpp3`). |
| `Panel_Data_Stock_Returns_Fixed_Effects.Rmd` | Simulated panel data and fixed-effects model with `plm`. |

## Repository structure

```text
Time-Series-Forecasting-ARIMA-ETS-STL-Decomposition-and-Panel-Data-in-R/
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
└── install_packages.R
```

## File guide

| File | Description |
|---|---|
| `earlier-versions/ARIMA_Modeling_AirPassengers_Draft.Rmd` | Earlier shorter draft (a byte-identical `-2` copy was dropped). |
| `notebooks/ARIMA_Modeling_AirPassengers.Rmd` | Final ARIMA report with written interpretation. |
| `notebooks/Panel_Data_Stock_Returns_Fixed_Effects.Rmd` | Panel-data stock-return model. |
| `notebooks/Time_Series_Decomposition_STL.Rmd` | STL decomposition analysis. |

## Data

`AirPassengers` ships with R. The STL notebook uses datasets from the `fpp3` package (install with `install.packages('fpp3')`). The panel-data notebook simulates its own data.

## Requirements & setup

* R >= 4.2 (RStudio recommended) and, for the notebooks, `rmarkdown`/`knitr`
* CRAN packages used by this repository:

```r
source("install_packages.R")
```

The package list was detected automatically from the `library()` / `require()` calls in the code (`dplyr, forecast, fpp3, plm, tseries`).

## How to reproduce

1. Clone the repository and open the folder in RStudio (or start R in the project root).
2. Install the packages with `source("install_packages.R")`.
3. Put any required data file in `data/` and update the `read.csv()` / `read_excel()` path near the top of the script or notebook (the original paths pointed to a local computer).
4. Run a script with `source("scripts/<file>.R")` or knit a notebook with `rmarkdown::render("<notebook>.Rmd")`.

## License

This project is released under the [MIT License](LICENSE). The code is free to use under that license. If you find it useful, please star this repository and reference it when reusing the work; these are appreciated requests, not additional license conditions.

Copyright (c) 2026 Stephen Austine
