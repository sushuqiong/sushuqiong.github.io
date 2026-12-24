library(ggstats); library(ggplot2); library(dplyr)
set.seed(2026)
n <- 600
items <- c("Q1", "Q2", "Q3")
answers <- c("非常不同意", "不同意", "一般", "同意", "非常同意")
df <- data.frame(track = factor(sample(c("全程直播", "混合式", "自主录播"), n, TRUE,
                                       prob = c(.35, .4, .25))))
for (q in items) df[[q]] <- sample(1:5, n, TRUE, prob = c(.08, .14, .26, .34, .18))
df[items] <- lapply(df[items], function(x)
  factor(x, levels = 1:5, labels = answers, ordered = TRUE))
pal5 <- colorRampPalette(c("#B2182B", "#EF8A62", "#F7F7F7", "#92C5DE", "#2166AC"))(5)
gglikert_stacked(df, include = all_of(items), y = ".question",
                 labels_size = 2.9, labels_hide_below = .06) +
  facet_grid(cols = vars(track)) +
  scale_fill_manual(values = setNames(pal5, answers)) +
  labs(x = NULL, y = NULL) +
  theme_minimal() + theme(legend.position = "bottom", legend.title = element_blank(),
                          strip.text = element_text(face = "bold"))
