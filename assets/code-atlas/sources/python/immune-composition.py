"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
cells = ["CD8 T", "CD4 T", "B cells", "NK", "Monocytes", "Neutrophils"]; composition = np.random.dirichlet([2.5, 3.5, 2, 1.3, 3.2, 1.8], 12); order = np.argsort(-composition[:, 0]); composition = composition[order]
fig, ax = plt.subplots(figsize=(10, 6.5)); bottom = np.zeros(12); colors = ["#C64B45", "#DD8452", "#4C72B0", "#55A6A0", "#7956C8", "#D8B13C"]
for i, (cell, color) in enumerate(zip(cells, colors)): ax.bar(np.arange(12), composition[:, i], bottom=bottom, color=color, width=0.78, label=cell); bottom += composition[:, i]
ax.set(xticks=np.arange(12), xticklabels=[f"Sample {i+1}" for i in order], ylabel="Estimated cell fraction", ylim=(0, 1), title="Simulated immune-cell fractions across tumor samples"); ax.tick_params(axis="x", rotation=45)
ax.legend(frameon=False, ncol=3, loc="upper center", bbox_to_anchor=(0.5, -0.18)); fig.tight_layout(); fig.savefig("python-immune-composition.png", dpi=180); plt.close(fig)
