library(magrittr)
library(DBI)
# SQLite（零配置，适合本地分析）
# con <- dbConnect(RSQLite::SQLite(), "mydata.db")
# dbListTables(con)
# df <- dbGetQuery(con, "SELECT * FROM expr WHERE gene = 'TP53'")
# # dplyr 风格：不写 SQL
# library(dplyr)
# tbl(con, "expr") %>% filter(gene == "TP53") %>% collect()
# # 写入
# dbWriteTable(con, "results", res_df, overwrite = TRUE)
# dbDisconnect(con)                       # 用完断开
cat("collect() 之前所有操作都在数据库端执行，不占本地内存\n")
