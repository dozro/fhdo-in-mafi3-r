# Vektor mit den Beilagen
beilagen <- c("Salat", "Erbsen", "Kartoffeln", "Pflaumen", "Pudding")

# i) ohne Wiederholung

sample(beilagen, 3, FALSE)

# ii) mit Wiederholung
sample(beilagen, 3, TRUE)
