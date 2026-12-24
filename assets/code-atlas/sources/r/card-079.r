library(SingleR); library(celldex)
ref <- HumanPrimaryCellAtlasData()
pred <- SingleR(GetAssayData(seu, layer = 'data'),
                ref = ref, labels = ref$label.main)
seu$celltype <- pred$labels
