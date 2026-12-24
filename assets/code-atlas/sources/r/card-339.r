library(readr)
# df <- read_csv("data.csv")              # 自动推断列类型
# # 指定列类型（防止 ID 被科学计数法毁掉）
# df <- read_csv("data.csv",
#   col_types = cols(patient_id = col_character(),
#                    value = col_double()))
# # 大文件只读部分列
# df <- read_csv("big.csv", col_select = c("id", "gene", "value"))
# # 分块读超大文件
# read_csv_chunked("huge.csv", DataFrameCallback$new(process), chunk_size = 1e5)
cat("write_csv 写出 UTF-8 无 BOM；给 Excel 用户用 write_excel_csv\n")
