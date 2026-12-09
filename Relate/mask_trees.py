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


ts = tskit.load(''.join(["TS/chr",str(chr),"_relate.trees"]))

mask_df = pd.read_csv("unmappable_Shuhui.bed", sep="\t", header=None, usecols=[0, 1, 2], names=["chrom", "start", "end"], dtype={"chrom": str})
mask_df["ulen"] = mask_df["end"] - mask_df["start"]

chr_intervals = mask_df.loc[mask_df["chrom"] == str(chr), ["start", "end"]].to_numpy()
chr_intervals = np.clip(chr_intervals, 0, ts.sequence_length)
chr_intervals = chr_intervals[chr_intervals[:, 0] < chr_intervals[:, 1]]

ts_callable = ts.delete_intervals(chr_intervals, simplify=False)


ts_callable.dump(''.join(['TS/chr',str(chr),'_relate_masked.trees']))

