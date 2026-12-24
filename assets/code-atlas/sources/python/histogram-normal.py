"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import norm
values = np.random.normal(58, 10, 500)
fig, ax = plt.subplots(figsize=(8, 6))
ax.hist(values, bins=24, density=True, color="#9FB9DC", edgecolor="white", label="Observed distribution")
grid = np.linspace(values.min(), values.max(), 300)
mu, sigma = norm.fit(values)
ax.plot(grid, norm.pdf(grid, mu, sigma), color="#C64B45", lw=2.4, label=f"Normal fit · μ={mu:.1f}, σ={sigma:.1f}")
ax.axvline(np.median(values), color="#17243A", ls="--", lw=1.4, label=f"Median = {np.median(values):.1f}")
ax.set(xlabel="Measurement value", ylabel="Density", title="Observed distribution and fitted normal curve")
ax.legend(frameon=False); fig.tight_layout(); fig.savefig("python-histogram-normal.png", dpi=180); plt.close(fig)
