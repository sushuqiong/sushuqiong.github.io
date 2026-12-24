set.seed(232)
library(purrr); library(dplyr)
genes <- c("TP53", "MYC", "EGFR")
# 批量建模：每个基因一个 t 检验
df <- data.frame(grp = rep(c("A", "B"), each = 20),
                 TP53 = rnorm(40, 5), MYC = rnorm(40, 6), EGFR = rnorm(40, 5.5))
map_dbl(genes, \(g) t.test(df[[g]] ~ df$grp)$p.value)
# 批量读表合并
# files <- list.files("data", pattern = "csv$", full.names = TRUE)
# all <- map_dfr(files, read.csv, .id = "src")
