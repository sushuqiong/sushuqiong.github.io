"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
rows, cols = 70, 10; rates = np.array([0.02, 0.05, 0.08, 0.10, 0.14, 0.18, 0.22, 0.28, 0.34, 0.42]); missing = np.random.random((rows, cols)) < rates
fig = plt.figure(figsize=(10, 7)); ax = fig.add_axes([0.09, 0.12, 0.72, 0.72]); bar = fig.add_axes([0.09, 0.87, 0.72, 0.10], sharex=ax)
ax.imshow(missing, aspect="auto", cmap="Blues", interpolation="nearest"); ax.set(xticks=np.arange(cols), xticklabels=[f"Variable {i+1}" for i in range(cols)], ylabel="Participants")
fig.suptitle("Missingness across a synthetic clinical dataset", x=0.09, y=0.985, ha="left", fontweight="bold")
ax.tick_params(axis="x", rotation=45); bar.bar(np.arange(cols), missing.mean(0)*100, color="#4C72B0"); bar.set(ylabel="Missing %"); plt.setp(bar.get_xticklabels(), visible=False); bar.spines[["top", "right"]].set_visible(False)
fig.savefig("python-missingness.png", dpi=180); plt.close(fig)
