"""Code Atlas public example. Synthetic data only; no local input files."""
import numpy as np
import matplotlib.pyplot as plt

np.random.seed(20261224)
plt.rcParams.update({"font.size": 11, "axes.spines.top": False, "axes.spines.right": False})
from matplotlib.path import Path
from matplotlib.patches import PathPatch, Rectangle
flows = np.array([[70, 50], [50, 50], [40, 40]]); source_names = ["Cohort A", "Cohort B", "Cohort C"]; target_names = ["Discovery", "Validation"]
fig, ax = plt.subplots(figsize=(10, 7)); gap = 16; scale = 0.021
left_bottom = 0
for i in range(3):
    y0 = left_bottom
    for j in range(2):
        height = flows[i, j]*scale; target_y = sum(flows[:i, j])*scale + sum(flows[:i, 1-j])*scale*0 + j*0 + (sum(flows[:, j])*scale+gap*scale)*(j*0)
        target_y = sum(flows[:i, j])*scale + (0 if j == 0 else sum(flows[:, 0])*scale+gap*scale)
        verts = [(0.22, y0), (0.46, y0), (0.52, target_y), (0.76, target_y), (0.76, target_y+height), (0.52, target_y+height), (0.46, y0+height), (0.22, y0+height), (0.22, y0)]
        codes = [Path.MOVETO, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.LINETO, Path.CURVE4, Path.CURVE4, Path.CURVE4, Path.CLOSEPOLY]
        ax.add_patch(PathPatch(Path(verts, codes), facecolor=["#4C72B0", "#55A6A0", "#DD8452"][i], alpha=0.5, edgecolor="none")); y0 += height
    ax.add_patch(Rectangle((0.18, left_bottom), 0.04, sum(flows[i])*scale, color=["#4C72B0", "#55A6A0", "#DD8452"][i])); ax.text(0.15, left_bottom+sum(flows[i])*scale/2, f"{source_names[i]} · {sum(flows[i])}", ha="right", va="center", fontweight="bold"); left_bottom += sum(flows[i])*scale+gap*scale
for j in range(2):
    y0 = (0 if j == 0 else sum(flows[:, 0])*scale+gap*scale); total = sum(flows[:, j])
    ax.add_patch(Rectangle((0.76, y0), 0.04, total*scale, color=["#26364A", "#7956C8"][j])); ax.text(0.83, y0+total*scale/2, f"{target_names[j]} · {total}", va="center", fontweight="bold")
ax.set(xlim=(0, 1), ylim=(-0.1, 7.2)); ax.axis("off"); ax.set_title("Participant flow from source cohorts to analysis sets", loc="left", fontweight="bold")
fig.tight_layout(); fig.savefig("python-sankey.png", dpi=180); plt.close(fig)
