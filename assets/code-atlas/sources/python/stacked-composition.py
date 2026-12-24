"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
cohorts = ["Cohort A", "Cohort B", "Cohort C"]
parts = np.array([[42, 34, 24], [28, 45, 27], [20, 31, 49]])
labels = ["Low", "Intermediate", "High"]; colors = ["#4C72B0", "#55A6A0", "#DD8452"]
fig, ax = plt.subplots(figsize=(8.5, 6))
bottom = np.zeros(3)
for values, label, color in zip(parts.T, labels, colors):
    bars = ax.bar(cohorts, values, bottom=bottom, color=color, width=0.58, label=label)
    for bar, value, base in zip(bars, values, bottom):
        ax.text(bar.get_x()+bar.get_width()/2, base+value/2, f"{value}%", ha="center", va="center", color="white", fontweight="bold")
    bottom += values
ax.set(ylabel="Composition (%)", ylim=(0, 100), title="Risk-group composition by cohort")
ax.legend(frameon=False, ncol=3, loc="upper center", bbox_to_anchor=(0.5, -0.1)); fig.tight_layout(); fig.savefig("python-stacked-composition.png", dpi=180); plt.close(fig)
