# Installs the CRAN packages used in this repository.
pkgs <- c("dplyr", "forecast", "fpp3", "plm", "tseries")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
