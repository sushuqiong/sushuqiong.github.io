library(scTenifoldNet)
TARGET_GENE <- 'Cyp1a1'
# 1. scTenifoldNet 构建 WT 网络
# 2. 在计数矩阵中虚拟上调目标基因
# 3. 构建 OE 网络
# 4. manifoldAlignment 对齐两个网络
# 5. dRegulation 计算扰动距离/Z/P/FDR
