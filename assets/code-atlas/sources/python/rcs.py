"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
import pandas as pd
from patsy import dmatrix, build_design_matrices
from sklearn.linear_model import LogisticRegression
n = 800
x = np.random.uniform(18, 42, n)
logit = -4.2 + 0.11*x + 0.004*(x-29)**2
y = np.random.binomial(1, 1/(1+np.exp(-logit)))
design = dmatrix("cr(x, df=4)", {"x": x}, return_type="dataframe")
model = LogisticRegression(fit_intercept=False, max_iter=2000).fit(design, y)
grid = np.linspace(18, 42, 240)
# Reuse the training knots and boundaries for new data and the reference point.
grid_design = pd.DataFrame(build_design_matrices([design.design_info], {"x": grid})[0], columns=design.columns)
reference = pd.DataFrame(build_design_matrices([design.design_info], {"x": [np.median(x)]})[0], columns=design.columns)
log_or = np.asarray(model.decision_function(grid_design) - model.decision_function(reference)).ravel()
fig, ax = plt.subplots(figsize=(8.5, 6))
ax.plot(grid, np.exp(log_or), color="#4C72B0", lw=2.7)
ax.axhline(1, color="#6B7280", ls="--", lw=1.2)
ax.axvline(np.median(x), color="#D55E00", ls=":", lw=1.4, label="Reference: cohort median")
ax.plot(x, np.full_like(x, 0.12), "|", color="#637083", alpha=0.18, ms=7)
ax.set(xlabel="Continuous biomarker", ylabel="Odds ratio (relative to median)", ylim=(0.1, 3.3))
ax.set_title("Nonlinear association fitted with a cubic spline", loc="left", fontweight="bold")
ax.legend(frameon=False)
fig.tight_layout()
fig.savefig("python-rcs.png", dpi=180, facecolor="white")
plt.close(fig)
