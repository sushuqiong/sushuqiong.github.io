library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
set.seed(621)
modules <- c("turquoise", "blue", "brown", "yellow", "green",
             "red", "black", "pink", "magenta", "grey")
traits <- c("肿瘤分期", "生存时间", "免疫评分", "年龄", "复发")
r_m <- matrix(runif(50, -.5, .5), nrow = 10, dimnames = list(modules, traits))
r_m["blue", "肿瘤分期"] <- .72; r_m["green", "免疫评分"] <- .65
r_m["red", "复发"] <- .58; r_m["brown", "生存时间"] <- -.62
p_m <- matrix(runif(50, .001, .4), nrow = 10, dimnames = dimnames(r_m))
p_m[abs(r_m) > .55] <- 5e-4
hm <- as.data.frame(r_m) %>% mutate(Module = rownames(.)) %>%
  pivot_longer(-Module, names_to = "Trait", values_to = "r") %>%
  left_join(as.data.frame(p_m) %>% mutate(Module = rownames(.)) %>%
              pivot_longer(-Module, names_to = "Trait", values_to = "P"),
            by = c("Module", "Trait")) %>%
  mutate(Module = factor(Module, levels = modules),
         lab = sprintf("%.2f\n(%.3f)", r, P))
mod_col <- c("turquoise" = "#40B5AD", "blue" = "#3c6e9e", "brown" = "#8B5A3C",
             "yellow" = "#B89A1F", "green" = "#3E7A55", "red" = "#b25b4b",
             "black" = "grey25", "pink" = "#C77E96", "magenta" = "#A0558F", "grey" = "grey55")
ggplot(hm, aes(Trait, Module, fill = r)) +
  geom_tile(colour = "white", linewidth = .6) +
  geom_text(aes(label = lab), size = 2.8, lineheight = .95) +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, limits = c(-1, 1), name = "相关系数 r") +
  theme_minimal() +
  theme(axis.text.y = element_text(colour = mod_col[modules]),
        panel.grid = element_blank(), axis.title = element_blank())
