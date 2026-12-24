library(magrittr)
# library(CellChat)
# cc <- createCellChat(seu, group.by = "cell_type")
# cc@DB <- CellChatDB.human
# cc <- subsetData(cc) %>% identifyOverExpressedGenes() %>%
#       identifyOverExpressedInteractions()
# cc <- computeCommunProb(cc) %>% filterCommunication(min.cells = 10) %>%
#       computeCommunProbPathway() %>% aggregateNet()
# netVisual_circle(cc@net$count)                  # 通讯次数网络
# netVisual_bubble(cc, sources.use = 3, targets.use = 1:8)  # 气泡图
cat("min.cells = 10 过滤细胞数太少的类型\n")
