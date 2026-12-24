seu[['percent.mt']] <- PercentageFeatureSet(seu, pattern = '^MT-')
VlnPlot(seu, features = c('nFeature_RNA', 'nCount_RNA', 'percent.mt'), ncol = 3)
seu <- subset(seu, subset = nFeature_RNA > 200 &
                         nFeature_RNA < 6000 & percent.mt < 15)
