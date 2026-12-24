"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
n = 180
latent = np.random.normal(size=(n, 2)); x = np.random.normal(size=(n, 8)); x[:, :4] += latent[:, :1]; x[:, 4:] += 0.8*latent[:, 1:2]-0.5*latent[:, :1]
corr = np.corrcoef(x, rowvar=False); theta = np.linspace(0, 2*np.pi, 8, endpoint=False); pos = np.c_[np.cos(theta), np.sin(theta)]
fig, ax = plt.subplots(figsize=(8, 8))
for i in range(8):
    for j in range(i+1, 8):
        if abs(corr[i, j]) < 0.22: continue
        ax.plot(*zip(pos[i], pos[j]), color="#C64B45" if corr[i, j] > 0 else "#4C72B0", lw=1+5*abs(corr[i, j]), alpha=0.55, zorder=1)
ax.scatter(pos[:, 0], pos[:, 1], s=1250, color="#F4F7FB", edgecolor="#26364A", lw=1.5, zorder=2)
for i, (px, py) in enumerate(pos): ax.text(px, py, f"Marker\n{i+1}", ha="center", va="center", zorder=3, fontweight="bold")
ax.text(-1.25, -1.35, "Red: positive   Blue: negative   Width: |r|", fontsize=10)
ax.set(xlim=(-1.45, 1.45), ylim=(-1.5, 1.35), aspect="equal", title="Correlation structure among eight synthetic biomarkers"); ax.axis("off")
fig.tight_layout(); fig.savefig("python-correlation-network.png", dpi=180); plt.close(fig)
