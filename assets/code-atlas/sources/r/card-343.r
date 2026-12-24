# 读 GBK 编码的文件（老 Excel 导出常见）
# df <- read.csv("old.csv", fileEncoding = "GBK")
# df <- readr::read_csv("old.csv", locale = readr::locale(encoding = "GBK"))
# # 写出给 Windows Excel 用户：带 BOM 的 UTF-8
# write.csv(df, "out.csv", fileEncoding = "UTF-8")   # Excel 打开仍可能乱
# readr::write_excel_csv(df, "out.csv")              # 带 BOM, Excel 直接不乱
# # 字符串转码
# iconv("涓枃", from = "UTF-8", to = "GBK")
cat("RStudio 右下角能看到当前文件编码；统一 UTF-8 是最省心的方案\n")
