import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from matplotlib.colors import LinearSegmentedColormap, ListedColormap
from scipy.stats import spearmanr
def p_to_stars(p):
    if p < 0.001:
        return "***"
    if p < 0.01:
        return "**"
    if p < 0.05:
        return "*"
    return ""
np.random.seed(20260712)
out_png = "medical-spearman-heatmap.png"
out_csv = "medical-spearman-virtual-data.csv"
# ------------------------- 1. Simulated medical data -------------------------
n = 96
risk = np.random.normal(size=n)
inflam = 0.65 * risk + np.random.normal(scale=0.75, size=n)
renal = 0.45 * risk + 0.35 * inflam + np.random.normal(scale=0.85, size=n)
noise = lambda s=1: np.random.normal(scale=s, size=n)
clinical = pd.DataFrame({
    "Age": 54 + 6 * noise(),
    "BMI": 25 + 2.6 * risk + 0.8 * noise(),
    "Waist": 86 + 6.5 * risk + 2.5 * noise(),
    "HbA1c": 5.7 + 0.55 * risk + 0.18 * noise(),
    "FPG": 5.5 + 0.72 * risk + 0.28 * noise(),
    "HOMA-IR": 2.0 + 0.95 * risk + 0.35 * noise(),
    "TG": 1.45 + 0.46 * risk + 0.20 * noise(),
    "HDL-C": 1.35 - 0.26 * risk + 0.14 * noise(),
    "LDL-C": 2.75 + 0.34 * risk + 0.22 * noise(),
    "SBP": 124 + 8.0 * risk + 4.0 * noise(),
    "eGFR": 94 - 8.0 * renal - 2.0 * noise(),
    "ALT": 22 + 5.6 * risk + 3.0 * noise(),
    "hsCRP": 1.2 + 0.95 * inflam + 0.30 * noise(),
    "IL-6": 2.0 + 1.15 * inflam + 0.45 * noise(),
    "UACR": 9 + 6.0 * renal + 2.4 * noise(),
})
features = pd.DataFrame({
    "Bifidobacterium": 8.2 - 1.00 * risk - 0.45 * inflam + noise(1.10),
    "Akkermansia": 6.8 - 0.95 * risk - 0.35 * inflam + noise(1.10),
    "Faecalibacterium": 9.5 - 1.10 * inflam - 0.45 * risk + noise(1.00),
    "Roseburia": 7.6 - 0.85 * risk - 0.35 * inflam + noise(1.00),
    "Blautia": 7.0 - 0.55 * risk + noise(1.15),
    "Escherichia": 4.5 + 0.95 * inflam + 0.45 * risk + noise(1.10),
    "Klebsiella": 4.2 + 0.90 * inflam + 0.35 * renal + noise(1.15),
    "Enterococcus": 4.9 + 0.70 * risk + 0.60 * inflam + noise(1.15),
    "Streptococcus": 5.2 + 0.65 * inflam + 0.45 * risk + noise(1.20),
    "Collinsella": 5.4 + 0.75 * risk + noise(1.15),
    "Adiponectin": 10.5 - 0.85 * risk - 0.25 * inflam + noise(1.05),
    "Leptin": 7.6 + 1.00 * risk + 0.25 * inflam + noise(1.00),
    "TNF-alpha": 3.6 + 0.85 * inflam + 0.25 * risk + noise(0.95),
    "MCP-1": 4.1 + 0.75 * inflam + 0.30 * renal + noise(1.00),
    "Cystatin C": 0.9 + 0.32 * renal + 0.18 * noise(),
    "NT-proBNP": 90 + 20 * renal + 20 * noise(),
    "Albumin": 42 - 1.05 * inflam - 0.45 * renal + noise(1.10),
    "Ferritin": 120 + 24 * inflam + 12 * risk + 20 * noise(),
})
data = pd.concat([clinical, features], axis=1)
data.to_csv(out_csv, index=False, encoding="utf-8-sig")
# ------------------------- 2. Spearman correlation ---------------------------
row_vars = list(features.columns)
col_vars = list(clinical.columns)
corr = pd.DataFrame(index=row_vars, columns=col_vars, dtype=float)
pvals = corr.copy()
for r in row_vars:
    for c in col_vars:
        rho, p = spearmanr(data[r], data[c])
        corr.loc[r, c] = rho
        pvals.loc[r, c] = p
# ------------------------- 3. Plot ------------------------------------------
row_groups = (
    ["Protective microbes"] * 5
    + ["Opportunistic microbes"] * 5
    + ["Immune and organ markers"] * 8
)
group_names = list(dict.fromkeys(row_groups))
group_id = np.array([group_names.index(g) for g in row_groups])[:, None]

heat_cmap = LinearSegmentedColormap.from_list(
    "teal_white_gold", ["#149C8C", "#F7F7F2", "#F3BD45"]
)
ann_cmap = ListedColormap(["#8ED3C7", "#F7A6A6", "#A9B5E8"])
fig = plt.figure(figsize=(11.5, 9.2), dpi=180)
gs = fig.add_gridspec(
    2, 2,
    width_ratios=[1.15, 8.2],
    height_ratios=[0.82, 8.0],
    wspace=0.025,
    hspace=0.22,
)
ax_bar = fig.add_subplot(gs[0, 1])
ax_ann = fig.add_subplot(gs[1, 0])
ax = fig.add_subplot(gs[1, 1])
im = ax.imshow(corr.values, cmap=heat_cmap, vmin=-1, vmax=1, aspect="auto")
ax.set_xticks(np.arange(len(col_vars)))
ax.set_xticklabels(col_vars, rotation=90, fontsize=9)
ax.set_yticks(np.arange(len(row_vars)))
ax.set_yticklabels(row_vars, fontsize=9)
ax.yaxis.tick_right()
ax.tick_params(length=0)
ax.set_xticks(np.arange(-0.5, len(col_vars), 1), minor=True)
ax.set_yticks(np.arange(-0.5, len(row_vars), 1), minor=True)
ax.grid(which="minor", color="white", linewidth=1.5)
for spine in ax.spines.values():
    spine.set_visible(False)
for i, r in enumerate(row_vars):
    for j, c in enumerate(col_vars):
        stars = p_to_stars(pvals.loc[r, c])
        if stars:
            ax.text(j, i, stars, ha="center", va="center",
                    color="#222222", fontsize=7.5, fontweight="bold")
ax_ann.imshow(group_id, cmap=ann_cmap, aspect="auto")
ax_ann.set_xticks([])
ax_ann.set_yticks([])
for spine in ax_ann.spines.values():
    spine.set_visible(False)
start = 0
for g in group_names:
    size = row_groups.count(g)
    center = start + (size - 1) / 2
    ax_ann.text(0, center, g, rotation=90, ha="center", va="center",
                fontsize=9, fontweight="bold", color="#333333")
    if start > 0:
        ax.axhline(start - 0.5, color="white", linewidth=3)
        ax_ann.axhline(start - 0.5, color="white", linewidth=3)
    start += size
cbar = fig.colorbar(im, cax=ax_bar, orientation="horizontal")
cbar.set_ticks(np.linspace(-1, 1, 9))
cbar.ax.tick_params(labelsize=9, length=0, pad=5)
cbar.outline.set_visible(False)
ax_bar.set_title("Spearman correlation coefficient", fontsize=11, fontweight="bold", pad=8)
fig.suptitle(
    "Virtual medical correlation heatmap",
    fontsize=17,
    fontweight="bold",
    y=0.985,
)
fig.text(
    0.5, 0.945,
    "Simulated clinical indicators vs. microbiome and biomarker features; stars show nominal p-values",
    ha="center",
    fontsize=9.5,
    color="#555555",
)
fig.text(
    0.985, 0.015,
    "* p < 0.05   ** p < 0.01   *** p < 0.001   |   Virtual data only",
    ha="right",
    fontsize=8.5,
    color="#666666",
)
plt.savefig(out_png, bbox_inches="tight", facecolor="white")
plt.close(fig)
print(f"Saved figure: {out_png}")
print(f"Saved virtual data: {out_csv}")
