library(WGCNA)
set.seed(51)
# 模拟有模块结构的表达矩阵
n <- 80; g <- 2000
dat <- matrix(rnorm(n * g), n, g, dimnames = list(paste0("S", 1:n), paste0("G", 1:g)))
for (b in 1:5) {
  hub <- rnorm(n)
  idx <- ((b - 1) * 400 + 1):(b * 400)
  dat[, idx] <- dat[, idx] * .3 + hub * 1.5
}
net <- blockwiseModules(dat, power = 6, TOMType = "unsigned",
                        minModuleSize = 30, mergeCutHeight = .25,
                        numericLabels = TRUE, verbose = 0)
table(net$colors)                        # 各模块基因数
# 模块特征基因
MEs <- moduleEigengenes(dat, colors = net$colors)$eigengenes
