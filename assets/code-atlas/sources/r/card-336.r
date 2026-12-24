f <- function(x) g(x) + 1
g <- function(x) x / "a"
tryCatch(f(1:3), error = function(e) message("捕获: ", e$message))
# 1 看出错调用栈
# traceback()
# 2 单步调试
# debug(g); f(1:3)          # 进入 g 逐步执行
# undebug(g)
# 3 出错时进入现场
# options(error = recover); f(1:3)
# 4 打印中间变量
f2 <- function(x) { message("x 类型: ", class(x)); x / 2 }
