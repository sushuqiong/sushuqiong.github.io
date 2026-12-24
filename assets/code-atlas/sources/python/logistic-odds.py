"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.linear_model import LogisticRegression
n = 700
x = np.random.normal(size=(n, 4)); design = np.c_[np.ones(n), x]
y = np.random.binomial(1, 1/(1+np.exp(-(-0.7+0.65*x[:, 0]-0.5*x[:, 1]+0.4*x[:, 2]))))
model = LogisticRegression(fit_intercept=False).fit(design, y)
risk = model.predict_proba(design)[:, 1]; weights = risk*(1-risk)
cov = np.linalg.inv(design.T@(design*weights[:, None])); beta = model.coef_[0]; se = np.sqrt(np.diag(cov))
names = ["Age", "Biomarker", "Stage score", "Sex"]; indices = [1, 2, 3, 4]
fig, ax = plt.subplots(figsize=(8.5, 6))
for row, idx in enumerate(indices):
    lo, hi = beta[idx]-1.96*se[idx], beta[idx]+1.96*se[idx]
    ax.errorbar(np.exp(beta[idx]), len(indices)-row-1, xerr=[[np.exp(beta[idx])-np.exp(lo)], [np.exp(hi)-np.exp(beta[idx])]], fmt="s", color="#4C72B0", capsize=4)
ax.axvline(1, ls="--", color="#6B7280"); ax.set_yticks(range(4), names[::-1])
ax.set(xscale="log", xlabel="Odds ratio (95% Wald CI)", title="Adjusted associations from a synthetic logistic model")
fig.tight_layout(); fig.savefig("python-logistic-odds.png", dpi=180); plt.close(fig)
