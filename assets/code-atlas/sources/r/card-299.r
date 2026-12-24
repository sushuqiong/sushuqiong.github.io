library(WGCNA); library(ggplot2); library(patchwork)
set.seed(52)
n <- 80
traits <- c("T 分期", "N 分期", "病理分级", "生存状态", "免疫评分")
MEs <- matrix(rnorm(n * 5), n, 5, dimnames = list(NULL, paste0("ME", 1:5)))
TR <- matrix(rnorm(n * length(traits)), n, dimnames = list(NULL, traits))
TR[, 1] <- MEs[, 2] * .7 + rnorm(n, 0, .5)
cm <- cor(MEs, TR)
h <- expand.grid(Module = rownames(cm), Trait = colnames(cm),
                 stringsAsFactors = FALSE)
h$r <- as.vector(cm)
p1 <- ggplot(h, aes(Trait, Module, fill = r)) +
  geom_tile(colour = "white", linewidth = .8) +
  geom_text(aes(label = sprintf("%.2f", r)), size = 2.6, colour = "grey15") +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0) +
  labs(x = NULL, y = NULL, fill = "cor") +
  theme_minimal(base_size = 9) +
  theme(panel.grid = element_blank(), axis.text.x = element_text(angle = 35, hjust = 1))
mm <- runif(400, 0, 1)
gs <- .7 * mm + rnorm(400, 0, .3)
p2 <- ggplot(data.frame(MM = mm, GS = gs), aes(MM, GS)) +
  geom_point(colour = "#3c6e9e", alpha = .6, size = 1) +
  geom_smooth(method = "lm", formula = y ~ x, colour = "#c4713f", se = FALSE) +
  labs(x = "模块成员度 MM", y = "基因显著性 GS") +
  theme_classic(base_size = 9)
p1 + p2 + plot_layout(widths = c(1, 1))
