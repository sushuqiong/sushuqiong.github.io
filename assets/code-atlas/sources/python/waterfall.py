"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
labels = ["Baseline", "Recruitment", "Follow-up", "Exclusion", "Adjustment", "Final"]
changes = [120, 35, -18, -12, 8, 0]; changes[-1] = changes[0]+sum(changes[1:-1])
starts = [0, 120, 155, 137, 125, 0]
colors = ["#26364A"]+["#138B7B" if v >= 0 else "#C64B45" for v in changes[1:-1]]+["#4C72B0"]
fig, ax = plt.subplots(figsize=(9, 6))
for i, (start, value, color) in enumerate(zip(starts, changes, colors)):
    ax.bar(i, value, bottom=start, color=color, width=0.65)
    ax.text(i, start+value+3, f"{value:+d}" if 0 < i < 5 else str(value), ha="center", fontweight="bold")
    if i < 5: ax.plot([i+0.33, i+0.67], [start+value, start+value], color="#7C8798", lw=1)
ax.set(xticks=range(6), xticklabels=labels, ylabel="Participants / adjusted count", ylim=(0, 180), title="From baseline to the final analytic sample")
fig.tight_layout(); fig.savefig("python-waterfall.png", dpi=180); plt.close(fig)
