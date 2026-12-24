tab <- matrix(c(35, 15, 20, 30), nrow = 2,
                dimnames = list(组 = c("A", "B"), 结局 = c("有效", "无效")))
chisq.test(tab)                      # 卡方（默认带连续性校正）
chisq.test(tab, correct = FALSE)     # 不校正
fisher.test(tab)                     # Fisher 精确（小样本）
chisq.test(tab)$expected             # 查看期望频数
# 多行多列 + 标准化残差找差异来源
r <- chisq.test(tab)
r$stdres
