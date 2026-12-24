"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.decomposition import PCA
from sklearn.preprocessing import StandardScaler
n = 240
group = np.repeat([0, 1, 2], n//3); x = np.random.normal(size=(n, 8)); x[group == 1, :3] += 1.1; x[group == 2, 3:6] -= 0.9
z = StandardScaler().fit_transform(x); pca = PCA().fit(z); coords = pca.transform(z)
fig, ax = plt.subplots(figsize=(8.5, 7))
for g, name, color in [(0, "Cohort A", "#4C72B0"), (1, "Cohort B", "#D55E00"), (2, "Cohort C", "#138B7B")]: ax.scatter(coords[group == g, 0], coords[group == g, 1], s=25, alpha=0.55, color=color, label=name)
for i in range(6): ax.arrow(0, 0, pca.components_[0, i]*4, pca.components_[1, i]*4, color="#26364A", alpha=0.72, head_width=0.12, length_includes_head=True); ax.text(pca.components_[0, i]*4.4, pca.components_[1, i]*4.4, f"X{i+1}", fontsize=9)
ax.axhline(0, color="#D0D5DD", lw=0.8); ax.axvline(0, color="#D0D5DD", lw=0.8)
ax.set(xlabel=f"PC1 · {pca.explained_variance_ratio_[0]:.1%}", ylabel=f"PC2 · {pca.explained_variance_ratio_[1]:.1%}", title="Samples and variable loadings in PCA space")
ax.legend(frameon=False); fig.tight_layout(); fig.savefig("python-pca.png", dpi=180); plt.close(fig)
