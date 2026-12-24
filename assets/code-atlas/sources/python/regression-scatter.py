"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import linregress, t
n = 110
x = np.random.uniform(20, 80, n); y = 0.68*x + np.random.normal(12, 8, n)
fit = linregress(x, y); grid = np.linspace(x.min(), x.max(), 160)
yhat = fit.intercept + fit.slope*x
se = np.sqrt(np.sum((y-yhat)**2)/(n-2))
band = t.ppf(0.975, n-2)*se*np.sqrt(1/n+(grid-x.mean())**2/np.sum((x-x.mean())**2))
fig, ax = plt.subplots(figsize=(8, 6))
ax.scatter(x, y, s=30, color="#4C72B0", alpha=0.62, edgecolor="white", linewidth=0.4)
ax.fill_between(grid, fit.intercept+fit.slope*grid-band, fit.intercept+fit.slope*grid+band, color="#4C72B0", alpha=0.16, label="95% confidence band")
ax.plot(grid, fit.intercept+fit.slope*grid, color="#C64B45", lw=2.3, label="Least-squares fit")
ax.text(0.03, 0.96, f"r = {fit.rvalue:.2f} · P = {fit.pvalue:.2e}", transform=ax.transAxes, va="top")
ax.set(xlabel="Exposure", ylabel="Outcome", title="Continuous association in a synthetic cohort")
ax.legend(frameon=False, loc="lower right"); fig.tight_layout(); fig.savefig("python-regression-scatter.png", dpi=180); plt.close(fig)
