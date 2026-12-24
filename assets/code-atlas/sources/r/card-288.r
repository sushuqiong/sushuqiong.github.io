library(ggplot2); library(ggpubr)
set.seed(39)
df <- data.frame(g = factor(rep(c("对照", "低剂量", "高剂量"), each = 30)),
                 y = c(rnorm(30, 10), rnorm(30, 11), rnorm(30, 13)))
ggboxplot(df, x = "g", y = "y", fill = "g",
          palette = c("#8f959b", "#9dbfd8", "#3c6e9e"),
          add = "jitter", add.params = list(size = 1, alpha = .4)) +
  stat_compare_means(method = "anova", label.y = 16) +          # 总体检验
  stat_compare_means(comparisons = list(c("对照", "低剂量"),
                                        c("对照", "高剂量")),
                     method = "t.test", label = "p.signif")     # 两两星号
