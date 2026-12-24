library(pROC); library(ggplot2); library(dplyr)
set.seed(33)
n <- 400
outcome <- rbinom(n, 1, .45)
pred_clinical <- rnorm(n, ifelse(outcome == 1, .4, -.1), 1)
pred_combined <- pred_clinical + rnorm(n, ifelse(outcome == 1, .7, 0), .6)
roc1 <- roc(outcome, pred_clinical, quiet = TRUE)
roc2 <- roc(outcome, pred_combined, quiet = TRUE)
roc_to_df <- function(r, m) {
  data.frame(fpr = 1 - r$specificities, tpr = r$sensitivities,
             model = sprintf("%s (AUC=%.3f)", m, as.numeric(auc(r))))
}
ggplot(bind_rows(roc_to_df(roc1, "临床模型"),
                 roc_to_df(roc2, "联合模型")),
       aes(fpr, tpr, colour = model)) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", colour = "grey70") +
  geom_line(linewidth = .9) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f")) +
  coord_equal() +
  labs(x = "1 - 特异度", y = "灵敏度", colour = NULL) +
  theme_classic()
