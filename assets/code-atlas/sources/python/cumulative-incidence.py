"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
n = 500
time = np.random.exponential(30, n)
event = np.random.choice([0, 1, 2], n, p=[0.30, 0.43, 0.27])
grid = np.unique(time[event == 1]); cif = [0.0]; survival = 1.0; cumulative = 0.0
for ti in np.unique(time):
    at_risk = np.sum(time >= ti); any_event = np.sum(time == ti)
    cause1 = np.sum((time == ti) & (event == 1))
    if at_risk:
        cumulative += survival*cause1/at_risk
        survival *= 1-any_event/at_risk
    if np.any(grid == ti): cif.append(cumulative)
fig, ax = plt.subplots(figsize=(8.5, 6))
ax.step(np.r_[0, grid], cif, where="post", color="#C64B45", lw=2.6, label="Cause 1 cumulative incidence")
ax.set(xlabel="Follow-up time", ylabel="Cumulative incidence", ylim=(0, 0.65), title="Competing-risk estimate from synthetic event data")
ax.legend(frameon=False); ax.grid(axis="y", alpha=0.15); fig.tight_layout(); fig.savefig("python-cumulative-incidence.png", dpi=180); plt.close(fig)
