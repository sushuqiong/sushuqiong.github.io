# 推荐结构
# project/
#   project.Rproj        # RStudio 项目
#   data/                # 原始数据（只读，不改）
#   R/                   # 脚本：01_clean.R 02_analysis.R ...
#   output/              # 中间结果（rds、表格）
#   figures/             # 图
# 脚本里用相对路径
# df <- read.csv("data/clinical.csv")
# saveRDS(fit, "output/model.rds")
# ggsave("figures/fig1.png", p)
# here 包更稳：read.csv(here::here("data", "clinical.csv"))
cat("数据目录只读 + 相对路径 + 编号脚本，三个月后自己也能看懂\n")
