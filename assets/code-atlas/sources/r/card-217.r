library(ggstats); library(ggplot2); library(dplyr)
set.seed(2026)
n <- 600
items <- c("Q1", "Q2", "Q3", "Q4", "Q5")
answers <- c("非常不同意", "不同意", "一般", "同意", "非常同意")
df <- data.frame(lapply(items, function(q)
  sample(1:5, n, TRUE, prob = c(.08, .14, .26, .34, .18))))
names(df) <- items
# 关键：转成有序因子，顺序决定色块左右位置
df[items] <- lapply(df[items], function(x)
  factor(x, levels = 1:5, labels = answers, ordered = TRUE))
question_labels <- c(Q1 = "课程内容讲解清晰", Q2 = "平台操作流畅稳定",
                     Q3 = "课后答疑及时有效", Q4 = "学习进度安排合理", Q5 = "整体收获达到预期")
# 发散配色：红 -> 浅灰 -> 蓝
pal5 <- colorRampPalette(c("#B2182B", "#EF8A62", "#F7F7F7", "#92C5DE", "#2166AC"))(5)
gglikert(df, include = all_of(items), variable_labels = question_labels,
         sort = "descending", add_totals = TRUE, totals_include_center = FALSE,
         labels_hide_below = .05) +
  scale_fill_manual(values = setNames(pal5, answers)) +
  labs(x = NULL, y = NULL) +
  theme_minimal() + theme(legend.position = "bottom", legend.title = element_blank())
