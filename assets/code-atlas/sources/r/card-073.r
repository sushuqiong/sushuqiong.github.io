seu <- SetDatExpr(seu, group.by = 'cell_type', group_name = 'Microglia')
seu <- TestSoftPowers(seu, networkType = 'signed')
seu <- ConstructNetwork(seu, soft_power = 6, overwrite_tom = TRUE)
seu <- ModuleEigengenes(seu)
