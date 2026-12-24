"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import gaussian_kde
fig, ax = plt.subplots(figsize=(9, 7))
grid = np.linspace(15, 85, 300)
colors = ["#4C72B0", "#55A6A0", "#DD8452", "#C64B45"]
for i, (mean, color) in enumerate(zip([35, 45, 55, 65], colors)):
    values = np.random.normal(mean, 7+i*0.5, 260)
    density = gaussian_kde(values)(grid)
    ax.fill_between(grid, i, i+density*18, color=color, alpha=0.58)
    ax.plot(grid, i+density*18, color=color, lw=1.5)
    ax.text(16, i+0.15, f"Cohort {chr(65+i)}", fontweight="bold")
ax.set(xlabel="Measurement value", yticks=[], xlim=(15, 85), ylim=(-0.2, 4.2), title="Distribution shifts across four synthetic cohorts")
ax.spines[["left"]].set_visible(False); fig.tight_layout(); fig.savefig("python-density-ridge.png", dpi=180); plt.close(fig)
