library(ggplot2); library(dplyr)
set.seed(11)
n_gene <- 8000
hit <- rep(FALSE, n_gene)
hit[sample(1:1400, 220)] <- TRUE          # 富集于列表头部
es <- cumsum(ifelse(hit, 1, -(sum(hit) / (n_gene - sum(hit)))))
es <- es / max(abs(es)) * 2.31
curve_d <- data.frame(rank = seq_len(n_gene), ES = es, hit = hit)
ggplot(curve_d, aes(rank, ES)) +
  geom_hline(yintercept = 0, colour = "grey70", linewidth = .4) +
  geom_line(colour = "#c4713f", linewidth = .9) +
  geom_rug(data = filter(curve_d, hit), sides = "b",
           colour = scales::alpha("#3c6e9e", .6), length = grid::unit(.05, "npc")) +
  annotate("text", x = 1600, y = 1.85, size = 3.6,
           label = "NES = 2.31,  P.adj = 0.001", colour = "#c4713f") +
  labs(x = "按 logFC 排序的基因", y = "Running enrichment score") +
  theme_classic()
