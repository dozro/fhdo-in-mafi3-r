schuhe <- read.table(file = "/private/tmp/ÜB03 – Schuhe.txt")

schuhe_m <- schuhe[schuhe$Geschlecht == 'm',]
schuhe_w <- schuhe[schuhe$Geschlecht == 'w',]

plot(
  schuhe_m$Groesse, 
  schuhe_m$Schuhgroesse, 
  xlab = "Körpergröße in cm", 
  xlim = c(150, 200),
  ylab = "Schuhgröße",
  ylim = c(35, 50),
  col = "pink",
  pch = 16
  )
points(
  schuhe_w$Groesse, 
  schuhe_w$Schuhgroesse, 
  col="blue", 
  pch=17
  )
legend("topleft",         
       legend = c("männliche", "weibliche"), 
       col = c("pink", "blue"),         
       pch = c(16, 17)             
)