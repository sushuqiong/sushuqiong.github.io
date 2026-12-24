library(purrr)
library(magrittr)
library(readxl)
# excel_sheets("report.xlsx")             # 先看有哪些表
# df <- read_excel("report.xlsx", sheet = "结果", skip = 2)
# # 批量读所有 sheet
# all <- excel_sheets("report.xlsx") %>%
#   set_names() %>%
#   map(~ read_excel("report.xlsx", sheet = .x))
# # 合并列结构一致的多个 sheet
# library(dplyr)
# combined <- bind_rows(all, .id = "sheet")
cat("skip 跳过表头说明；col_names = FALSE 处理无表头文件\n")
