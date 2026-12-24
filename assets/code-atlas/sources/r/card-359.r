set.seed(74)
df <- data.frame(
  group = rep(c("干预组", "对照组"), each = 100),
  Q1 = c(sample(1:5, 100, TRUE, prob = c(.05, .1, .2, .4, .25)),
         sample(1:5, 100, TRUE, prob = c(.15, .25, .3, .2, .1))))
wilcox.test(Q1 ~ group, data = df)
# 多题批量 + 校正
items <- c("Q1")
res <- lapply(items, function(q)
  wilcox.test(df[[q]] ~ df$group)$p.value)
p.adjust(unlist(res), method = "BH")
# 卡方看构成差异
chisq.test(table(df$group, df$Q1))
