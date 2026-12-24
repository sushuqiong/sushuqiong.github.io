"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import wilcoxon
before = np.random.normal(62, 8, 36)
after = before - np.random.normal(8, 4, 36)
fig, ax = plt.subplots(figsize=(7, 7))
for a, b in zip(before, after):
    ax.plot([0, 1], [a, b], color="#A9B4C4", lw=1, alpha=0.7)
    ax.scatter([0, 1], [a, b], color=["#4C72B0", "#D55E00"], s=30, zorder=3)
ax.plot([0, 1], [before.mean(), after.mean()], color="#17243A", lw=3, marker="o", ms=9, label="Group mean")
_, p = wilcoxon(before, after)
ax.set(xticks=[0, 1], xticklabels=["Baseline", "After treatment"], ylabel="Clinical score", xlim=(-0.35, 1.35))
ax.set_title(f"Paired change · Wilcoxon P = {p:.2e}", loc="left", fontweight="bold")
ax.legend(frameon=False); fig.tight_layout(); fig.savefig("python-paired-wilcoxon.png", dpi=180); plt.close(fig)
