import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
from scipy import stats
from itertools import combinations
# 1. 随机种子
np.random.seed(123)
# 2. 虚构数据
control = np.array([48, 52, 50, 47, 53, 49, 51, 46, 54, 50, 52, 49, 48, 51, 47, 53, 50, 49, 52, 48])
treat_a = np.array([55, 58, 57, 54, 60, 56, 59, 55, 61, 57, 58, 56, 55, 60, 57, 59, 58, 56, 57, 60])
treat_b = np.array([63, 66, 64, 62, 67, 65, 68, 64, 69, 66, 65, 63, 67, 68, 64, 66, 65, 67, 69, 64])
labels = ["Control", "Treatment A", "Treatment B"]
data = [control, treat_a, treat_b]
# 3. 颜色方案
COLOR_SCHEMES = {
    1: {
        'colors': ['#FFD166', '#118AB2', '#EF476F'], 'fill':   ['#FFE8B2', '#88C4D8', '#F7A3B7'],
        'dark':   ['#CCA751', '#0D6E8E', '#BF3858']
    }
}
scheme_id = 1
scheme = COLOR_SCHEMES.get(scheme_id, COLOR_SCHEMES[1])
colors = scheme['colors']
fill_colors = scheme['fill']
dark_colors = scheme['dark']
# 4. 显著性符号函数
def get_significance_label(p):
    if p < 0.001:
        return '***'
    elif p < 0.01:
        return '**'
    elif p < 0.05:
        return '*'
    else:
        return 'ns'
# 5. 绘图函数
def plot_raincloud(data, labels):
    fig, ax = plt.subplots(figsize=(8, 6))
    x_positions = np.arange(len(labels))
    # 抖动散点
    for i, d in enumerate(data):
        x_jitter = np.random.normal(loc=x_positions[i] - 0.12, scale=0.03, size=len(d))
        ax.scatter(x_jitter, d, s=80, color=colors[i], edgecolor='white', linewidth=1.0, alpha=0.95, zorder=3)
    # 箱线图
    box = ax.boxplot(data, positions=x_positions, widths=0.10, patch_artist=True, showfliers=True,
        medianprops=dict(color='black', linewidth=1.8), whiskerprops=dict(color='#333333', linewidth=1.2),
        capprops=dict(color='#333333', linewidth=1.2),
        flierprops=dict(marker='o', markerfacecolor='#222222', markeredgecolor='none', markersize=7, alpha=0.8))
    for i, patch in enumerate(box['boxes']):
        patch.set_facecolor(fill_colors[i])
        patch.set_edgecolor(dark_colors[i])
        patch.set_linewidth(1.3)
    # 小提琴图（右半边）
    violins = ax.violinplot(data, positions=x_positions + 0.18, showmeans=False, showmedians=False,
        showextrema=False, widths=0.42)
    for i, pc in enumerate(violins['bodies']):
        pc.set_facecolor(fill_colors[i])
        pc.set_edgecolor(dark_colors[i])
        pc.set_alpha(1.0)
        pc.set_linewidth(1.0)
        # 只保留右半边
        path = pc.get_paths()[0]
        vertices = path.vertices
        center = x_positions[i] + 0.18
        vertices[:, 0] = np.clip(vertices[:, 0], center, np.inf)
    # 显著性检验与标注
    pairs = list(combinations(range(len(data)), 2))
    global_max = max(np.max(d) for d in data)
    global_min = min(np.min(d) for d in data)
    y_range = global_max - global_min
    line_height = y_range * 0.04
    base_y = global_max + y_range * 0.08
    for idx, (i, j) in enumerate(pairs):
        x1 = x_positions[i]
        x2 = x_positions[j]
        # t 检验
        stat, p_value = stats.ttest_ind(data[i], data[j])
        sig_text = get_significance_label(p_value)
        y_top = base_y + idx * y_range * 0.12
        ax.plot([x1, x1, x2, x2], [y_top - line_height, y_top, y_top, y_top - line_height], lw=1.4, c='black')
        ax.text((x1 + x2) / 2, y_top + line_height * 0.15, sig_text, ha='center', va='bottom',
            color='black', fontsize=12, fontweight='bold')
    # 坐标轴与主题美化
    top_y = base_y + y_range * 0.12 * (len(pairs) - 1)
    ax.set_xticks(x_positions)
    ax.set_xticklabels(labels, fontsize=12)
    ax.set_ylabel("Measurement Value", fontsize=13)
    ax.set_title("Raincloud Plot", fontsize=15, fontweight='bold')
    ax.tick_params(axis='both', which='major', labelsize=11, width=1.3, length=5)
    ax.spines['top'].set_visible(False)
    ax.spines['right'].set_visible(False)
    ax.spines['left'].set_linewidth(1.3)
    ax.spines['bottom'].set_linewidth(1.3)
    ax.set_ylim(global_min - y_range * 0.08, top_y + y_range * 0.20)
    plt.tight_layout()
    plt.savefig("python-raincloud.png", dpi=300, bbox_inches="tight")
    plt.close(fig)
# 6. 执行
if __name__ == '__main__':
    plot_raincloud(data, labels)
