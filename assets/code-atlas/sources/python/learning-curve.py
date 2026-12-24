"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.model_selection import learning_curve
from sklearn.linear_model import LogisticRegression
n = 500; x = np.random.normal(size=(n, 7)); y = (0.8*x[:, 0]-0.65*x[:, 1]+np.random.normal(0, 1, n) > 0).astype(int)
sizes, train, valid = learning_curve(LogisticRegression(max_iter=1000), x, y, train_sizes=np.linspace(0.15, 1, 7), cv=4, scoring="accuracy", random_state=20261224)
fig, ax = plt.subplots(figsize=(8.5, 6)); ax.fill_between(sizes, train.mean(1)-train.std(1), train.mean(1)+train.std(1), color="#C64B45", alpha=0.12); ax.fill_between(sizes, valid.mean(1)-valid.std(1), valid.mean(1)+valid.std(1), color="#4C72B0", alpha=0.12)
ax.plot(sizes, train.mean(1), "o-", color="#C64B45", label="Training score"); ax.plot(sizes, valid.mean(1), "o-", color="#4C72B0", label="Cross-validation score")
ax.set(xlabel="Training examples", ylabel="Accuracy", title="Learning curve for a regularized logistic model"); ax.legend(frameon=False); fig.tight_layout(); fig.savefig("python-learning-curve.png", dpi=180); plt.close(fig)
