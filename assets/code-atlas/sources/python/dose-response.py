"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.optimize import curve_fit
def four_pl(x, bottom, top, log_ec50, hill): return bottom+(top-bottom)/(1+np.exp(-(np.log10(x)-log_ec50)*hill))
doses = np.logspace(-3, 2, 10); response = np.array([four_pl(d, 4, 96, -0.3, 1.3)+np.random.normal(0, 4, 5) for d in doses]); params, _ = curve_fit(four_pl, doses, response.mean(1), p0=[0, 100, 0, 1], maxfev=10000)
grid = np.logspace(-3.2, 2.2, 400); fig, ax = plt.subplots(figsize=(9, 6.5)); ax.scatter(np.repeat(doses, 5), response.ravel(), s=18, color="#9FB9DC", alpha=0.55, label="Replicates"); ax.errorbar(doses, response.mean(1), yerr=response.std(1), fmt="o", color="#26364A", capsize=3, label="Mean ± SD"); ax.plot(grid, four_pl(grid, *params), color="#C64B45", lw=2.5, label="4PL fit"); ax.axvline(10**params[2], color="#138B7B", ls="--", label=f"EC50 = {10**params[2]:.2f}")
ax.set(xscale="log", xlabel="Dose (arbitrary units)", ylabel="Response (%)", title="Four-parameter logistic dose–response fit"); ax.legend(frameon=False); fig.tight_layout(); fig.savefig("python-dose-response.png", dpi=180); plt.close(fig)
