"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
pathways = ["Immune activation", "Cell cycle", "DNA repair", "Angiogenesis", "Lipid metabolism", "Hypoxia", "ECM organization", "Apoptosis"]
ratio = np.array([0.32, 0.28, 0.22, 0.20, 0.18, 0.26, 0.16, 0.14]); count = np.array([48, 42, 31, 29, 25, 38, 22, 18]); fdr = np.array([1e-8, 2e-7, 4e-5, 8e-4, 0.002, 5e-6, 0.008, 0.015])
fig, ax = plt.subplots(figsize=(9, 7)); points = ax.scatter(ratio, np.arange(len(pathways))[::-1], s=count*8, c=-np.log10(fdr), cmap="viridis", alpha=0.86, edgecolor="white", linewidth=0.8)
ax.set(yticks=np.arange(len(pathways))[::-1], yticklabels=pathways, xlabel="Gene ratio", title="Synthetic pathway enrichment overview"); fig.colorbar(points, ax=ax, label="−log₁₀ adjusted P")
for i, c in enumerate(count): ax.text(0.335, len(pathways)-1-i, f"n={c}", va="center", fontsize=9)
fig.subplots_adjust(left=0.23, right=0.96, top=0.88, bottom=0.13); fig.savefig("python-enrichment-bubble.png", dpi=180); plt.close(fig)
