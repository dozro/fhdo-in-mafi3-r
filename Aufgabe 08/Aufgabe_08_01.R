# Aufgabe 08.01
# Author: Rye

# Konfidenzintervall für den Erwartungswert unter Normalverteilungsannahme
# x ist ein Stichprobenvektor
konfInt <- function(x, konf_level=0.9, var=NULL){
  print(x)
  alpha <- 1-konf_level
  standardev <- ifelse(is.null(var), sd(x), sqrt(var))
  n <- length(x)
  m <- mean(x)
  crit_t <- qt(1-alpha/2, n-1)
  se <- standardev/sqrt(n)
  lower <- m - crit_t * se
  upper <- m + crit_t * se
  return(c(lower,upper))
}

tueten <- c(100, 97, 101, 96, 98, 102, 96, 100, 101, 98)
n <- 10
alpha <- 0.01
tueten_im_quadrat <- tueten^2
print(tueten_im_quadrat)
sum(tueten)
sum(tueten_im_quadrat)
# arithmetisches Mittel bestimmen
mean(tueten) 
# Varianz
var(tueten)
# Standardabweichung
sd(tueten)
# z bestimmen
qnorm(0.995)
# t bestimmen
qt(0.995, 9)

# Konfidenzintervall bestimmen
konfInt(x=tueten, konf_level = 1-alpha)
t.test(tueten, conf.level= 1- alpha)$conf.int
konfInt(tueten, 1-alpha, 2)
t.test(tueten, var.equal = 2, conf.level= 1- alpha)$conf.int

