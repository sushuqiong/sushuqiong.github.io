"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import probplot
sample = np.random.normal(52, 9, 180)
(theoretical, ordered), (slope, intercept, r) = probplot(sample, dist="norm")
fig, ax = plt.subplots(figsize=(7, 7))
ax.scatter(theoretical, ordered, s=34, color="#4C72B0", alpha=0.7, label="Observed quantiles")
ax.plot(theoretical, slope*theoretical+intercept, color="#D55E00", lw=2.2, label="Normal reference")
ax.text(0.04, 0.95, f"Quantile correlation = {r:.3f}", transform=ax.transAxes, va="top")
ax.set(xlabel="Theoretical normal quantiles", ylabel="Observed values", title="Normal Q–Q diagnostic")
ax.legend(frameon=False, loc="lower right"); fig.tight_layout(); fig.savefig("python-qq-normal.png", dpi=180); plt.close(fig)
