"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.linear_model import LogisticRegression
n = 800
x = np.column_stack([np.random.uniform(30, 85, n), np.random.uniform(0, 20, n), np.random.uniform(0, 10, n)])
y = np.random.binomial(1, 1/(1+np.exp(-(-7+0.055*x[:, 0]+0.16*x[:, 1]-0.28*x[:, 2]))))
model = LogisticRegression().fit(x, y); beta = model.coef_[0]
ranges = np.column_stack([x.min(axis=0), x.max(axis=0)]); spans = ranges[:, 1]-ranges[:, 0]
raw = np.abs(beta)*spans; scale = 100/raw.max(); names = ["Age", "Biomarker", "Protective score"]
fig, ax = plt.subplots(figsize=(10, 6.5))
for i, (name, b) in enumerate(zip(names, beta)):
    yy = 2-i; ax.plot([0, raw[i]*scale], [yy, yy], color="#4C72B0", lw=3)
    for point in np.linspace(0, raw[i]*scale, 6): ax.plot([point, point], [yy-0.09, yy+0.09], color="#26364A")
    ax.text(-3, yy, name, ha="right", va="center", fontweight="bold")
    ax.text(raw[i]*scale+3, yy, f"β = {b:.3f}", va="center")
ax.text(50, 2.65, "Points contributed across each observed predictor range", ha="center", fontweight="bold")
ax.set(xlim=(-38, 125), ylim=(-0.6, 2.9), yticks=[], xlabel="Points (largest absolute effect = 100)", title="A transparent point-score representation of logistic coefficients")
ax.spines[["left"]].set_visible(False); fig.tight_layout(); fig.savefig("python-nomogram.png", dpi=180); plt.close(fig)
