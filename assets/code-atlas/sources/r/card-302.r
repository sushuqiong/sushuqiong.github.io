# 建网一次，反复使用
# net <- blockwiseModules(dat, power = 6, ...)
# MEs <- moduleEigengenes(dat, colors = net$colors)$eigengenes
# saveRDS(list(net = net, MEs = MEs), "wgcna_result.rds")
# res <- readRDS("wgcna_result.rds")
# 新性状直接算模块-性状相关
# cor(res$MEs, new_trait)
# 模块稳定性评估
# modulePreservation() 或 NetRep 包做跨队列验证
cat("保存 net + MEs 两个对象即可覆盖绝大多数二次分析\n")
