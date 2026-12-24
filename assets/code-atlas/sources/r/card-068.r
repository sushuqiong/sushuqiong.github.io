library(WGCNA)
net <- blockwiseModules(datExpr, power = 6, TOMType = 'unsigned',
                        minModuleSize = 30, mergeCutHeight = 0.25)
table(net$colors)
