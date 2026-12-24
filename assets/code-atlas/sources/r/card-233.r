library(magrittr)
set.seed(233)
library(dplyr)
df <- data.frame(sex = rep(c("M", "F"), 50),
                 stage = sample(c("I", "II", "III"), 100, TRUE),
                 age = rnorm(100, 60, 10),
                 crp = abs(rnorm(100, 15, 8)))
df %>%
  group_by(sex, stage) %>%
  summarise(n = n(),
            age_m = mean(age),
            crp_md = median(crp),
            crp_iqr = IQR(crp),
            .groups = "drop") %>%
  arrange(sex, stage)
