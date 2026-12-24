"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.ensemble import RandomForestClassifier
from sklearn.inspection import permutation_importance
from sklearn.model_selection import train_test_split
n = 600; x = np.random.normal(size=(n, 10)); y = (1.0*x[:, 0]-0.8*x[:, 3]+0.6*x[:, 6]+np.random.normal(0, 1, n) > 0).astype(int)
train, test = train_test_split(np.arange(n), test_size=0.3, random_state=20261224); model = RandomForestClassifier(n_estimators=180, random_state=20261224).fit(x[train], y[train])
result = permutation_importance(model, x[test], y[test], n_repeats=12, random_state=20261224); order = np.argsort(result.importances_mean)
fig, ax = plt.subplots(figsize=(8.5, 6.5)); ax.barh(np.arange(10), result.importances_mean[order], xerr=result.importances_std[order], color="#4C72B0", alpha=0.85, capsize=3)
ax.set(yticks=np.arange(10), yticklabels=[f"Feature {i+1}" for i in order], xlabel="Decrease in accuracy after permutation", title="Held-out permutation importance with repeat variability")
fig.tight_layout(); fig.savefig("python-permutation-importance.png", dpi=180); plt.close(fig)
