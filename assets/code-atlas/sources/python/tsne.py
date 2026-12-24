"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.manifold import TSNE
n = 600
labels = np.repeat(np.arange(5), n//5); x = np.random.normal(size=(n, 24))
for g in range(5): x[labels == g, g*3:(g+1)*3] += 2.0
coords = TSNE(n_components=2, perplexity=28, init="pca", learning_rate="auto", random_state=20261224).fit_transform(x)
fig, ax = plt.subplots(figsize=(8, 7)); colors = ["#4C72B0", "#D55E00", "#138B7B", "#7956C8", "#C64B45"]
for g, color in enumerate(colors): ax.scatter(coords[labels == g, 0], coords[labels == g, 1], s=13, alpha=0.62, color=color, label=f"Cluster {g+1}", lw=0)
ax.set(xticks=[], yticks=[], title="t-SNE of synthetic high-dimensional cell profiles")
ax.legend(frameon=False, markerscale=1.8, loc="best"); fig.tight_layout(); fig.savefig("python-tsne.png", dpi=180); plt.close(fig)
