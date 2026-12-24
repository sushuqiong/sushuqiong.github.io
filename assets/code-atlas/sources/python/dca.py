"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})

n = 800
y = np.random.binomial(1, 0.26, n)
models = {
    "Clinical model": np.clip(0.08 + 0.48*y + np.random.normal(0, 0.20, n), 0.01, 0.95),
    "Combined model": np.clip(0.05 + 0.66*y + np.random.normal(0, 0.16, n), 0.01, 0.95),
}
def net_benefit(y, score, threshold):
    positive = score >= threshold
    tp = np.sum(positive & (y == 1)) / len(y)
    fp = np.sum(positive & (y == 0)) / len(y)
    return tp - fp * threshold / (1-threshold)
thresholds = np.linspace(0.01, 0.75, 100)
fig, ax = plt.subplots(figsize=(9, 6.3))
for (name, score), color in zip(models.items(), ["#4C72B0", "#D55E00"]):
    ax.plot(thresholds, [net_benefit(y, score, t) for t in thresholds], lw=2.3, label=name, color=color)
all_nb = y.mean() - (1-y.mean()) * thresholds/(1-thresholds)
ax.plot(thresholds, all_nb, color="#707B8C", ls="--", label="Treat all")
ax.axhline(0, color="#202A38", lw=1.2, label="Treat none")
ax.set(xlabel="Threshold probability", ylabel="Net benefit", xlim=(0, 0.75), ylim=(-0.08, 0.29))
ax.set_title("Decision curve analysis with synthetic outcomes", loc="left", fontweight="bold")
ax.legend(frameon=False, ncol=2)
fig.tight_layout()
fig.savefig("python-dca.png", dpi=180, facecolor="white")
plt.close(fig)
