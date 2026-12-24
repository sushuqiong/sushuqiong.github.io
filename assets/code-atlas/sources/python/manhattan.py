"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
chromosomes = np.repeat(np.arange(1, 7), 500); p = np.random.random(len(chromosomes))**2.4; p[:4] = [2e-9, 6e-8, 3e-7, 8e-6]; logp = -np.log10(p)
fig, ax = plt.subplots(figsize=(11, 6)); offset = 0; centers = []
for chrom in range(1, 7):
    idx = chromosomes == chrom; x = np.arange(sum(idx))+offset; ax.scatter(x, logp[idx], s=8, color="#4C72B0" if chrom%2 else "#55A6A0", alpha=0.72, lw=0); centers.append(offset+sum(idx)/2); offset += sum(idx)+35
ax.axhline(-np.log10(0.05/len(p)), color="#C64B45", ls="--", lw=1.4, label="Bonferroni threshold")
for i in range(4): ax.annotate(f"rs{10420+i}", (i, logp[i]), xytext=(8, 5), textcoords="offset points", fontsize=8)
ax.set(xticks=centers, xticklabels=[f"Chr {i}" for i in range(1, 7)], ylabel="−log₁₀ P value", title="Simulated genome-wide association signals")
ax.legend(frameon=False); fig.tight_layout(); fig.savefig("python-manhattan.png", dpi=180); plt.close(fig)
