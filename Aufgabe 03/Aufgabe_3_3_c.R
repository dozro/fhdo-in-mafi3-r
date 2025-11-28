schuhe <- read.table(file = "/private/tmp/ÜB03 – Schuhe.txt")

schuhe_m <- schuhe[schuhe$Geschlecht == 'm',]
schuhe_w <- schuhe[schuhe$Geschlecht == 'w',]

cor.test(
  schuhe_m$Groesse, 
  schuhe_m$Schuhgroesse, 
  method = "pearson"
  )
cor.test(
  schuhe_w$Groesse, 
  schuhe_w$Schuhgroesse, 
  method = "pearson"
  )