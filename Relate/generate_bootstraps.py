import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import os
import sys
from ete3 import Tree
import msprime
import pyslim
import tskit
import random
from itertools import chain
import re
import scipy.stats as ss
import pickle
import itertools

def get_split_time(epoch_bins,rccr,thresh):

    xvec = []
    for i in range(1,len(epoch_bins)):
        xvec.append((epoch_bins[i] + epoch_bins[i-1])/2)
    yvec = rccr

    i=0


    while (yvec[i] < thresh):
        i=i+1

        intersectDistance = (thresh - yvec[i-1]) / (yvec[i] - yvec[i-1])

        splitTime = xvec[i-1] + (intersectDistance * (xvec[i] - xvec[i-1]))

    if 'splitTime' not in locals():
    	splitTime = 0
    return splitTime


def counts_to_rates(ccc,time_bins):
    ccr = []

    for c in ccc:
        left_boundaries = time_bins[:-1]
        right_boundaries = time_bins[1:]
        window_lengths = right_boundaries - left_boundaries
        aggregated_counts = c

        total_pairs = np.sum(aggregated_counts)
        remaining_pairs = total_pairs
        calculated_rates = np.zeros_like(aggregated_counts)
        for j in range(len(aggregated_counts)):
            C_i = aggregated_counts[j]
            delta_t = window_lengths[j]

            # Track the exact start and end pools for the window
            pairs_at_start = remaining_pairs
            pairs_at_end = remaining_pairs - C_i

            # Exact Poisson hazard calculation
            if pairs_at_start > 1e-9 and pairs_at_end > 1e-9 and delta_t > 0:
                calculated_rates[j] = -np.log(pairs_at_end / pairs_at_start) / delta_t
            else:
                calculated_rates[j] = 0.0

            remaining_pairs -= C_i
        ccr.append(calculated_rates)
    return ccr

def block_bootstrap(pop1,pop2,time_bins,set,ts_list):

    poplabels = pd.read_csv(''.join(["p",str(set),".poplabels"]),sep=" ")
    blocksDf = pickle.load(open('blocksDf.obj','rb'))
    rng = np.random.default_rng(seed=123)

    p1 = poplabels[poplabels['population'] == pop1].index
    p2 = poplabels[poplabels['population'] == pop2].index
    sample_sets = [p1,p2]
    logbins = np.logspace(np.log10(10), np.log10(100_000), num=50)
    time_bins = np.concatenate(([0],logbins, [np.inf]))

    block_counts = []
    for j in range(len(blocksDf)):
        idx = blocksDf['chr'].iloc[j] - 1
        start = blocksDf['start'].iloc[j]
        end = blocksDf['end'].iloc[j]
        ts = ts_list[idx].keep_intervals([[start, end]], simplify=False)

        modern_sample_sets = [[u for u in pop if ts.nodes_time[u] == 0.0] for pop in sample_sets]
        counts = ts.pair_coalescence_counts(
            time_windows=time_bins,
            sample_sets=modern_sample_sets,
            indexes=[(0, 0), (1, 1), (0, 1)],
            span_normalise=False
        )
        block_counts.append(counts)

    block_counts = np.asarray(block_counts)  # shape: (n_blocks, 3, len(time_bins)-1)
    n_blocks = len(block_counts)


    bootstrapRccr = []
    bootstrapSplits = []
    for i in range(100):
        boot_idxs = rng.choice(n_blocks, size=n_blocks, replace=True)
        ccc = np.sum(block_counts[boot_idxs], axis=0)
        ccr = counts_to_rates(ccc,time_bins)
        rccr = 2 * ccr[2] / (ccr[0] + ccr[1])
        split = get_split_time(time_bins, rccr, 0.5)
        bootstrapRccr.append(np.abs(rccr))
        bootstrapSplits.append(split)

    return bootstrapRccr,bootstrapSplits





all_ts = [tskit.load(''.join(['TS/chr',str(i),'_relate_masked.trees'])) for i in range(1,13)]

popPairsDf = pickle.load(open('popPairsDf.obj','rb'))

pair = sys.argv[1]

pairDf = popPairsDf[popPairsDf['pair'] == pair].reset_index(drop=True)

pop1 = pairDf[0][0]
pop2 = pairDf[1][0]
set = pairDf[2][0]

logbins = np.logspace(np.log10(10), np.log10(100_000), num=50)
time_bins = np.concatenate(([0],logbins, [np.inf]))

x,y = block_bootstrap(pop1,pop2,set,all_ts)

file = open(''.join(['BOOTSTRAPS/',pair,'_5Mb_bootstraps_RCCR.obj']), 'wb')
pickle.dump(x, file)
file.close()

file2 = open(''.join(['BOOTSTRAPS/',pair,'_5Mb_bootstraps_splits.obj']), 'wb')
pickle.dump(y, file2)
file2.close()

