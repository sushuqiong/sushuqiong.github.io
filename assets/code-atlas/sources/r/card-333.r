# 初始化：在项目根目录
# renv::init()           # 扫描代码，记录当前包版本到 renv.lock
# # 装新包后更新锁文件
# renv::snapshot()
# # 换电脑/协作：一键恢复全部包
# renv::restore()
# # 查看状态
# renv::status()
cat("renv.lock 进 git，包环境就能跟着代码走\n")
