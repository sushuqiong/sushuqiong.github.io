"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from sklearn.metrics import confusion_matrix, accuracy_score
n = 500
y = np.random.binomial(1, 0.35, n); score = 0.9*y+np.random.normal(0.2, 0.75, n); pred = score > 0.62
cm = confusion_matrix(y, pred); tn, fp, fn, tp = cm.ravel()
fig, ax = plt.subplots(figsize=(7, 6.5)); image = ax.imshow(cm, cmap="Blues", vmin=0, vmax=cm.max()*1.15)
for i in range(2):
    for j in range(2): ax.text(j, i, str(cm[i, j]), ha="center", va="center", fontsize=24, color="white" if cm[i, j] > cm.max()/2 else "#142039", fontweight="bold")
ax.set(xticks=[0, 1], xticklabels=["Predicted negative", "Predicted positive"], yticks=[0, 1], yticklabels=["Actual negative", "Actual positive"])
ax.set_title(f"Confusion matrix · Accuracy {accuracy_score(y, pred):.3f}\nSensitivity {tp/(tp+fn):.3f} · Specificity {tn/(tn+fp):.3f}", loc="left", fontweight="bold")
fig.colorbar(image, ax=ax, shrink=0.75, label="Participants"); fig.tight_layout(); fig.savefig("python-confusion-matrix.png", dpi=180); plt.close(fig)
