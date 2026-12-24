library(dplyr)
library(plyr)     # plyr 后加载会覆盖 dplyr 的部分函数
conflicts(detail = TRUE)         # 查看所有被覆盖的函数
dplyr::mutate(mtcars, ratio = mpg / wt)   # 用 :: 显式指定包
# 查看某函数当前来自哪个包
environmentName(environment(mutate))
