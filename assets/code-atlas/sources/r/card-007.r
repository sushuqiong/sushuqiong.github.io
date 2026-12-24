library(tidyr); library(dplyr)
set.seed(7)
wide <- data.frame(id = 1:8,
                   x = rnorm(8, 10, 2),
                   y = rnorm(8, 12, 2),
                   z = rnorm(8, 9, 1.5))
# 宽表 → 长表：把 x/y/z 三列收进 group/value
long <- pivot_longer(wide, cols = c(x, y, z),
                     names_to = "group", values_to = "value")
head(long, 6)
# 长表 → 宽表（可逆）
pivot_wider(long, names_from = group, values_from = value)
