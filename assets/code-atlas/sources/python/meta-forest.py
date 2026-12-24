"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
k = 9
effect = np.random.normal(0.28, 0.18, k); se = np.random.uniform(0.09, 0.28, k)
fixed_w = 1/se**2; q = np.sum(fixed_w*(effect-np.sum(fixed_w*effect)/sum(fixed_w))**2)
tau2 = max(0, (q-(k-1))/(sum(fixed_w)-sum(fixed_w**2)/sum(fixed_w)))
w = 1/(se**2+tau2); pooled = np.sum(w*effect)/sum(w); pooled_se = np.sqrt(1/sum(w))
fig, ax = plt.subplots(figsize=(10, 7))
y = np.arange(k)[::-1]+2
for yi, e, s in zip(y, effect, se):
    ax.errorbar(e, yi, xerr=1.96*s, fmt="s", color="#4C72B0", ecolor="#4C72B0", capsize=3)
ax.errorbar(pooled, 0, xerr=1.96*pooled_se, fmt="D", ms=10, color="#C64B45", ecolor="#C64B45", capsize=4)
ax.axvline(0, color="#6B7280", ls="--"); ax.set_yticks(list(y)+[0], [f"Study {i+1}" for i in range(k)]+["Pooled (random effects)"])
ax.set(xlabel="Standardized effect (95% CI)", title=f"Random-effects synthesis · τ² = {tau2:.3f}, Q = {q:.1f}")
fig.tight_layout(); fig.savefig("python-meta-forest.png", dpi=180); plt.close(fig)
