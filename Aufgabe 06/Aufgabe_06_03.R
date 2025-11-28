# Aufgabe 06.03
# Author: Rye

# a)
p = 1/5
P8 = choose(10, 8) * p^8 *(1-p)^(10-8)
P9 = choose(10, 9) * p^9 *(1-p)^(10-9)
P10 = choose(10, 10) * p^10 *(1-p)^(10-10)
PGE8 = P8+P9+P10
print(PGE8)

# b)
# Erwartungswert für Anrufe in 3 Minuten
lambda <- 9 
# x = 0
dp1 <- dpois(0, lambda = lambda)
# x = 1
dp2 <- dpois(1, lambda = lambda)
# x = 2
dp3 <- dpois(2, lambda = lambda)
# Die Wahrscheinlichkeit für mehr als 2 Anrufe innerhalb von 3 Minuten
wahrscheinlichkeit <- 1-(dp1 + dp2 + dp3)
print(wahrscheinlichkeit)

# c)
# Ein Batterietestgerät kann gleichzeitig 5 Batterien prüfen. Unter 25 Batterien sind 2 fehlerhaft.
# Wie groß ist die Wahrscheinlichkeit, dass diese gleich beim ersten Test entdeckt werden?
N <- 25
M <- 2
n <- 5
x <- 2

wahrscheinlichkeit <- (choose(M, x) * choose(N - M, n - x))/choose(N, n)
print(wahrscheinlichkeit)