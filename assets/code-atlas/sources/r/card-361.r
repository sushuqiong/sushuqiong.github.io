library(ggstats); library(ggplot2); library(dplyr)
set.seed(76)
answers <- c("非常不同意", "不同意", "一般", "同意", "非常同意")
df <- data.frame(lapply(1:4, function(i)
  factor(sample(1:5, 300, TRUE), 1:5, answers, ordered = TRUE)))
names(df) <- paste0("Q", 1:4)
gglikert(df,
         labels_size = 3,                # 标签字号
         labels_hide_below = .08,        # 占比 < 8% 不标数字
         totals_size = 3.5,              # 两端合计字号
         sort = "ascending",             # 按正面率升序
         sort_prop_include_center = FALSE) +
  labs(x = NULL, y = NULL) +
  theme_minimal()
