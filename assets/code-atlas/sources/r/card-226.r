library(stringr)
files <- c("GSM1234_tumor_rep1.fastq.gz", "GSM5678_normal_r2.fastq.gz")
m <- str_match(files, "(GSM\\d+)_([a-z]+)_?(r\\d)?\\.fastq")
colnames(m) <- c("full", "gsm", "type", "rep")
as.data.frame(m)
# 常用模式速查
# \\d+ 数字  [A-Z]+ 大写字母  .*? 非贪婪任意
# ^ 开头  $ 结尾  (a|b) 或  (?=...) 前瞻
