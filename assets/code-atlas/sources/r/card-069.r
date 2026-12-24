library(WGCNA); library(pheatmap)
set.seed(69)
n_samples <- 40; n_mod <- 6
MEs <- matrix(rnorm(n_samples * n_mod), n_samples, n_mod,
              dimnames = list(NULL, paste0("ME", c("blue", "brown", "green",
                                                   "grey", "red", "turquoise"))))
trait <- data.frame(Stage = sample(1:3, n_samples, TRUE),
                    Grade = rnorm(n_samples))
moduleTraitCor <- cor(MEs, trait, use = "p")
moduleTraitP <- corPvalueStudent(moduleTraitCor, n_samples)
pheatmap(moduleTraitCor,
         display_numbers = matrix(
           sprintf("%.2f
(p=%.3f)", moduleTraitCor, moduleTraitP),
           nrow = nrow(moduleTraitCor)),
         color = colorRampPalette(c("#3B6FB6", "white", "#C72D2E"))(50),
         main = "模块-性状相关性")
