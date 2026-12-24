"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.cluster.hierarchy import linkage, leaves_list
from scipy.spatial.distance import pdist
matrix = np.random.normal(size=(36, 18)); matrix[:9, :6] += 1.4; matrix[9:18, 6:12] -= 1.0; matrix[18:27, 12:] += 1.2
z = (matrix-matrix.mean(axis=1, keepdims=True))/matrix.std(axis=1, keepdims=True)
rows = leaves_list(linkage(pdist(z), method="average")); cols = leaves_list(linkage(pdist(z.T), method="average"))
fig, ax = plt.subplots(figsize=(9, 8)); image = ax.imshow(z[np.ix_(rows, cols)], cmap="RdBu_r", vmin=-2, vmax=2, aspect="auto")
ax.set(xticks=np.arange(18), xticklabels=[f"S{i+1}" for i in cols], yticks=np.arange(36), yticklabels=[f"G{i+1}" for i in rows])
ax.tick_params(axis="x", rotation=90); ax.tick_params(axis="y", labelsize=8)
ax.set_title("Hierarchically reordered synthetic expression matrix", loc="left", fontweight="bold")
fig.colorbar(image, ax=ax, shrink=0.72, label="Row z-score"); fig.tight_layout(); fig.savefig("python-clustered-heatmap.png", dpi=180); plt.close(fig)
