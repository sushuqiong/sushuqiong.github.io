library(openxlsx)
# wb <- createWorkbook()
# addWorksheet(wb, "差异基因")
# writeData(wb, "差异基因", deg_df)
# addWorksheet(wb, "富集结果")
# writeData(wb, "富集结果", go_res)
# # 样式：表头加粗填充
# hs <- createStyle(textDecoration = "bold", fgFill = "#DDEBF7")
# writeData(wb, "差异基因", deg_df, headerStyle = hs)
# # 条件格式：P < 0.05 标红
# conditionalFormatting(wb, "差异基因", cols = 5, rows = 2:1000,
#                       rule = "<0.05", style = createStyle(fontColour = "#C00000"))
# saveWorkbook(wb, "results.xlsx", overwrite = TRUE)
cat("openxlsx 不依赖 Java（比 XLConnect 省心）；writexl 适合纯数据快速导出\n")
