library(stringr)
x <- c("Sample_01_Tumor", "Sample_02_Normal", "QC_03")
str_detect(x, "Tumor")               # 是否匹配: TRUE FALSE FALSE
str_extract(x, "\\d+")             # 提取数字: "01" "02" "03"
str_replace(x, "Sample", "S")        # 替换第一个匹配
str_split(x, "_", simplify = TRUE)   # 拆成矩阵
str_pad(1:3, 3, pad = "0")           # 补零: "001" "002" "003"
str_to_title("tumor tissue")         # "Tumor Tissue"
