# %%
# The n = 4 random squares end times, grouped by mean particle distance
#
# For every particle the distance from its centre to the nearest centre of a particle of the
# other material is taken, in particle widths, and averaged over all particles. Prints an example
# arrangement of each of the most common groups, for the figure in doc/chapters/larger-spaces.typ,
# and splits the end time density into those groups.

from collections import Counter

import matplotlib.pyplot as plt
import numpy as np
from scipy import ndimage
from scipy.signal import find_peaks
from yag_utils.batch import load_rows
from yag_utils.paths import diagrams_dir, repo_root

SIZE = 4
GROUPS = 5
CSV_PATH = repo_root() / 'py' / 'results' / 'duration_distr' / 'data' / 'random_squares_end_time_k1.csv'


def arrangement(trial):
    """Particles of the trial, rebuilt from its seed as random_rectangles does: True is c1, row 0 is the bottom."""
    blocks = np.random.default_rng([SIZE, trial]).choice(SIZE * SIZE, size=SIZE * SIZE // 2, replace=False)
    g = np.zeros((SIZE, SIZE), dtype=bool)
    g[blocks // SIZE, blocks % SIZE] = True
    return g


def distances(g):
    """Per particle, distance to the nearest particle centre of the other material."""
    # The distance transform gives every nonzero cell its distance to the nearest zero cell
    return np.where(g, ndimage.distance_transform_edt(g), ndimage.distance_transform_edt(~g))


def symbol(d2):
    """Distance written from its square, which is a whole number between particle centres: 2 -> √2, 4 -> 2."""
    root = round(d2**0.5)
    return str(root) if root * root == d2 else f'√{d2}'


def composition(d):
    """Particles farther than 1, e.g. "1×√2, 1×2"."""
    far = Counter(round(v * v) for v in d.ravel() if v > 1.001)
    return ', '.join(f'{k}×{symbol(d2)}' for d2, k in sorted(far.items())) or 'visos 1'


# %% Read the n = 4 trials and group them by mean distance

rows = [r for r in load_rows(CSV_PATH) if int(r['size']) == SIZE]
trials = [int(r['trial']) for r in rows]
T = np.array([float(r['end_time']) for r in rows])
grids = [arrangement(t) for t in trials]
dists = [distances(g) for g in grids]
means = np.array([round(d.mean(), 4) for d in dists])
top = sorted(m for m, _ in Counter(means).most_common(GROUPS))

# %% Example of each group, the trial closest to the group median
# Printed as strings for the figure: one string per row from the bottom, 0 is c1 and 1 is c2.
# Each mark is a particle farther than 1 with one of its nearest particles of the other material:
# (i, j, nearest i, nearest j, distance)

for m in top:
    idx = np.flatnonzero(means == m)
    k = idx[np.argmin(np.abs(T[idx] - np.median(T[idx])))]
    g, d = grids[k], dists[k]

    marks = []
    for j, i in np.argwhere(d > 1.001):
        others = np.argwhere(g != g[j, i])
        jj, ii = others[np.argmin(((others - (j, i)) ** 2).sum(axis=1))]
        marks.append((int(i), int(j), int(ii), int(jj), symbol(round(d[j, i] ** 2))))

    rows_str = ' '.join(''.join('0' if v else '1' for v in row) for row in g)
    print(f'mean {m:.3f} ({composition(d)}), trial {trials[k]}, end time {T[k]:.1f} s: "{rows_str}" marks {marks}')
    print(f'    {len(idx)} trials, median {np.median(T[idx]):.1f} s, range {T[idx].min():.0f}-{T[idx].max():.0f} s')

# %% End time density split into the groups

plt.style.use('ggplot')
plt.rcParams.update({
    'font.family': 'Libertinus Serif',
    'mathtext.fontset': 'custom',
    'mathtext.it': 'Libertinus Serif:italic',
    'mathtext.rm': 'Libertinus Serif',
    'font.size': 11,
})

# Smoothing width (s), the same as the narrow KDE of duration_distr.py: the peaks it shows survive
# resampling of the trials, while the automatic (Scott) width, about 14 s, merges them. Every part
# uses it too, and is scaled by its share of the trials, so the parts add up to the full curve
h = 4.6
xs = np.linspace(0, 320, 800)


def part(t):
    return np.exp(-0.5 * ((xs[:, None] - t[None, :]) / h) ** 2).sum(axis=1) / (len(T) * h * np.sqrt(2 * np.pi))


# Not the ggplot colors, one of them is the grey of the other trials
COLORS = ['#2a78d6', '#eb6834', '#1baf7a', '#eda100', '#6250d6']

plt.figure(figsize=(6.6, 3.8), layout='constrained')
for color, m in zip(COLORS, top):
    sel = means == m
    plt.plot(xs, part(T[sel]), color=color, label=f'vid. {m:.3f}: {composition(dists[np.argmax(sel)])} ({sel.sum()})')

rest = ~np.isin(means, top)
plt.plot(xs, part(T[rest]), color='0.55', label=f'kitos ({rest.sum()})')

total = part(T)
plt.plot(xs, total, color='0.15', linestyle='--', label=f'visos ($n = {SIZE}$)')
# Only peaks rising at least 5% of the curve's height above their surroundings, the smaller
# bumps of this width do not survive resampling
for p in xs[find_peaks(total, prominence=0.05 * total.max())[0]]:
    plt.axvline(p, color='0.15', linestyle=':', linewidth=1)

plt.xlim(0, 320)
plt.ylim(bottom=0)
plt.xlabel('Reakcijos trukmė (s)')
plt.ylabel('Tankis')
plt.legend(frameon=False, fontsize=8.5)
plt.savefig(diagrams_dir() / 'n4-end-time-by-mean-distance.png', dpi=300)
plt.show()
