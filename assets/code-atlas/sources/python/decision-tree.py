"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.tree import DecisionTreeClassifier, plot_tree
n = 650; x = np.random.normal(size=(n, 4)); y = ((0.9*x[:, 0]-0.7*x[:, 1]+np.random.normal(0, 0.8, n)) > 0).astype(int)
tree = DecisionTreeClassifier(max_depth=3, min_samples_leaf=28, random_state=20261224).fit(x, y)
fig, ax = plt.subplots(figsize=(15, 8)); plot_tree(tree, feature_names=["Age", "Marker A", "Marker B", "Stage"], class_names=["Low risk", "High risk"], filled=True, rounded=True, impurity=False, proportion=True, fontsize=9, ax=ax)
ax.set_title("Depth-limited classification tree trained on synthetic data", loc="left", fontweight="bold"); fig.tight_layout(); fig.savefig("python-decision-tree.png", dpi=180); plt.close(fig)
