library(ggplot2)

schuhe <- read.table(file = "/private/tmp/ÜB03 – Schuhe.txt")

schuhe$Groesse
schuhe[,1]
schuhe[10,]

plot(schuhe$Groesse, schuhe$Schuhgroesse, main = "Streudiagramm Körpergröße/Schuhgröße" ,xlab="Körpergröße in cm", ylab="Schuhgröße")

# von Gemini
mittelwert_groesse <- mean(schuhe$Groesse)
mittelwert_schuhgroesse <- mean(schuhe$Schuhgroesse)
# Streudiagramm erstellen
ggplot(schuhe, aes(x = schuhe$Groesse, y = schuhe$Schuhgroesse)) +
  geom_point() + # Punkte hinzufügen
  # Vertikale Linie hinzufügen
  geom_vline(xintercept = mittelwert_groesse, color = "blue", linetype = "dashed", size = 0.8) +
  # Horizontale Linie hinzufügen
  geom_hline(yintercept = mittelwert_schuhgroesse, color = "red", linetype = "dashed", size = 0.8) +
  # Titel und Achsenbeschriftungen hinzufügen
  labs(
    title = "Streudiagramm Schuhgröße/Körpergröße",
    x = "Körpergröße in cm",
    y = "Schuhgröße"
  )
