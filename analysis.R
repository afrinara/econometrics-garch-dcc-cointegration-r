# Financial Econometrics Final Report
# Question 1: Dhaka Stock Price Index Returns (ARMA & GARCH Family)
# Question 2: GM vs. S&P 500 Dynamic Correlation (EWMA & DCC)

# Install packages if not already installed:
# install.packages(c("fBasics", "quantmod", "fGarch", "rugarch", "MTS"))

library(fBasics)
library(quantmod)
library(fGarch)
library(rugarch)
library(MTS)

# ==========================================
# QUESTION 1: Dhaka Stock Price Index Returns
# ==========================================

Stock.return <- read.delim("Stock return.txt")
r <- Stock.return$Return

# 1. Descriptive statistics & time-series plot
basicStats(r)
plot(r, type = "l", main = "Dhaka Stock Price Index Monthly Returns (1990-2017)", ylab = "Return")

# 2. ACF, PACF, and Ljung-Box test
acf(r)
pacf(r)
Box.test(r, lag = 10, type = "Ljung")

# 3. AR(p) model selection
m1 <- ar(r, method = "mle")
m1
Box.test(m1$resid, lag = 10, type = "Ljung")

# 4. MA(q) model selection
m2 <- arima(r, order = c(0, 0, 0))
m3 <- arima(r, order = c(0, 0, 1))
m4 <- arima(r, order = c(0, 0, 2))
m5 <- arima(r, order = c(0, 0, 3))
m2; m3; m4; m5
Box.test(m3$resid, lag = 10, type = "Ljung")

# 5. ARMA(p,q) model selection
m6  <- arima(r, order = c(0, 0, 0))
m7  <- arima(r, order = c(1, 0, 1))
m8  <- arima(r, order = c(2, 0, 1))
m9  <- arima(r, order = c(1, 0, 2))
m10 <- arima(r, order = c(2, 0, 2))
m6; m7; m8; m9; m10
Box.test(m8$resid, lag = 10, type = "Ljung")

# 6. Volatility modeling: GARCH(1,1), IGARCH(1,1), EGARCH(1,1), TGARCH(1,1)
m11 <- garchFit(~ garch(1, 1), data = r, trace = FALSE)
m11

spec1 <- ugarchspec(
  variance.model = list(model = "iGARCH", garchOrder = c(1, 1)),
  mean.model = list(armaOrder = c(0, 0))
)
mm1 <- ugarchfit(data = r, spec = spec1)
mm1

spec2 <- ugarchspec(
  variance.model = list(model = "eGARCH", garchOrder = c(1, 1)),
  mean.model = list(armaOrder = c(0, 0))
)
mm2 <- ugarchfit(data = r, spec = spec2)
mm2

spec3 <- ugarchspec(
  variance.model = list(model = "gjrGARCH", garchOrder = c(1, 1)),
  mean.model = list(armaOrder = c(0, 0))
)
mm3 <- ugarchfit(data = r, spec = spec3)
mm3

# ==========================================
# QUESTION 2: GM vs. S&P 500 Dynamic Correlation
# ==========================================

gmsp <- read.csv("gmsp.txt", sep = "")
rtn <- log(gmsp[, 2:3] + 1)

# Unconditional correlation
cor(rtn)

# EWMA volatility and correlation
m2_ewma <- EWMAvol(rtn)
Sigma.t <- m2_ewma$Sigma.t
MCHdiag(rtn, Sigma.t)

rho <- Sigma.t[, 2] / sqrt(Sigma.t[, 1] * Sigma.t[, 4])
ts.plot(rho, main = "Correlation Between GM and S&P 500 (EWMA)", ylab = "rho")
mean(rho)

# Dynamic Conditional Correlation (DCC)
m3_ewma <- EWMAvol(rtn, -0.1)
m4_dcc  <- dccPre(rtn)
sresi   <- m4_dcc$sresi
m5_dcc  <- dccFit(sresi, ub = c(0.981, 0.01899))
ts.plot(m5_dcc$rho.t[, 2], main = "Correlation Between GM and S&P 500 (DCC)", ylab = "rho")
