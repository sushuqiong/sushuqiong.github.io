"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})

n = 180
group = np.repeat([0, 1], n//2)
event_time = np.concatenate([np.random.exponential(20, n//2), np.random.exponential(31, n//2)])
censor_time = np.random.exponential(42, n)
time = np.minimum(event_time, censor_time)
event = (event_time <= censor_time).astype(int)
def km_estimate(t, e):
    grid = np.unique(t[e == 1])
    survival, output = 1.0, [1.0]
    for ti in grid:
        at_risk = np.sum(t >= ti)
        deaths = np.sum((t == ti) & (e == 1))
        survival *= 1 - deaths/at_risk
        output.append(survival)
    return np.r_[0, grid], np.array(output)
fig, ax = plt.subplots(figsize=(8.5, 6.2))
for g, name, color in [(0, "Control", "#4C72B0"), (1, "Treatment", "#D55E00")]:
    x, s = km_estimate(time[group == g], event[group == g])
    ax.step(x, s, where="post", lw=2.5, color=color, label=f"{name} · n={np.sum(group == g)}")
ax.set(xlabel="Follow-up time (months)", ylabel="Survival probability", xlim=(0, 100), ylim=(0, 1.03))
ax.set_title("Kaplan–Meier estimates from simulated follow-up", loc="left", fontweight="bold")
ax.legend(frameon=False)
ax.grid(axis="y", alpha=0.16)
fig.tight_layout()
fig.savefig("python-km.png", dpi=180, facecolor="white")
plt.close(fig)
