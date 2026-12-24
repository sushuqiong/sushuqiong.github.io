set.seed(70)
n <- 300
answers <- c("非常不同意", "不同意", "一般", "同意", "非常同意")
mk_item <- function(p) factor(sample(1:5, n, TRUE, prob = p),
                              levels = 1:5, labels = answers, ordered = TRUE)
df <- data.frame(
  Q1 = mk_item(c(.05, .10, .20, .40, .25)),   # 偏正面
  Q2 = mk_item(c(.20, .25, .25, .20, .10)),    # 偏负面
  Q3 = mk_item(c(.10, .15, .30, .30, .15)))    # 中立
# 少量缺失
df$Q1[sample(1:n, 8)] <- NA
summary(df)
