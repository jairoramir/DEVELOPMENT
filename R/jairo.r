# Requiere instalar los paquetes: quantmod, vars, rugarch, forecast
# install.packages(c("quantmod", "vars", "rugarch", "forecast"))

library(quantmod)
library(vars)
library(rugarch)
library(forecast)

# 1. Descarga de datos históricos
symbols <- c("TSLA", "AAPL")
getSymbols(symbols, src = "yahoo", from = "2015-01-01", auto.assign = TRUE)

# 2. Prepara los retornos logarítmicos diarios
tsla_ret <- dailyReturn(Cl(TSLA), type = "log")
aapl_ret <- dailyReturn(Cl(AAPL), type = "log")
rets <- na.omit(merge(tsla_ret, aapl_ret))
colnames(rets) <- c("TSLA", "AAPL")

# 3. Modelo VAR
var_model <- VAR(rets, p = 2, type = "const")
var_forecast <- predict(var_model, n.ahead = 20)

# 4. Modelo ARCH y GARCH para TSLA
arch_spec <- ugarchspec(variance.model = list(model = "sGARCH", garchOrder = c(0,1)),
                       mean.model = list(armaOrder = c(1,1)))
arch_fit <- ugarchfit(spec = arch_spec, data = rets$TSLA)
arch_forecast <- ugarchforecast(arch_fit, n.ahead = 20)

garch_spec <- ugarchspec(variance.model = list(model = "sGARCH", garchOrder = c(1,1)),
                        mean.model = list(armaOrder = c(1,1)))
garch_fit <- ugarchfit(spec = garch_spec, data = rets$TSLA)
garch_forecast <- ugarchforecast(garch_fit, n.ahead = 20)

# 5. Gráficas
png("d:/Documents/DEVELOPMENT/R/grafico.png", width = 1200, height = 900)
par(mfrow = c(2,2))

# Retornos históricos
plot(rets$TSLA, main = "Retornos diarios TSLA", col = "blue")
plot(rets$AAPL, main = "Retornos diarios AAPL", col = "red")

# Forecast VAR
plot(var_forecast$fcst$TSLA[,1], type = "l", col = "blue", main = "Forecast VAR TSLA", ylab = "Retorno")
lines(var_forecast$fcst$TSLA[,1] + 2*var_forecast$fcst$TSLA[,2], col = "grey", lty = 2)
lines(var_forecast$fcst$TSLA[,1] - 2*var_forecast$fcst$TSLA[,2], col = "grey", lty = 2)

# Forecast GARCH
plot(sigma(garch_forecast), type = "l", main = "Forecast Volatilidad GARCH TSLA", ylab = "Volatilidad", col = "purple")
dev.off()

# 6. Resultados adicionales
cat("Resumen VAR:\n")
print(summary(var_model))

cat("\nResumen ARCH TSLA:\n")
print(arch_fit)

cat("\nResumen GARCH