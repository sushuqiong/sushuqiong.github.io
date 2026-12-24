library(dplyr)
library(magrittr)
library(jsonlite)
# 读
# res <- fromJSON("api_result.json")
# # API 直接读
# res <- fromJSON("https://api.example.com/data")
# # 写
# write_json(list(name = "测试", values = 1:3), "out.json", pretty = TRUE,
#            auto_unbox = TRUE)
# # 嵌套列表转数据框
# df <- res$results %>% bind_rows()
# # 字段缺失时用 purrr 安全提取
# library(purrr)
# ids <- map_chr(res$items, ~ .x$id %||% NA_character_)
cat("auto_unbox 把单元素向量转成标量而不是数组\n")
