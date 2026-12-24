set.seed(5)
p <- c(runif(950), runif(50, 0, .01))   # 1000 个 P 值，50 个真阳性
p.adj <- p.adjust(p, method = "BH")     # Benjamini-Hochberg (FDR)
sum(p < .05); sum(p.adj < .05)          # 未校正 vs 校正后阳性数
p.adjust(p, method = "bonferroni")      # 最严格
p.adjust(p, method = "holm")            # 折中
# 火山图里的常用阈值
sig <- p.adj < .05 & abs(rnorm(1000)) > 1
