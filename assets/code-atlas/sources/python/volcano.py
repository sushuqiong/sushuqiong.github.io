"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from scipy.stats import norm
n = 1600
log2fc = np.random.normal(0, 0.85, n)
log2fc[:24] += np.random.choice([-2.4, 2.4], 24)
se = np.random.uniform(0.25, 0.60, n)
p = 2*norm.sf(np.abs(log2fc/se))
neglogp = -np.log10(np.clip(p, 1e-30, 1))
up = (log2fc > 1) & (p < 0.05)
down = (log2fc < -1) & (p < 0.05)
fig, ax = plt.subplots(figsize=(8.8, 6.8))
ax.scatter(log2fc[~(up|down)], neglogp[~(up|down)], s=11, c="#C4CAD3", alpha=0.6, lw=0)
ax.scatter(log2fc[up], neglogp[up], s=18, c="#C64B45", alpha=0.8, lw=0, label="Upregulated")
ax.scatter(log2fc[down], neglogp[down], s=18, c="#3478A8", alpha=0.8, lw=0, label="Downregulated")
ax.axhline(-np.log10(0.05), color="#6B7280", ls="--", lw=1)
ax.axvline(1, color="#6B7280", ls="--", lw=1); ax.axvline(-1, color="#6B7280", ls="--", lw=1)
for group, mask in [("up", up), ("down", down)]:
    candidates = np.flatnonzero(mask)
    selected = candidates[np.argsort(p[candidates])[:3]]
    for rank, i in enumerate(selected):
        offset = 8 if group == "up" else -8
        vertical = [18, -2, -18][rank] if group == "up" else 7+rank*6
        ax.annotate(f"GENE_{i+1}", (log2fc[i], neglogp[i]), xytext=(offset, vertical),
                    textcoords="offset points", fontsize=8, ha="left" if group == "up" else "right")
ax.set(xlabel="log₂ fold change", ylabel="−log₁₀ P value", xlim=(-4.8, 4.8))
ax.set_title("Simulated differential expression results", loc="left", fontweight="bold")
ax.legend(frameon=False, loc="upper right")
fig.tight_layout()
fig.savefig("python-volcano.png", dpi=180, facecolor="white")
plt.close(fig)
