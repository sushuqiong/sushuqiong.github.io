library(magrittr)
library(dplyr)
df <- data.frame(id = 1:6, grp = rep(c("A", "B"), 3),
                 x = c(3, 8, 5, 9, 2, 7), y = c(1, 4, 6, 2, 8, 5))
df %>%
  filter(x > 2) %>%                    # 选行
  mutate(z = x + y,                    # 新列
         x_c = x - mean(x)) %>%        # 中心化
  group_by(grp) %>%
  summarise(mx = mean(x), n = n(), .groups = "drop") %>%
  arrange(desc(mx))                    # 排序
