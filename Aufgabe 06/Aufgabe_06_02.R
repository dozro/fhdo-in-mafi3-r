# Aufgabe 6.2
# Author: Rye

# Die Lotto Urne
lotto_urne <- seq(from=1, to=20, by=1)
lotto_wahrscheinlichkeiten <- rep(1/20, 20)
# Arithmetisches Mittel
mean(lotto_urne)
# Erwartungswert
erwartungswert <- sum(lotto_urne * lotto_wahrscheinlichkeiten)
print(erwartungswert)
# Varianz
var(lotto_urne) # Eingebaute Varianz-Funktion (Stichprobenvarianz)
# Populationsvarianz
Populationsvarianz <- var(lotto_urne)*((length(lotto_urne)-1)/length(lotto_urne))
var_lotto <- sum((lotto_urne - erwartungswert)^2 * lotto_wahrscheinlichkeiten) # Von der Formelsammlung

# Vereinfacht
lotto_urne_quad <- lotto_urne * lotto_urne
sum(lotto_urne_quad)
mean(lotto_urne_quad) - mean(lotto_urne) * mean(lotto_urne)
