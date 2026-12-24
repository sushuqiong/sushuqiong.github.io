library(magrittr)
library(forcats); library(dplyr)
g <- factor(c("II", "I", "III", "I", "II", "IV"))
fct_relevel(g, "I", "II", "III", "IV")          # 手动定序
df <- data.frame(gene = c("TP53", "MYC", "EGFR", "X1", "X2"),
                 fc = c(2.1, 1.8, 1.5, 0.2, 0.1))
df %>% mutate(gene = fct_reorder(gene, fc))     # 按 fc 排序（画图用）
df %>% mutate(gene = fct_lump_min(gene, min = 2, other_level = "其他"))
