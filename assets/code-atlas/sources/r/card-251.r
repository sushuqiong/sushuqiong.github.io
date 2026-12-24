set.seed(7)
x <- rnorm(100)
y1 <- .8 * x + rnorm(100, 0, .5)      # 线性
y2 <- x^3 + rnorm(100, 0, 3)          # 单调非线性
cor.test(x, y1, method = "pearson")
cor.test(x, y2, method = "spearman")
cor.test(x, y1, method = "kendall")   # 小样本/多并列
# 矩阵批量相关
m <- matrix(rnorm(500), 100, 5, dimnames = list(NULL, LETTERS[1:5]))
cor(m, method = "spearman")
