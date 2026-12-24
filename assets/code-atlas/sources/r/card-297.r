library(WGCNA)
set.seed(50)
# 模拟：100 样本 x 5000 基因
dat <- matrix(rnorm(100 * 5000), 100, 5000,
              dimnames = list(paste0("S", 1:100), paste0("G", 1:5000)))
dat[1, ] <- dat[1, ] * 5                 # 造一个离群样本
# 按方差过滤：只留变异最大的前 3000
vars <- apply(dat, 2, var)
dat <- dat[, order(vars, decreasing = TRUE)][, 1:3000]
# 样本聚类查离群
hc <- hclust(dist(dat))
plot(hc, labels = FALSE)
dat <- dat[hc$labels != "S1", ]          # 剔除离群样本
gsg <- goodSamplesGenes(dat)             # WGCNA 自带检查
gsg$allOK
