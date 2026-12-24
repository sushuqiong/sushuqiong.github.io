library(magrittr)
library(flextable)
thick <- fp_border(color = 'black', width = 2.0)
thin  <- fp_border(color = 'black', width = 1.0)
flextable(df) %>% border_remove() %>%
  hline_top(part = 'header', border = thick) %>%
  hline_bottom(part = 'header', border = thin) %>%
  hline_bottom(part = 'body', border = thick)
