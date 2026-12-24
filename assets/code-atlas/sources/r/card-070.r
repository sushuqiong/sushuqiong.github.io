kME <- signedKME(datExpr, net$MEs)
hub <- rownames(kME)[order(kME[, 'MEturquoise'], decreasing = TRUE)][1:20]
