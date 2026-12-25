# econometrics-garch-dcc-cointegration-r
Financial econometrics in R: ARMA &amp; GARCH/TGARCH volatility modeling (Dhaka Stock Index), EWMA vs. DCC correlation (GM &amp; S&amp;P 500), and exchange rate cointegration analysis.
# Financial Econometrics in R: ARMA, GARCH/TGARCH, DCC & Cointegration

Time-series and volatility modeling of equity indices, dynamic asset correlations, and exchange rate cointegration conducted in R.

## Overview 

This repository contains the final report, reproducible R script, and raw datasets covering three econometric analyses:

1. **Univariate Return & Volatility Modeling (Dhaka Stock Price Index, Feb 1990 – Mar 2017)**
   - Analyzed 326 monthly observations exhibiting strong positive skewness (`2.2686`) and excess kurtosis (`17.7015`).
   - Evaluated stationarity and autocorrelation using ACF/PACF plots and Ljung-Box tests.
   - Selected **ARMA(2,1)** as the best mean equation by AIC (`-582.55`) over AR(1) and MA(1).
   - Compared four conditional volatility models—**GARCH(1,1)**, **IGARCH(1,1)**, **EGARCH(1,1)**, and **TGARCH(1,1)**—selecting **TGARCH(1,1)** as the best fit (`AIC = -2.093`).

2. **Dynamic Conditional Correlation (GM vs. S&P 500, Mar 1967 – Dec 2008)**
   - Measured unconditional log-return correlation (`0.5278`).
   - Applied `MCHdiag` diagnostic tests, identifying significant autocorrelation (`p = 0.0013`) and heteroskedasticity across all three tests (`p < 0.05`).
   - Contrasted **EWMA** and **DCC** (Dynamic Conditional Correlation) models, showing that DCC better captures time-varying volatility dynamics and cross-asset spillover effects.

3. **Exchange Rate Cointegration & VEC vs. VAR (UK/US & Euro)**
   - Evaluated stationarity of exchange rate levels versus first differences to determine suitability for VAR vs. VEC estimation.
   - Interpreted cointegration (random walk critical tau = `-2.76` vs. calculated `-3.518`, confirming cointegration at the 5% level) and parameter significance across four VEC/VAR equations.

## Key Results Summary

| Model / Section | Best Model | Criterion | Value |
| :--- | :--- | :--- | :--- |
| Mean Equation (Dhaka Stock Index) | ARMA(2,1) | AIC | -582.55 |
| Volatility Model (Dhaka Stock Index) | TGARCH(1,1) | AIC | -2.093 |
| GM & S&P 500 Correlation | DCC over EWMA | Diagnostics | Captures dynamic volatility |
| Exchange Rate Cointegration | Cointegrated (5% level) | Tau-stat | -3.518 < -2.76 |

## Files

- `Final_Report.pdf` — Complete written report with methodology, equations, diagnostic tables, and plots.
- `analysis.R` — Clean R script reproducing Questions 1 and 2.
- `Stock return.txt` — Monthly Dhaka Stock Price Index returns (`Feb 1990 – Mar 2017`).
- `gmsp.txt` — Monthly GM and S&P 500 returns (`Mar 1967 – Dec 2008`).

## How to Run

1. Open R or RStudio and set the working directory to the cloned repository folder.
2. Install the required packages (if not already installed):
   `install.packages(c("fBasics", "quantmod", "fGarch", "rugarch", "MTS"))`
3. Run `analysis.R`.
