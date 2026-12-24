library(magrittr)
library(tibble)
df <- data.frame(gene = c("A", "B"), s1 = 1:2, s2 = 3:4)
m <- column_to_rownames(df, "gene")     # gene 列变成行名
df2 <- rownames_to_column(m, "gene")    # 行名变回列
# 处理重复基因名：先聚合再转
library(dplyr)
df_dup <- data.frame(gene = c("A", "A", "B"), s1 = 1:3)
df_dup %>% group_by(gene) %>% summarise(s1 = max(s1), .groups = "drop") %>%
  column_to_rownames("gene")
