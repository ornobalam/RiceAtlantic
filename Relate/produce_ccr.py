import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import os
import sys
import copy
import tskit
import random
from itertools import chain
import re
import pickle
import itertools



chr=sys.argv[1]

set=sys.argv[2]

ts = tskit.load(''.join(['TS/chr',str(chr),'_relate_masked.trees']))




poplabels = pd.read_csv(''.join(["p",str(set),".poplabels"]),sep=" ")
pop_pairs = pd.read_csv(''.join(["pop_pairs_",str(set),".txt"]),sep=" ",header=None)

logbins = np.logspace(np.log10(10), np.log10(100_000), num=50)
time_bins = np.concatenate(([0],logbins, [np.inf]))

for i in range(len(pop_pairs)):
    pop1 = pop_pairs[0][i]
    pop2 = pop_pairs[1][i]
    p1 = poplabels[poplabels['population'] == pop1].index
    p2 = poplabels[poplabels['population'] == pop2].index
    sample_sets = [p1,p2]
    modern_sample_sets = [[u for u in pop if ts.nodes_time[u] == 0.0] for pop in sample_sets]

    ccr = ts.pair_coalescence_rates(time_windows=time_bins,sample_sets=modern_sample_sets,indexes=[(0,0),(1,1),(0,1)])
    ccr_counts = ts.pair_coalescence_counts(time_windows=time_bins,sample_sets=modern_sample_sets,indexes=[(0,0),(1,1),(0,1)],span_normalise=False) 
    file = open(''.join(["PAIRWISE_TMRCAS/",pop1,"_",pop2,"_chr",str(chr),"_ccr.obj"]), 'wb') 
    pickle.dump(ccr, file)  
    file.close()

    file2 = open(''.join(["PAIRWISE_TMRCAS/",pop1,"_",pop2,"_chr",str(chr),"_ccr_counts.obj"]), 'wb') 
    pickle.dump(ccr_counts, file2)  
    file2.close()



