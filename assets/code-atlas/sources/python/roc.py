"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.metrics import roc_curve, auc
n = 500
y = np.random.binomial(1, 0.38, n)
scores = {
    "Clinical model": 0.72*y + np.random.normal(0.35, 0.85, n),
    "Biomarker model": 0.90*y + np.random.normal(0.25, 0.80, n),
    "Combined model": 1.28*y + np.random.normal(0.20, 0.72, n),
}
fig, ax = plt.subplots(figsize=(7.5, 7))
for (name, score), color in zip(scores.items(), ["#4C72B0", "#DD8452", "#138B7B"]):
    fpr, tpr, _ = roc_curve(y, score)
    ax.plot(fpr, tpr, lw=2.4, color=color, label=f"{name}  ·  AUC {auc(fpr, tpr):.3f}")
ax.plot([0, 1], [0, 1], "--", color="#8993A4", lw=1.2, label="Chance")
ax.set(xlabel="1 − Specificity", ylabel="Sensitivity", xlim=(0, 1), ylim=(0, 1.02))
ax.set_title("Discrimination in one synthetic validation cohort", loc="left", fontweight="bold")
ax.legend(loc="lower right", frameon=False)
ax.set_aspect("equal")
fig.tight_layout()
fig.savefig("python-roc.png", dpi=180, facecolor="white")
plt.close(fig)
