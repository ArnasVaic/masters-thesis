# %% Imorts

from collections import defaultdict
import csv
import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import gaussian_kde
from yag_utils.paths import diagrams_dir

# random_squares, perlin
IC_TYPE = 'random_squares'
CSV_PATH = f'py/results/duration_distr/data/{IC_TYPE}_end_time_k1.csv'
FIG_NAME = IC_TYPE.replace('_', '-')

# Right end of the point cloud x axis, None leaves it to matplotlib.
# Random squares: only 16 of the 4000 trials lie beyond 800 s
POINTS_X_MAX = {'random_squares': 800}.get(IC_TYPE)
HIST_BINS = 50

# %% Read data, save it in memory
# group durations by IC size

durations_grouped = defaultdict(list)

with open(CSV_PATH) as csv_file:
    reader = csv.DictReader(csv_file)
    for row in reader:
        key = int(row['size'])
        value = float(row['end_time'])
        durations_grouped[key].append(value)

durations_grouped = { k: np.array(v) for k, v in sorted(durations_grouped.items()) }

# %% Figure style, same as the other figures

plt.style.use('ggplot')
plt.rcParams.update({
    'font.family': 'Libertinus Serif',
    'mathtext.fontset': 'custom',
    'mathtext.it': 'Libertinus Serif:italic',
    'mathtext.rm': 'Libertinus Serif',
    'font.size': 11,
})

# %% Histogram for each size, every one on its own axes so its features are visible

fig, axes = plt.subplots(len(durations_grouped), 1, figsize=(6.2, 6), layout='constrained')
for i, (ax, (size, durations)) in enumerate(zip(axes, durations_grouped.items())):
    # Same color as the size gets in the point cloud
    ax.hist(durations, bins=HIST_BINS, color=f'C{i}')
    ax.set_title(f'$n = {size}$', loc='left', fontsize=11)
    ax.set_ylabel('Kiekis')

axes[-1].set_xlabel('Reakcijos pabaigos laikas (s)')
fig.savefig(diagrams_dir() / f'{FIG_NAME}-duration-histograms.png', dpi=300)
plt.show()

# %% Point cloud (1D) distributions for sizes

plt.figure(figsize=(6.2, 2.2), layout='constrained')
for size, durations in durations_grouped.items():
    group_size = len(durations)
    # Jitter each dot vertically around its size, so the dense parts are visible
    ys = size + 0.5 * (np.random.random(group_size) - 0.5)
    plt.scatter(durations, ys, s=6, alpha=0.3, linewidths=0)

    # Box over the points, fliers hidden since the points already show them
    plt.boxplot(durations, positions=[size], widths=1.2, orientation='horizontal', showfliers=False,
                medianprops={'color': 'black'})

    # Median value above the box, quartile values below it and pointing away from each other,
    # so they do not overlap even when the box is narrow
    q1, median, q3 = np.percentile(durations, [25, 50, 75])
    plt.text(median, size + 0.8, f'{median:.0f}', ha='center', va='bottom', fontsize=8)
    plt.text(q1, size - 0.8, f'{q1:.0f}', ha='right', va='top', fontsize=8)
    plt.text(q3, size - 0.8, f'{q3:.0f}', ha='left', va='top', fontsize=8)

plt.yticks(list(durations_grouped.keys()), [f'$n = {s}$' for s in durations_grouped.keys()])
plt.xlim(right=POINTS_X_MAX)
plt.xlabel('Reakcijos trukmė (s)')
plt.savefig(diagrams_dir() / f'{FIG_NAME}-duration-points.png', dpi=300)
plt.show()

# %% KDE of the smallest size, automatic (Scott) width against a narrower one

KDE_SIZE = 4
# Narrow enough to keep the n = 4 random squares peaks, which survive resampling of the trials
# at this width; narrower ones start to show single arrangements
KDE_WIDTH = 4.6

durations = durations_grouped[KDE_SIZE]
xs = np.linspace(0, durations.max() * 1.1, 1000)
auto = gaussian_kde(durations)
# bw_method is a factor of the standard deviation, not a width in seconds
narrow = gaussian_kde(durations, bw_method=KDE_WIDTH / durations.std(ddof=1))

plt.figure(figsize=(6.2, 2.6), layout='constrained')
plt.plot(xs, auto(xs), color='0.5', linestyle='--',
         label=f'$h = {auto.factor * durations.std(ddof=1):.0f}$ s (Scott)')
plt.plot(xs, narrow(xs), color='C0', label=f'$h = {KDE_WIDTH}$ s')

plt.xlabel('Reakcijos trukmė (s)')
plt.ylabel('Tankis')
plt.ylim(bottom=0)
plt.legend(frameon=False)
plt.savefig(diagrams_dir() / f'{FIG_NAME}-n{KDE_SIZE}-kde.png', dpi=300)
plt.show()
