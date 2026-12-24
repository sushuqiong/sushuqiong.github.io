# library(psych)
# set.seed(71)
# n <- 400
# latent <- rnorm(n)
# items <- data.frame(lapply(1:6, function(i)
#   round(latent * .8 + rnorm(n, 0, .6) + 3)))
# items[] <- lapply(items, function(x) pmin(pmax(x, 1), 5))  # 截断到 1-5
# a <- psych::alpha(items)
# a$total$raw_alpha              # 总 α
# a$alpha.drop                   # 删某题后的 α（找拖后腿的题）
cat("α > 0.9 可能题目重复冗余；删题后 α 上升说明该题不一致\n")
