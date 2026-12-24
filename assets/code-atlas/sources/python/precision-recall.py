"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.metrics import precision_recall_curve, average_precision_score
n = 1600
y = np.random.binomial(1, 0.09, n)
models = {
    "Clinical model": 0.75*y + np.random.normal(0.12, 0.72, n),
    "Combined model": 1.18*y + np.random.normal(0.10, 0.63, n),
}
fig, ax = plt.subplots(figsize=(7.8, 6.7))
for (name, score), color in zip(models.items(), ["#4C72B0", "#D55E00"]):
    precision, recall, _ = precision_recall_curve(y, score)
    ap = average_precision_score(y, score)
    ax.plot(recall, precision, lw=2.4, color=color, label=f"{name} · AP {ap:.3f}")
ax.axhline(y.mean(), color="#7C8798", ls="--", label=f"Prevalence = {y.mean():.3f}")
ax.set(xlabel="Recall", ylabel="Precision", xlim=(0, 1), ylim=(0, 1.02))
ax.set_title("Precision–recall in an imbalanced synthetic cohort", loc="left", fontweight="bold")
ax.legend(frameon=False, loc="upper right")
fig.tight_layout()
fig.savefig("python-precision-recall.png", dpi=180, facecolor="white")
plt.close(fig)
