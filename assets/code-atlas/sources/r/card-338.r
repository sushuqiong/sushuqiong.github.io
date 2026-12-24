library(dplyr)
library(magrittr)
# library(ALDEx2)
# x <- aldex.clr(otu_counts, conds)         # CLR 变换
# res <- aldex.ttest(x, conds)              # 检验
# res <- aldex.effect(x, conds)             # 效应量
# # ANCOM-BC（同时给丰度校正）
# library(ANCOMBC)
# out <- ancombc2(data = ps, formula = "Group", p_adj_method = "BH")
# out$res %>% select(taxon, lfc_Group, q_Group)
cat("构成数据的 t 检验会产生假阳性，必须用组成数据分析方法\n")
