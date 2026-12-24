# 估计某同意率，容许误差 5%，95% 置信
z <- 1.96; p <- .5; e <- .05
n <- z^2 * p * (1 - p) / e^2
ceiling(n)                     # 385 人
# 有限总体校正（总体 5000 人）
N <- 5000
n_adj <- n / (1 + n / N)
ceiling(n_adj)                 # 357
# 两组率比较
power.prop.test(p1 = .3, p2 = .45, power = .8)   # 每组约 163
# 均数比较
power.t.test(delta = .5, sd = 1, power = .8)     # 每组约 64
