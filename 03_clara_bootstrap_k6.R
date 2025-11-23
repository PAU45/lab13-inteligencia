required_pkgs <- c("cluster", "fpc")
for (p in required_pkgs) if (!requireNamespace(p, quietly = TRUE)) install.packages(p, repos = "https://cloud.r-project.org")

library(cluster)
library(fpc)

observacion_a <- c(4, 4.5, 4, 7.5, 7, 6, 5, 5.5, 5, 6)
observacion_b <- c(4, 4.5, 4, 7.5, 7, 6, 5, 5.5, 5, 6) + 4
observacion_c <- c(5, 5.5, 4.8, 5.4, 4.7, 5.6, 5.3, 5.5, 5.2, 4.8)
my_data1 <- data.frame(x = rep(c(1,5,8), each = 10), y = c(observacion_a, observacion_b, observacion_c), z = rep(1:10, times = 3))
clust_data <- data.frame(y = my_data1$y)

clara_wrapper <- function(x, k, ...) {
  # clusterboot may pass additional arguments (e.g. multipleonly); accept ... to ignore them
  # Return a list with components 'cluster' (vector of ids) and 'nc' (number of clusters)
  res <- tryCatch({
    cluster::clara(x, k = k, samples = 5)
  }, error = function(e) {
    stop("CLARA failed in wrapper: ", conditionMessage(e))
  })
  clv <- as.integer(res$clustering)
  nc <- length(unique(clv))
  # Return fields that clusterboot commonly expects
  list(cluster = clv, clustering = clv, nc = nc)
}

set.seed(123)
cb <- fpc::clusterboot(clust_data,
                       clustermethod = clara_wrapper,
                       seed = 123,
                       B = 100,   
                       multipleonly = FALSE,
                       showplots = FALSE,
                       count = TRUE,
                       k = 6)

cat("Resumen de clusterboot:\n")
print(cb)

if (!is.null(cb$bootmean)) {
  cat("\nMedia Jaccard por cluster (bootmean):\n")
  print(cb$bootmean)

  boot_df <- data.frame(cluster = seq_along(cb$bootmean), jaccard_mean = cb$bootmean)
  write.csv(boot_df, file = "clusterboot_jaccard_k6.csv", row.names = FALSE)
  cat("Archivo generado: clusterboot_jaccard_k6.csv\n")
} else {
  cat("Elemento 'bootmean' no encontrado en la salida de clusterboot. Revise 'cb' completo.\n")
}

