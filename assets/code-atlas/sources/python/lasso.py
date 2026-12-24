"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.linear_model import LassoCV, lasso_path
from sklearn.preprocessing import StandardScaler
n = 260
x = np.random.normal(size=(n, 14))
y = 2.2*x[:, 0] - 1.6*x[:, 2] + 1.1*x[:, 7] + np.random.normal(0, 1, n)
x = StandardScaler().fit_transform(x)
alphas = np.logspace(-2.4, 0.2, 100)
alphas, coefs, _ = lasso_path(x, y, alphas=alphas)
cv = LassoCV(alphas=alphas, cv=5, max_iter=10000).fit(x, y)
fig, ax = plt.subplots(figsize=(9, 6.2))
for i in range(coefs.shape[0]):
    ax.plot(np.log10(alphas), coefs[i], lw=1.8, label=f"X{i+1}" if i in [0, 2, 7] else None)
ax.axvline(np.log10(cv.alpha_), color="#202A38", ls="--", lw=1.3, label=f"CV α = {cv.alpha_:.3f}")
ax.axhline(0, color="#8993A4", lw=0.8)
ax.set(xlabel="log₁₀ regularization strength (α)", ylabel="Standardized coefficient")
ax.set_title("LASSO paths on a synthetic feature set", loc="left", fontweight="bold")
ax.legend(frameon=False, ncol=2)
fig.tight_layout()
fig.savefig("python-lasso.png", dpi=180, facecolor="white")
plt.close(fig)
