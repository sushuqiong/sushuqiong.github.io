library(GSVA)
score <- gsva(as.matrix(expr),
              list(celltype = marker_genes),
              method = 'ssgsea')
