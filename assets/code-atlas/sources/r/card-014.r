wilcox.test(expr ~ group, data = df)
wilcox.test(df$tumor, df$normal, paired = TRUE)  # 配对
