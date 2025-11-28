# Aufgabe 11.1
# Author: Rye
einwohnerzahlen <- c(5, 7, 5, 8, 5)
verkaufteProd <- c(11, 14, 9, 16, 10)

verkaufsdaten <- data.frame(
  land = c("Dänemark", "Schweiz", "Norwegen", "Österreich", "Finnland"),
  einwohnerzahl = einwohnerzahlen, 
  verkaufteProdukte = verkaufteProd
)

lmdaten <- lm(verkaufteProd~einwohnerzahlen)
summary(lmdaten)