

if (!requireNamespace("cluster", quietly = TRUE)) install.packages("cluster", repos = "https://cloud.r-project.org")

library(cluster)


observacion_a <- c(4, 4.5, 4, 7.5, 7, 6, 5, 5.5, 5, 6)
observacion_b <- c(4, 4.5, 4, 7.5, 7, 6, 5, 5.5, 5, 6) + 4
observacion_c <- c(5, 5.5, 4.8, 5.4, 4.7, 5.6, 5.3, 5.5, 5.2, 4.8)
my_data1 <- data.frame(x = rep(c(1,5,8), each = 10), y = c(observacion_a, observacion_b, observacion_c), z = rep(1:10, times = 3))
clust_data <- data.frame(y = my_data1$y)


k.range <- 2:10
set.seed(123)
avg.sil <- sapply(k.range, function(k) {
  cl <- cluster::clara(clust_data, k = k, samples = 5)
  sil <- cluster::silhouette(cl$clustering, dist(clust_data))
  mean(sil[,3])
})

sil_results <- data.frame(k = k.range, avg_silhouette = avg.sil)
print("Resultados del método de silhouette (k, avg_silhouette):")
print(sil_results)

best_k <- k.range[which.max(avg.sil)]
cat(sprintf("K óptimo según silhouette (entre %d..%d): %d\n", min(k.range), max(k.range), best_k))


write.csv(sil_results, file = "silhouette_results.csv", row.names = FALSE)
cat("Archivo generado: silhouette_results.csv\n")

