"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.model_selection import cross_val_score, StratifiedKFold
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.linear_model import LogisticRegression
from sklearn.ensemble import RandomForestClassifier
from sklearn.neighbors import KNeighborsClassifier
n = 420; x = np.random.normal(size=(n, 8)); y = (0.8*x[:, 0]-0.7*x[:, 1]+0.4*x[:, 2]+np.random.normal(0, 0.8, n) > 0).astype(int)
models = [make_pipeline(StandardScaler(), LogisticRegression(max_iter=1000)), RandomForestClassifier(n_estimators=120, random_state=20261224), make_pipeline(StandardScaler(), KNeighborsClassifier(n_neighbors=19))]
cv = StratifiedKFold(5, shuffle=True, random_state=20261224); scores = [cross_val_score(model, x, y, cv=cv) for model in models]
fig, ax = plt.subplots(figsize=(8.5, 6)); ax.boxplot(scores, tick_labels=["Logistic", "Random forest", "k-NN"], patch_artist=True, boxprops={"facecolor": "#DCE7F5"}, medianprops={"color": "#C64B45", "lw": 2})
for i, values in enumerate(scores): ax.scatter(np.full(5, i+1)+np.linspace(-0.06, 0.06, 5), values, color="#26364A", s=30, zorder=3)
ax.set(ylabel="Five-fold accuracy", title="Model comparison using identical validation splits"); fig.tight_layout(); fig.savefig("python-model-comparison.png", dpi=180); plt.close(fig)
