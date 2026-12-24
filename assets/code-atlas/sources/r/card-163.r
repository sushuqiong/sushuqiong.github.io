library(magrittr)
library(ggplot2); library(packcircles); library(dplyr)
set.seed(211)
df <- data.frame(
  Group = rep(c("免疫", "增殖", "代谢", "转移"), c(6, 5, 5, 4)),
  Term  = c("T cell", "B cell", "NK", "Macrophage", "Neutrophil", "DC",
            "Cell cycle", "DNA repair", "Mitosis", "Apoptosis", "Senescence",
            "Glycolysis", "OXPHOS", "Lipid", "Amino acid", "Hypoxia",
            "EMT", "Invasion", "Angiogenesis", "Adhesion"))
df$N <- round(runif(nrow(df), 10, 90))
pack <- circleProgressiveLayout(df$N, sizetype = "area")
df <- cbind(df, pack)
verts <- circleLayoutVertices(pack, npoints = 60) %>% mutate(Group = df$Group[id])
ggplot() +
  geom_polygon(data = verts, aes(x, y, group = id, fill = Group),
               colour = "white", alpha = .9) +
  geom_text(data = df, aes(x, y, label = Term, size = N), colour = "white", fontface = "bold") +
  scale_size_continuous(range = c(2.2, 3.6), guide = "none") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227")) +
  coord_equal() + theme_void() +
  theme(legend.position = "bottom", legend.title = element_blank())
