"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
se = np.random.uniform(0.08, 0.48, 55)
effect = np.random.normal(0.22, 0.10, 55) + np.random.normal(0, se*0.5)
fig, ax = plt.subplots(figsize=(7.5, 7))
ax.scatter(effect, se, s=42, color="#4C72B0", alpha=0.7, edgecolor="white", linewidth=0.4)
grid = np.linspace(0, 0.55, 100)
ax.plot(0.22-1.96*grid, grid, "--", color="#6B7280"); ax.plot(0.22+1.96*grid, grid, "--", color="#6B7280")
ax.axvline(0.22, color="#C64B45", lw=1.5)
ax.set(xlabel="Effect size", ylabel="Standard error", ylim=(0.55, 0), title="Funnel plot of simulated study estimates")
fig.tight_layout(); fig.savefig("python-funnel.png", dpi=180); plt.close(fig)
