library(WGCNA)
set.seed(67)
n_genes <- 200; n_samples <- 40
datExpr <- matrix(rnorm(n_genes * n_samples), n_samples, n_genes)
colnames(datExpr) <- paste0("Gene", 1:n_genes)
powers <- c(1:10, 12, 14, 16, 18, 20)
sft <- pickSoftThreshold(datExpr, powerVector = powers, verbose = 0)
plot(sft$fitIndices[, 1],
     -sign(sft$fitIndices[, 3]) * sft$fitIndices[, 2],
     xlab = "软阈值 power", ylab = "Scale-free R^2",
     type = "b", pch = 19, col = "#3c6e9e", main = "软阈值选择")
abline(h = .85, col = "#c4713f", lty = 2)
