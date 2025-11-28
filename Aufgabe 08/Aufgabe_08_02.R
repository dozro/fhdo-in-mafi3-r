# Aufgabe 08.02
# Author: Rye

confint_prop <- function(x, n, conf.level = 0.95) {
  # x: Anzahl der Treffer/Erfolge
  # n: Anzahl der Versuche/Gesamtzahl
  # conf.level: Konfidenzniveau, z.B. 0.95 für 95%
  
  p <- x / n
  alpha <- 1 - conf.level
  z <- qnorm(1 - alpha / 2)
  margin <- z * sqrt(p * (1 - p) / n)
  lower <- p - margin
  upper <- p + margin
  return(c(lower = lower, upper = upper))
}

# daten
n <- 50
p <- 0.18
alpha <- 0.05
qnorm(0.975)

confint_prop(p, n)
