"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import f_oneway
groups = [np.random.normal(m, 7, 42) for m in [48, 55, 62]]
fig, ax = plt.subplots(figsize=(8, 6))
ax.boxplot(groups, tick_labels=["Control", "Dose A", "Dose B"], widths=0.48,
           patch_artist=True, boxprops={"facecolor": "#DCE7F5"}, medianprops={"color": "#C64B45", "lw": 2})
for i, values in enumerate(groups):
    ax.scatter(np.random.normal(i+1, 0.055, len(values)), values, s=19, color="#26364A", alpha=0.45, zorder=3)
_, p = f_oneway(*groups)
ax.text(0.02, 0.97, f"One-way ANOVA · P = {p:.2e}", transform=ax.transAxes, va="top", fontweight="bold")
ax.set(ylabel="Biomarker concentration", title="Group distributions with individual observations")
fig.tight_layout(); fig.savefig("python-anova-boxplot.png", dpi=180); plt.close(fig)
