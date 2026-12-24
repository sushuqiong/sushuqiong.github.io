library(magrittr)
library(tidyplots)
set.seed(52)
metabolic_df <- data.frame(
  fasting_glucose = rnorm(120, 110, 25),
  triglyceride    = rnorm(120, 140, 45),
  care_setting    = sample(c("门诊", "住院"), 120, TRUE))

tidyplot(metabolic_df, x = fasting_glucose, y = triglyceride,
         colour = care_setting, width = 8.2, height = 6.1, unit = "in") %>%
  add_data_points(size = 1.2, alpha = .7) %>%
  add_curve_fit(method = "lm", se = FALSE) %>%
  add_reference_lines(x = 126, y = 150) %>%
  adjust_title("门诊与住院患者血糖-甘油三酯关系") %>%
  adjust_x_axis_title("空腹血糖 (mg/dL)") %>%
  adjust_y_axis_title("甘油三酯 (mg/dL)") %>%
  theme_minimal_xy()
