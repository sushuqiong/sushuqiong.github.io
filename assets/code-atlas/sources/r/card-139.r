library(ggplot2)
library(ggwordcloud)
set.seed(121)
words <- data.frame(
  word = c("免疫浸润", "单细胞", "预后模型", "富集分析", "机器学习", "肿瘤微环境", "铜死亡",
           "乳酸化", "空间转录组", "孟德尔随机化", "WGCNA", "LASSO", "列线图", "ROC 曲线",
           "差异表达", "通路富集", "CAF", "TMB", "免疫检查点", "甲基化", "ceRNA", "自噬",
           "铁死亡", "焦亡", "肠道菌群", "蛋白互作", "药物预测", "泛癌分析", "单基因分析", "亚型分型"),
  freq = c(96, 91, 88, 84, 80, 77, 74, 70, 67, 64, 61, 58, 55, 52, 50, 47, 45, 42, 40, 38,
           36, 33, 31, 29, 27, 25, 23, 21, 19, 17))
words$angle <- ifelse(runif(nrow(words)) < .35, 90, 0)
ggplot(words, aes(label = word, size = freq, colour = freq, angle = angle)) +
  geom_text_wordcloud_area(rm_outside = TRUE, eccentricity = 1) +
  scale_size_area(max_size = 24) +
  scale_colour_gradientn(colours = c("#9dbfd8", "#3c6e9e", "#1f3e5c")) +
  labs(title = "生信研究高频主题词云") +
  theme_void() +
  theme(plot.title = element_text(face = "bold", size = 15, hjust = .5),
        legend.position = "none")
