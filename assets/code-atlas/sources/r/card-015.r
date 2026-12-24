tab <- table(df$group, df$stage)
chisq.test(tab)
fisher.test(tab)  # 小样本
