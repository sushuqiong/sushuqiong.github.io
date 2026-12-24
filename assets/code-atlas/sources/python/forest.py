"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})

labels = ["Age ≥ 65", "Tumor stage III", "Biomarker high", "Female sex", "Treatment B"]
hr = np.array([1.52, 2.08, 1.74, 0.82, 0.63])
low = np.array([1.12, 1.48, 1.21, 0.58, 0.44])
high = np.array([2.06, 2.91, 2.50, 1.16, 0.90])
y = np.arange(len(labels))[::-1]
colors = ["#C64B45" if lo > 1 else "#287D8E" if hi < 1 else "#758095" for lo, hi in zip(low, high)]
fig, ax = plt.subplots(figsize=(10, 6))
for yi, estimate, lo, hi, color in zip(y, hr, low, high, colors):
    ax.errorbar(estimate, yi, xerr=[[estimate-lo], [hi-estimate]], fmt="s", ms=8,
                color=color, ecolor=color, capsize=4, lw=1.8)
ax.axvline(1, color="#606C7A", ls="--", lw=1.2)
ax.set_xscale("log")
ax.set_xticks([0.4, 0.6, 1, 1.5, 2, 3], ["0.4", "0.6", "1.0", "1.5", "2.0", "3.0"])
ax.set_yticks(y, labels)
ax.set_xlabel("Hazard ratio (95% CI, log scale)")
ax.set_title("Associations with the simulated clinical outcome", loc="left", fontweight="bold")
for yi, estimate, lo, hi in zip(y, hr, low, high):
    ax.text(1.03, yi, f"{estimate:.2f}  ({lo:.2f}–{hi:.2f})", transform=ax.get_yaxis_transform(), va="center")
ax.text(1.03, len(labels)-0.25, "HR (95% CI)", transform=ax.get_yaxis_transform(), fontweight="bold")
ax.set_xlim(0.36, 3.2)
fig.subplots_adjust(left=0.23, right=0.77, top=0.85, bottom=0.16)
fig.savefig("python-forest.png", dpi=180, facecolor="white")
plt.close(fig)
