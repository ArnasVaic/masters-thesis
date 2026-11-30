# %%
# Reaction end time over many random particle arrangements, for several sizes
#
# Size n means n x n particles of 1 um. The arrangement comes from particles.PARTICLE_ICS and is
# picked with the IC environment variable, e.g. `IC=random_rectangles python end_time_trials.py`.
# Each finished trial is appended to the results file right away, so an interrupted run resumes
# where it stopped. Delete the file after changing the setup below.

import os

import numpy as np
import yag_model as yag
from tqdm.auto import tqdm
from yag_utils import particles
from yag_utils.batch import csv_appender, load_rows, run_batch
from yag_utils.paths import repo_root

IC = os.environ.get("IC", "perlin")
# Random rectangles are stored under their older name
NAME = {"random_rectangles": "random_squares"}.get(IC, IC)
RESULTS_PATH = repo_root() / "py" / "results" / "duration_distr" / "data" / f"{NAME}_end_time_k1.csv"

SIZES = [4, 8, 12, 16]
TRIALS_PER_SIZE = 1000

C1, C2 = 5.0, 3.0
D = [1e-2] * 5
K = [1.0, 0.5, 0.1]

# Not particles.discretization, it uses 0.5 um particles
CELLS_PER_PARTICLE = 20
PARTICLE_SIZE = 1.0

# The reaction ends when the reagent mass drops to this part of the original
THRESHOLD = 10e-2

# Too large a step does not blow up, the reagents collapse and the solve ends far too early with
# finite values. dt reaches the bound at about t = UPPER_BOUND / (R - 1) = 20, well before the
# shortest true end times, so such a trial would stand out as an early cluster.
DT_0 = 2e-3
R = 1.01
UPPER_BOUND = 0.2

# The solver is single threaded and this machine has no hyperthreading, so one worker per core
WORKERS = os.cpu_count() or 1


def reaction_end_time(size: int, trial: int) -> float:
    disc = yag.discretization(
        mesh_resolution=(CELLS_PER_PARTICLE * size, CELLS_PER_PARTICLE * size),
        physical_size=(PARTICLE_SIZE * size, PARTICLE_SIZE * size),
    )
    config = yag.solver_config(
        discretization=disc,
        step=yag.clamped_geometric_step(dt_0=DT_0, r=R, upper_bound=UPPER_BOUND),
        brake=yag.reagent_mass_threshold_brake(threshold=THRESHOLD),
        # Only the time of the last frame is needed, total mass keeps the frame tiny
        capture=yag.capture_config(
            reducer=yag.reducers.total_mass(),
            trigger=yag.last_frame_trigger(),
        ),
    )
    # Other scripts rebuild a trial's arrangement from this same seed
    rng = np.random.default_rng([size, trial])
    ic = particles.PARTICLE_ICS[IC].build(disc, size, C1, C2, rng)

    masses, times = yag.solve(config, ic, yag.model_params(D=D, k=K)).all()
    if not np.isfinite(masses).all():
        raise RuntimeError(f"Solution blew up for size {size}, trial {trial}")
    return float(times[-1])


# %%
done = {(int(r["size"]), int(r["trial"])) for r in load_rows(RESULTS_PATH)}
todo = [(s, t) for s in SIZES for t in range(TRIALS_PER_SIZE) if (s, t) not in done]

with csv_appender(RESULTS_PATH, ["size", "trial", "end_time"]) as append, tqdm(total=len(todo)) as bar:

    def record(task, t_end):
        size, trial = task
        append({"size": size, "trial": trial, "end_time": t_end})
        bar.update()

    run_batch(reaction_end_time, todo, record, workers=WORKERS)
