library(dplyr)
a <- data.frame(id = 1:4, x = c("a", "b", "c", "d"))
b <- data.frame(id = c(2, 3, 5), y = c("p", "q", "r"))
inner_join(a, b, by = "id")   # 只留两边都有: id 2,3
left_join(a, b, by = "id")    # 保留 a 全部, 缺的补 NA
full_join(a, b, by = "id")    # 两边全集: id 1-5
anti_join(a, b, by = "id")    # a 有而 b 没有: id 1,4
semi_join(a, b, by = "id")    # a 中 id 在 b 出现的行(不带 b 的列)
