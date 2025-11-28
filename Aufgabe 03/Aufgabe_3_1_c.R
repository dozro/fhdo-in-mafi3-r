data_vector <- c(170, 43, 20, 40, 11, 5)
data_matrix <- matrix(data_vector, nrow = 2, byrow = TRUE)
rownames(data_matrix) <- c("Lehre", "Fachspezifische Ausbildung")
colnames(data_matrix) <- c("kurz", "mittel", "lang")

# reference: https://bjoernwalther.com/chi-quadrat-test-in-r-rechnen/

chisq.test(data_matrix)
