"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.metrics import roc_curve, auc
n = 700; score = np.random.normal(size=n); time = np.random.exponential(34*np.exp(-0.65*score)); event = np.random.binomial(1, 0.82, n); horizon = 24
cases = (time <= horizon)&(event == 1); controls = time > horizon; keep = cases|controls; y = cases[keep].astype(int)
fpr, tpr, _ = roc_curve(y, score[keep]); fig, ax = plt.subplots(figsize=(7, 7)); ax.plot(fpr, tpr, color="#4C72B0", lw=2.5, label=f"24-month ROC · AUC {auc(fpr, tpr):.3f}"); ax.plot([0, 1], [0, 1], "--", color="#7C8798")
ax.set(xlabel="1 − Specificity", ylabel="Sensitivity", aspect="equal", title="Baseline score discrimination at a fixed horizon")
ax.legend(frameon=False, loc="lower right"); fig.tight_layout(); fig.savefig("python-time-roc.png", dpi=180); plt.close(fig)
