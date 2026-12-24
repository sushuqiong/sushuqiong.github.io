"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
n = 700; ranking = np.sort(np.random.normal(size=n))[::-1]; hits = np.zeros(n, dtype=bool); hits[np.sort(np.random.choice(180, 48, replace=False))] = True
weights = np.abs(ranking)*hits; hit_step = np.divide(weights, weights.sum(), out=np.zeros(n), where=weights.sum() != 0); miss_step = (~hits)/(n-hits.sum()); running = np.cumsum(hit_step-miss_step); peak = np.argmax(np.abs(running))
fig, (ax, rug) = plt.subplots(2, 1, figsize=(10, 7), gridspec_kw={"height_ratios": [4, 1]}, sharex=True); ax.plot(np.arange(n), running, color="#138B7B", lw=2.3); ax.axhline(0, color="#8993A4", lw=0.8); ax.axvline(peak, color="#C64B45", ls="--", label=f"Enrichment score = {running[peak]:.3f}"); ax.set(ylabel="Running enrichment score", title="Running-sum enrichment for a synthetic ranked gene list"); ax.legend(frameon=False)
rug.vlines(np.flatnonzero(hits), 0, 1, color="#26364A", lw=1); rug.set(xlabel="Genes ranked by signed statistic", yticks=[], ylabel="Hits"); rug.spines[["left"]].set_visible(False)
fig.tight_layout(); fig.savefig("python-gsea.png", dpi=180); plt.close(fig)
