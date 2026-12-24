library(magrittr)
library(ggplot2); library(dplyr)
set.seed(271)
chr_len <- c(248, 242, 198, 190, 181, 170, 159, 145, 138, 133,
             135, 133, 114, 107, 101, 90, 83, 80, 58, 64, 46, 50)
df <- do.call(rbind, lapply(seq_along(chr_len), function(i) {
  n <- round(chr_len[i] * 3)
  data.frame(CHR = i, BP = seq_len(n) / n, P = runif(n, 1e-4, 1))
}))
pk <- df$CHR == 3 & abs(df$BP - .42) < .006
df$P[pk] <- 10^(-runif(sum(pk), 8, 14))
off <- c(0, cumsum(chr_len))[seq_along(chr_len)]
df <- df %>% mutate(neglog = -log10(P),
                    col = ifelse(CHR %% 2 == 1, "odd", "even"),
                    pos = BP * chr_len[CHR] + off[CHR])
mid <- off + chr_len / 2
lab_chr <- ifelse(seq_along(chr_len) %% 2 == 1, seq_along(chr_len), "")
ggplot(df, aes(pos, neglog, colour = col)) +
  geom_point(size = .45, alpha = .7) +
  geom_hline(yintercept = -log10(5e-8), linetype = "22", colour = "#c0392b") +
  scale_colour_manual(values = c(odd = "#3c6e9e", even = "#a8bcc9")) +
  scale_x_continuous(breaks = mid, labels = lab_chr, expand = c(.004, .004)) +
  labs(x = "染色体", y = expression(-log[10] * P)) +
  theme_classic(base_size = 12) + theme(legend.position = "none")
