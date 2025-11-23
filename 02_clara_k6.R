
if (!requireNamespace("cluster", quietly = TRUE)) install.packages("cluster", repos = "https://cloud.r-project.org")
library(cluster)


observacion_a <- c(4, 4.5, 4, 7.5, 7, 6, 5, 5.5, 5, 6)
observacion_b <- c(4, 4.5, 4, 7.5, 7, 6, 5, 5.5, 5, 6) + 4
observacion_c <- c(5, 5.5, 4.8, 5.4, 4.7, 5.6, 5.3, 5.5, 5.2, 4.8)
my_data1 <- data.frame(x = rep(c(1,5,8), each = 10), y = c(observacion_a, observacion_b, observacion_c), z = rep(1:10, times = 3))
clust_data <- data.frame(y = my_data1$y)


set.seed(123)
clara6 <- cluster::clara(clust_data, k = 6, samples = 5)
my_data1$cluster6 <- clara6$clustering


cat("Asignaciones de cluster (fila : cluster):\n")
print(data.frame(index = seq_len(nrow(my_data1)), y = my_data1$y, cluster6 = my_data1$cluster6))
cat("\nConteo de observaciones por cluster (k=6):\n")
print(table(my_data1$cluster6))


write.csv(data.frame(index = seq_len(nrow(my_data1)), y = my_data1$y, cluster6 = my_data1$cluster6), file = "clara_k6_assignments.csv", row.names = FALSE)
cat("Archivo generado: clara_k6_assignments.csv\n")

