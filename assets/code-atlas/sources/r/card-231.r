m <- matrix(1:12, 3, 4)
apply(m, 1, sum)            # 行和
apply(m, 2, mean)           # 列均值
lst <- list(a = 1:3, b = 4:10)
lapply(lst, mean)           # 返回 list
sapply(lst, mean)           # 返回向量（能简化就简化）
vapply(lst, mean, numeric(1))  # 返回向量且类型安全
tapply(mtcars$mpg, mtcars$cyl, mean)  # 按缸数分组求均值
