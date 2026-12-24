"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})

n = 180
true_value = np.random.uniform(20, 100, n)
method_a = true_value + np.random.normal(0, 3.2, n)
method_b = 1.03*true_value + 1.8 + np.random.normal(0, 3.8, n)
mean = (method_a+method_b)/2
diff = method_b-method_a
bias = diff.mean(); sd = diff.std(ddof=1)
fig, ax = plt.subplots(figsize=(8.5, 6.2))
ax.scatter(mean, diff, s=32, color="#4C72B0", alpha=0.72, edgecolor="white", linewidth=0.4)
ax.axhline(bias, color="#138B7B", lw=2, label=f"Mean bias = {bias:.2f}")
ax.axhline(bias+1.96*sd, color="#D55E00", ls="--", lw=1.7, label=f"+1.96 SD = {bias+1.96*sd:.2f}")
ax.axhline(bias-1.96*sd, color="#D55E00", ls="--", lw=1.7, label=f"−1.96 SD = {bias-1.96*sd:.2f}")
ax.set(xlabel="Mean of two measurements", ylabel="Method B − Method A")
ax.set_title("Agreement between two simulated measurement methods", loc="left", fontweight="bold")
ax.legend(frameon=False)
fig.tight_layout()
fig.savefig("python-bland-altman.png", dpi=180, facecolor="white")
plt.close(fig)
