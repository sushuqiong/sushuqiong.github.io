"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
n = 240; group = np.repeat([0, 1], n//2); event_time = np.concatenate([np.random.exponential(24, n//2), np.random.exponential(35, n//2)]); censor = np.random.exponential(55, n); time = np.minimum(event_time, censor); event = (event_time <= censor).astype(int)
def km(t, e):
    times = np.unique(t[e == 1]); s = 1.; values = [1.]
    for ti in times: s *= 1-np.sum((t == ti)&(e == 1))/np.sum(t >= ti); values.append(s)
    return np.r_[0, times], values
fig, (ax, table) = plt.subplots(2, 1, figsize=(9, 7.5), gridspec_kw={"height_ratios": [3.2, 1]}, sharex=True)
for g, name, color in [(0, "Control", "#4C72B0"), (1, "Treatment", "#D55E00")]:
    x, y = km(time[group == g], event[group == g]); ax.step(x, y, where="post", color=color, lw=2.4, label=name)
    table.text(-0.08, 0.65-g*0.42, name, transform=table.transAxes, ha="right", color=color, fontweight="bold")
    for col, ti in enumerate(range(0, 101, 20)): table.text(ti, 0.65-g*0.42, str(np.sum(time[group == g] >= ti)), ha="center", va="center")
ax.set(ylabel="Survival probability", ylim=(0, 1.03), title="Survival and numbers still at risk"); ax.legend(frameon=False)
table.set(xlabel="Follow-up time", xlim=(0, 100), ylim=(0, 1), yticks=[]); table.spines[["left"]].set_visible(False)
fig.tight_layout(); fig.savefig("python-km-risk-table.png", dpi=180); plt.close(fig)
