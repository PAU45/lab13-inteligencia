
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


cat("Valores únicos en 'cluster6':\n")
print(sort(unique(my_data1$cluster6)))
cat("Conteo por cluster:\n")
print(table(my_data1$cluster6))


output_file <- "my_data1_with_clusters_k6.csv"
write.csv(my_data1, file = output_file, row.names = FALSE)
cat(sprintf("Exportado: %s (la columna 'cluster6' contiene números de cluster, idealmente 1..6).\n", output_file))


