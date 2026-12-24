"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import t
groups = [np.random.normal(m, 8, 40) for m in [50, 58, 55]]
means = [g.mean() for g in groups]
cis = [t.ppf(0.975, len(g)-1)*g.std(ddof=1)/np.sqrt(len(g)) for g in groups]
fig, ax = plt.subplots(figsize=(8, 6))
ax.bar(range(3), means, yerr=cis, capsize=6, width=0.55, color=["#4C72B0", "#55A6A0", "#DD8452"], alpha=0.78)
for i, values in enumerate(groups):
    ax.scatter(np.random.normal(i, 0.07, len(values)), values, color="#26364A", s=16, alpha=0.42, zorder=3)
ax.set(xticks=range(3), xticklabels=["Control", "Treatment A", "Treatment B"], ylabel="Mean ± 95% CI", title="Estimates with uncertainty and raw observations")
fig.tight_layout(); fig.savefig("python-mean-ci.png", dpi=180); plt.close(fig)
