set.seed(4)
df <- data.frame(g = factor(rep(c("A", "B", "C"), each = 25)),
                 y = c(rexp(25, .10), rexp(25, .08), rexp(25, .05)))
kruskal.test(y ~ g, data = df)
# 事后两两比较（Bonferroni 校正）
FSA::dunnTest(y ~ g, data = df, method = "bonferroni")
# 或者 rstatix 的 tidy 风格
# rstatix::dunn_test(df, y ~ g, p.adjust.method = "BH")
