# Aufgabe 08.04
# Author: Rye


# Konfidenzintervall für den Erwartungswert unter Normalverteilungsannahme
# x ist ein Stichprobenvektor
konfInt <- function(x, konf_level=0.9, var=NULL){
  # alpha bestimmen
  alpha <- 1-konf_level
  # Standardabweichung bestimmen
  standardev <- ifelse(is.null(var), sd(x), sqrt(var))
  # n bestimmen, durch die Länge von x
  n <- length(x)
  # Arithmetisches Mittel bestimmen
  m <- mean(x)
  # t funktion bestimmen
  crit_t <- qt(1-alpha/2, n-1)
  # Standardfehler von der Standardabweichung bestimmen
  se <- standardev/sqrt(n)
  # untere Grenze
  lower <- m - crit_t * se
  # obere Grenze
  upper <- m + crit_t * se
  return(c(lower,upper))
}