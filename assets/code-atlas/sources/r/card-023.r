set.seed(23)
n <- 24
env <- matrix(rnorm(n * 6), n, 6,
              dimnames = list(NULL, c("pH", "TN", "TP", "DOC", "CN", "Temp")))
otu <- env %*% matrix(rnorm(6 * 10, 0, .6), 6, 10) +
  matrix(rnorm(n * 10, 0, .8), n, 10)
d_otu <- dist(otu)
d_env <- dist(scale(env))
# Mantel 检验：置换 999 次（不依赖 vegan）
mantel_perm <- function(d1, d2, perm = 999) {
  m1 <- as.matrix(d1); m2 <- as.matrix(d2)
  r0 <- cor(m1[lower.tri(m1)], m2[lower.tri(m2)])
  cnt <- 0
  for (i in seq_len(perm)) {
    idx <- sample(n)
    m2p <- m2[idx, idx]
    cnt <- cnt + (abs(cor(m1[lower.tri(m1)], m2p[lower.tri(m2p)])) >= abs(r0))
  }
  c(r = r0, p = (cnt + 1) / (perm + 1))
}
mantel_perm(d_otu, d_env)
library(pheatmap)
pheatmap(cor(env), display_numbers = TRUE, number_format = "%.2f",
         color = colorRampPalette(c("#3c6e9e", "white", "#c4713f"))(50),
         main = "环境因子相关矩阵")
