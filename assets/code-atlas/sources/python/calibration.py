"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.linear_model import LogisticRegression
from sklearn.calibration import calibration_curve
from sklearn.metrics import brier_score_loss
n = 900
x = np.random.normal(size=(n, 4))
logit = -1.3 + 0.9*x[:, 0] - 0.65*x[:, 1] + 0.55*x[:, 2]
y = np.random.binomial(1, 1/(1+np.exp(-logit)))
model = LogisticRegression().fit(x, y)
risk = model.predict_proba(x)[:, 1]
observed, predicted = calibration_curve(y, risk, n_bins=9, strategy="quantile")
fig, (ax, hist) = plt.subplots(2, 1, figsize=(7.8, 8), gridspec_kw={"height_ratios": [3, 1]})
ax.plot([0, 1], [0, 1], "--", color="#7C8798", label="Ideal")
ax.plot(predicted, observed, "o-", color="#138B7B", lw=2.3, ms=7, label="Logistic model")
ax.set(xlim=(0, 1), ylim=(0, 1), ylabel="Observed event rate")
ax.set_title(f"Calibration · Brier score {brier_score_loss(y, risk):.3f}", loc="left", fontweight="bold")
ax.legend(frameon=False)
hist.hist(risk, bins=25, color="#4C72B0", alpha=0.85)
hist.set(xlabel="Predicted risk", ylabel="Count", xlim=(0, 1))
fig.tight_layout()
fig.savefig("python-calibration.png", dpi=180, facecolor="white")
plt.close(fig)
