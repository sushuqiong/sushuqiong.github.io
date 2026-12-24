"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
n = 600; names = ["RNA-seq", "Proteomics", "Methylation", "Mutation", "Immune"]; membership = np.random.random((n, 5)) < [0.26, 0.22, 0.18, 0.14, 0.30]
combos, counts = np.unique(membership, axis=0, return_counts=True); combos = combos[combos.sum(1) > 0]; counts = np.array([np.sum(np.all(membership == c, axis=1)) for c in combos]); order = np.argsort(counts)[-10:][::-1]; combos = combos[order]; counts = counts[order]
fig = plt.figure(figsize=(11, 7)); bars = fig.add_axes([0.19, 0.40, 0.77, 0.50]); dots = fig.add_axes([0.19, 0.10, 0.77, 0.24]); bars.bar(np.arange(10), counts, color="#4C72B0", width=0.65); bars.set(ylabel="Intersection size", xticks=[], title="Ten largest multi-omics feature-set intersections")
for i in range(10):
    present = np.flatnonzero(combos[i]); dots.scatter(np.full(len(present), i), present, color="#26364A", s=58, zorder=3)
    if len(present) > 1: dots.plot([i, i], [present.min(), present.max()], color="#26364A", lw=2)
    dots.scatter(np.full(5, i), np.arange(5), facecolor="none", edgecolor="#C4CAD3", s=45, zorder=2)
    dots.text(i, -0.8, str(counts[i]), ha="center", fontsize=9)
dots.set(xlim=(-0.6, 9.6), ylim=(-1.1, 4.6), yticks=np.arange(5), yticklabels=names, xticks=[]); dots.invert_yaxis(); dots.spines[["top", "right", "bottom"]].set_visible(False)
fig.savefig("python-upset.png", dpi=180); plt.close(fig)
