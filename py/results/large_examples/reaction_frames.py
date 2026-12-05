# %%
# Density frames of the reaction for each larger initial condition, laid out like
# complex_reaction_dynamics_example.png from the verification section: rows are time
# snapshots, columns are species.
#
# The setup matches duration_distr/duration_trials.py, and a trial is seeded the same way
# (default_rng([size, seed])), so SEEDS can also point at a specific trial from its results.

import matplotlib as mpl
import matplotlib.pyplot as plt
import numpy as np
import yag_model as ym
from yag_utils import particles
from yag_utils.channels import ALL, channel_indices, labels
from yag_utils.paths import diagrams_dir

SIZE = 8

# Pick whichever looks nice, checkerboard ignores its seed
SEEDS = {
    "checkerboard": 0,
    "random_rectangles": 0,
    "perlin": 0,
}

# Snapshot times as fractions of the reaction end time, the first captured frame is the initial condition
FRACTIONS = [0.0, 0.05, 0.2, 0.5, 1.0]

C1, C2 = 5.0, 3.0
D = [1e-2] * 5
K = [1.0, 0.5, 0.1]

CELLS_PER_PARTICLE = 20
PARTICLE_SIZE = 1.0
THRESHOLD = 10e-2

DT_0 = 2e-3
R = 1.01
UPPER_BOUND = 0.2

# Capture every this many steps, the snapshots are the captured frames closest to FRACTIONS
STRIDE = 5

SAVE = True


def solve(ic_name: str, size: int, seed: int):
    disc = ym.discretization(
        mesh_resolution=(CELLS_PER_PARTICLE * size, CELLS_PER_PARTICLE * size),
        physical_size=(PARTICLE_SIZE * size, PARTICLE_SIZE * size),
    )
    config = ym.solver_config(
        discretization=disc,
        step=ym.clamped_geometric_step(dt_0=DT_0, r=R, upper_bound=UPPER_BOUND),
        brake=ym.reagent_mass_threshold_brake(threshold=THRESHOLD),
        capture=ym.capture_config(
            channels=ALL,
            reducer=ym.reducers.density_field(),
            trigger=ym.stride_trigger(every=STRIDE),
            sink=ym.in_memory_sink(),
        ),
    )
    rng = np.random.default_rng([size, seed])
    ic = particles.PARTICLE_ICS[ic_name].build(disc, size, C1, C2, rng)
    return ym.solve(config, ic, ym.model_params(D=D, k=K)).all()


# %%
results = {name: solve(name, SIZE, seed) for name, seed in SEEDS.items()}

for name, (rho, t) in results.items():
    print(f"{name}: {len(t)} frames, end time {t[-1]:.1f} s")

# %%

plt.style.use("ggplot")

mpl.rcParams.update({
    "font.family": "Libertinus Serif",
    "figure.dpi": 150,
    "font.size": 16,
    "axes.labelsize": 20,
    "axes.titlesize": 20,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "grid.alpha": 0.3,
    "mathtext.fontset": "custom",
    "mathtext.rm": "Libertinus Serif",
    "mathtext.it": "Libertinus Serif",
    "mathtext.bf": "Libertinus Serif",
})

label_style = dict(fontsize=20, color="black")


def snapshot_frames(t: np.ndarray, fractions: list[float]) -> list[int]:
    """Indices of the captured frames closest to the given fractions of the end time."""
    return [int(np.abs(t - f * t[-1]).argmin()) for f in fractions]


def plot_frames(rho, t, channels, frames, filename):
    """Grid of density fields: rows are time snapshots, columns are channels."""
    species = [i + 1 for i in channel_indices(channels)]
    names = labels(channels)
    n_materials = len(species)

    # Per-channel color scale, shared across time snapshots
    vmin = rho.min(axis=(0, 2, 3))
    vmax = rho.max(axis=(0, 2, 3))

    fig, axes = plt.subplots(
        len(frames),
        n_materials,
        figsize=(2.5 * n_materials, 2.2 * len(frames)),
        constrained_layout=True,
    )

    for row, frame in enumerate(frames):
        for col in range(n_materials):
            ax = axes[row, col]
            im = ax.imshow(
                rho[frame, col],
                cmap="viridis",
                vmin=vmin[col],
                vmax=vmax[col],
                origin="lower",
            )
            ax.set_xticks([])
            ax.set_yticks([])

            if row == 0:
                ax.set_title(rf"$\rho_{{{species[col]}}}$ ({names[col]})", **label_style)

            if col == 0:
                ax.set_ylabel(
                    f"$t = {t[frame]:.0f}$ s",
                    **label_style,
                    rotation=0,
                    labelpad=45,
                    va="center",
                )

            if row == len(frames) - 1:
                cbar = fig.colorbar(im, ax=axes[:, col], location="bottom", shrink=0.9)
                cbar.set_ticks(
                    [vmin[col], vmax[col]],
                    labels=[
                        "0" if abs(v) < 1e-3 * vmax[col] else f"{v:.3g}"
                        for v in (vmin[col], vmax[col])
                    ],
                )
                cbar.ax.tick_params(labelsize=label_style["fontsize"] - 4, labelcolor="black")
                lo, hi = cbar.ax.get_xticklabels()
                lo.set_horizontalalignment("left")
                hi.set_horizontalalignment("right")

    if SAVE:
        plt.savefig(diagrams_dir() / filename, dpi=300)
    plt.show()


for name, (rho, t) in results.items():
    frames = snapshot_frames(t, FRACTIONS)
    plot_frames(rho, t, ALL, frames, f"{name.replace('_', '-')}-reaction-frames.png")
