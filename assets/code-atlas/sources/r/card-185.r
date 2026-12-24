library(ggplot2); library(dplyr); library(patchwork)
set.seed(331)
n <- 180
d <- data.frame(id = 1:n)
d$risk <- sort(rnorm(n))
d$grp <- ifelse(d$risk > median(d$risk), "高风险", "低风险")
d$time <- rexp(n, rate = exp(-2.2 + .8 * d$risk))
d$status <- rbinom(n, 1, plogis(-.2 + .7 * d$risk))
p1 <- ggplot(d, aes(id, risk, colour = grp)) +
  geom_point(size = 1.1) +
  geom_vline(xintercept = sum(d$grp == "低风险"), linetype = "22", colour = "grey45") +
  scale_colour_manual(values = c("低风险" = "#3c6e9e", "高风险" = "#c4713f")) +
  labs(y = "风险评分") + theme_classic() +
  theme(axis.text.x = element_blank(), axis.title.x = element_blank(),
        legend.position = "top", legend.title = element_blank())
p2 <- ggplot(d, aes(id, time, colour = status == 1)) +
  geom_point(size = 1) +
  geom_vline(xintercept = sum(d$grp == "低风险"), linetype = "22", colour = "grey45") +
  scale_colour_manual(values = c("FALSE" = "#8f959b", "TRUE" = "#c4713f"),
                      labels = c("存活", "死亡")) +
  labs(y = "生存时间 (月)") + theme_classic() +
  theme(axis.text.x = element_blank(), axis.title.x = element_blank(),
        legend.position = "top", legend.title = element_blank())
p1 / p2
