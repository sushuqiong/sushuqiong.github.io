"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from matplotlib.patches import Rectangle
labels = ["Responders", "Stable disease", "Progression"]; values = [46, 34, 20]; colors = ["#138B7B", "#4C72B0", "#C64B45"]
fig, ax = plt.subplots(figsize=(8, 7)); category = np.repeat(np.arange(3), values)
for i, group in enumerate(category):
    row, col = divmod(i, 10); ax.add_patch(Rectangle((col, 9-row), 0.88, 0.88, facecolor=colors[group], edgecolor="white", linewidth=0.8))
for i, (label, value, color) in enumerate(zip(labels, values, colors)): ax.scatter(10.7, 8.8-i*1.2, s=180, color=color, marker="s"); ax.text(11.2, 8.8-i*1.2, f"{label}  {value}%", va="center", fontweight="bold")
ax.set(xlim=(-0.2, 17), ylim=(-0.4, 10.4), aspect="equal", title="Treatment response among 100 synthetic participants"); ax.axis("off"); fig.tight_layout(); fig.savefig("python-waffle.png", dpi=180); plt.close(fig)
