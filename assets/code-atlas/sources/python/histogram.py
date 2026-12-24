import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import ttest_ind

np.random.seed(20261224)
a = np.random.normal(52, 6, 32)
b = np.random.normal(59, 7, 32)
means = [a.mean(), b.mean()]
_, p_val = ttest_ind(a, b)
p_label = "***" if p_val < 0.001 else f"p = {p_val:.4f}"
y_max = max(a.max(), b.max()) + 2

fig, ax = plt.subplots(figsize=(7, 6))
ax.bar([0, 1], means, width=0.5, color=["#4C72B0", "#DD8452"], edgecolor="black", linewidth=1.3)
ax.scatter(np.random.normal(0, 0.05, len(a)), a, c="black", s=28, alpha=0.72, zorder=3)
ax.scatter(np.random.normal(1, 0.05, len(b)), b, c="black", s=28, alpha=0.72, zorder=3)
ax.plot([0, 0, 1, 1], [y_max, y_max + 1, y_max + 1, y_max], c="black", lw=1.3)
ax.text(0.5, y_max + 1.3, p_label, ha="center", fontsize=16, fontweight="bold")
ax.set_xticks([0, 1], ["Control", "Treatment"], fontweight="bold")
ax.set_ylabel("Measurement value")
ax.set_title("Group comparison with individual observations", fontweight="bold")
ax.spines[["top", "right"]].set_visible(False)
plt.tight_layout()
plt.savefig("group-comparison.png", dpi=300, bbox_inches="tight")
plt.close(fig)
