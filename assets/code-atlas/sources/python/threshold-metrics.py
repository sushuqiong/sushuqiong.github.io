"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
n = 900
y = np.random.binomial(1, 0.32, n); score = np.clip(0.06+0.70*y+np.random.normal(0, 0.20, n), 0.001, 0.999)
thresholds = np.linspace(0.02, 0.95, 180); sensitivity = []; specificity = []
for threshold in thresholds:
    pred = score >= threshold; sensitivity.append(np.sum(pred & (y == 1))/sum(y == 1)); specificity.append(np.sum(~pred & (y == 0))/sum(y == 0))
youden = np.array(sensitivity)+np.array(specificity)-1; best = np.argmax(youden)
fig, ax = plt.subplots(figsize=(9, 6))
ax.plot(thresholds, sensitivity, color="#C64B45", lw=2.3, label="Sensitivity"); ax.plot(thresholds, specificity, color="#4C72B0", lw=2.3, label="Specificity")
ax.plot(thresholds, youden, color="#138B7B", lw=2, label="Youden index"); ax.axvline(thresholds[best], color="#26364A", ls="--", label=f"Best threshold = {thresholds[best]:.2f}")
ax.set(xlabel="Classification threshold", ylabel="Metric value", ylim=(0, 1.02), title="Performance trade-offs across decision thresholds")
ax.legend(frameon=False, ncol=2); fig.tight_layout(); fig.savefig("python-threshold-metrics.png", dpi=180); plt.close(fig)
