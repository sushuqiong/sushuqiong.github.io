import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

from matplotlib.patches import Ellipse, Rectangle
from matplotlib.colors import LinearSegmentedColormap, Normalize
from matplotlib.cm import ScalarMappable

from sklearn.ensemble import RandomForestRegressor
from sklearn.model_selection import train_test_split
from sklearn.metrics import r2_score


# ============================================================
# 1. 虚构医学相关数据
# ============================================================

np.random.seed(20260704)

n = 360

latent_metabolic = np.random.normal(0, 1, n)
latent_inflammation = 0.45 * latent_metabolic + np.random.normal(0, 1, n)
latent_kidney = -0.35 * latent_metabolic + np.random.normal(0, 1, n)
latent_pressure = 0.35 * latent_metabolic + np.random.normal(0, 1, n)

age = np.random.normal(58, 11, n)
bmi = 27 + 3.8 * latent_metabolic + np.random.normal(0, 1.8, n)
hba1c = 5.6 + 0.45 * latent_metabolic + np.random.normal(0, 0.28, n)
glucose = 96 + 13 * latent_metabolic + np.random.normal(0, 7, n)
ldl = 112 + 14 * latent_metabolic + np.random.normal(0, 11, n)
hdl = 54 - 5.8 * latent_metabolic + np.random.normal(0, 5, n)
triglyceride = 130 + 32 * latent_metabolic + np.random.normal(0, 24, n)
crp = 2.1 + 1.15 * latent_inflammation + np.random.normal(0, 0.55, n)
sbp = 121 + 9 * latent_pressure + 0.18 * (age - 58) + np.random.normal(0, 7, n)
egfr = 95 + 7.5 * latent_kidney - 0.35 * (age - 58) + np.random.normal(0, 6, n)
albumin = 42 - 1.1 * latent_inflammation + 0.05 * egfr + np.random.normal(0, 1.6, n)
wbc = 6.2 + 0.65 * latent_inflammation + np.random.normal(0, 0.75, n)

cardio_risk = (
    0.32 * (age - age.mean()) / age.std()
    + 0.26 * (sbp - sbp.mean()) / sbp.std()
    + 0.24 * (hba1c - hba1c.mean()) / hba1c.std()
    + 0.22 * (crp - crp.mean()) / crp.std()
    + 0.18 * (ldl - ldl.mean()) / ldl.std()
    - 0.20 * (egfr - egfr.mean()) / egfr.std()
    - 0.16 * (hdl - hdl.mean()) / hdl.std()
    + np.random.normal(0, 0.55, n)
)

df = pd.DataFrame({
    "Age": age,
    "BMI": bmi,
    "HbA1c": hba1c,
    "Glucose": glucose,
    "LDL": ldl,
    "HDL": hdl,
    "Triglyceride": triglyceride,
    "CRP": crp,
    "SBP": sbp,
    "eGFR": egfr,
    "Albumin": albumin,
    "WBC": wbc,
    "CardioRisk": cardio_risk
})


# ============================================================
# 2. 随机森林特征重要性
# ============================================================

target = "CardioRisk"
features = [c for c in df.columns if c != target]

X = df[features]
y = df[target]

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.25, random_state=42
)

rf = RandomForestRegressor(
    n_estimators=600,
    max_depth=7,
    min_samples_leaf=4,
    random_state=42,
    n_jobs=-1
)

rf.fit(X_train, y_train)
y_pred = rf.predict(X_test)
r2 = r2_score(y_test, y_pred)

importance = pd.Series(
    rf.feature_importances_,
    index=features
).sort_values(ascending=False)

importance = importance.iloc[:8]
ordered_features = importance.index.tolist()

plot_df = df[ordered_features + [target]]
corr_matrix = plot_df.corr()
labels = corr_matrix.columns.tolist()


# ============================================================
# 3. 绘图函数
# ============================================================

def draw_corr_importance_combo(corr_matrix, importance, labels, r2):
    cmap = LinearSegmentedColormap.from_list(
        "clinical_corr",
        ["#4B006E", "#2A7F9E", "#28A982", "#F7E225"]
    )
    norm = Normalize(vmin=-1, vmax=1)

    fig = plt.figure(figsize=(12, 11), facecolor="white")

    # 左下角柱状图
    ax_bar = fig.add_axes([0.09, 0.07, 0.74, 0.27])

    # 右上角相关性热图
    ax_corr = fig.add_axes([0.27, 0.41, 0.58, 0.50])
    cax = fig.add_axes([0.89, 0.41, 0.025, 0.50])

    # ----------------------------
    # A. 相关性椭圆热图
    # ----------------------------
    n_var = len(labels)

    for i in range(n_var):
        for j in range(n_var):
            if j < i:
                continue

            ax_corr.add_patch(
                Rectangle(
                    (j - 0.5, i - 0.5),
                    1,
                    1,
                    facecolor="white",
                    edgecolor="#D7D7D7",
                    linewidth=0.9,
                    zorder=0
                )
            )

            if i == j:
                ax_corr.text(
                    j,
                    i,
                    labels[i],
                    ha="center",
                    va="center",
                    fontsize=9,
                    fontweight="bold",
                    fontfamily="serif"
                )
            else:
                r = corr_matrix.iloc[i, j]

                ellipse_width = 0.86
                ellipse_height = 0.12 + 0.74 * (1 - abs(r))
                ellipse_angle = 45 if r >= 0 else -45

                ell = Ellipse(
                    (j, i),
                    width=ellipse_width,
                    height=ellipse_height,
                    angle=ellipse_angle,
                    facecolor=cmap(norm(r)),
                    edgecolor="none",
                    alpha=0.96,
                    zorder=2
                )
                ax_corr.add_patch(ell)

                txt = "0" if abs(r) < 0.005 else f"{r:.2f}"
                text_color = "white" if abs(r) > 0.72 else "black"

                ax_corr.text(
                    j,
                    i,
                    txt,
                    ha="center",
                    va="center",
                    fontsize=8.4,
                    color=text_color,
                    zorder=3
                )

    ax_corr.set_xlim(-0.5, n_var - 0.5)
    ax_corr.set_ylim(n_var - 0.5, -0.5)
    ax_corr.set_xticks([])
    ax_corr.set_yticks([])

    for spine in ax_corr.spines.values():
        spine.set_visible(True)
        spine.set_linewidth(1.7)
        spine.set_color("black")

    ax_corr.set_title(
        "A  Correlation structure of clinical indicators",
        loc="left",
        fontsize=15,
        fontweight="bold",
        pad=10
    )

    sm = ScalarMappable(norm=norm, cmap=cmap)
    cb = fig.colorbar(sm, cax=cax)
    cb.set_label("Pearson correlation", fontsize=12, fontweight="bold")
    cb.ax.tick_params(labelsize=10, width=1.2)
    cb.outline.set_linewidth(1.3)

    # ----------------------------
    # B. 特征重要性柱状图
    # ----------------------------
    bar_features = importance.index.tolist()
    bar_values = importance.values

    bar_colors = cmap(np.linspace(0.03, 0.97, len(bar_values)))

    bars = ax_bar.bar(
        bar_features,
        bar_values,
        color=bar_colors,
        edgecolor="black",
        linewidth=0.9,
        width=0.62
    )

    for bar, val in zip(bars, bar_values):
        ax_bar.text(
            bar.get_x() + bar.get_width() / 2,
            val + max(bar_values) * 0.025,
            f"{val:.3f}",
            ha="center",
            va="bottom",
            fontsize=9.3,
            rotation=34,
            fontfamily="serif"
        )

    ax_bar.set_ylabel(
        "Feature importance",
        fontsize=15,
        fontweight="bold",
        fontfamily="serif"
    )

    ax_bar.set_title(
        f"B  Random forest feature importance  (test R² = {r2:.2f})",
        loc="left",
        fontsize=15,
        fontweight="bold",
        pad=8
    )

    ax_bar.set_ylim(0, max(bar_values) * 1.25)
    ax_bar.grid(axis="y", linestyle=":", linewidth=0.7, alpha=0.35)

    ax_bar.tick_params(axis="x", labelrotation=38, labelsize=11, width=1.4)
    ax_bar.tick_params(axis="y", labelsize=11, width=1.4)

    for label in ax_bar.get_xticklabels():
        label.set_fontweight("bold")
        label.set_fontfamily("serif")

    for label in ax_bar.get_yticklabels():
        label.set_fontweight("bold")

    ax_bar.spines["top"].set_visible(False)
    ax_bar.spines["right"].set_visible(False)
    ax_bar.spines["bottom"].set_linewidth(1.8)
    ax_bar.spines["left"].set_linewidth(1.8)

    fig.suptitle(
        "Clinical Predictors: Correlation Map and Model Importance",
        fontsize=18,
        fontweight="bold",
        y=0.985
    )

    # 保存到当前工作目录。
    png_path = "clinical-corr-importance-combo.png"
    pdf_path = "clinical-corr-importance-combo.pdf"

    fig.savefig(png_path, dpi=300, bbox_inches="tight", facecolor="white")
    fig.savefig(pdf_path, bbox_inches="tight", facecolor="white")

    print(f"Saved PNG: {png_path}")
    print(f"Saved PDF: {pdf_path}")

    plt.close(fig)


# ============================================================
# 4. 执行绘图
# ============================================================

draw_corr_importance_combo(
    corr_matrix=corr_matrix,
    importance=importance,
    labels=labels,
    r2=r2
)
