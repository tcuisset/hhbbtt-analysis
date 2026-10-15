
import hist

from significance_tools import rel_stat_uncert

# def cumulative
def check_bkg_rules(S, B, bkgs, total_B_threshold=0.4, S_threshold=0.2, procs_thresholds={"dy":0.5, "tt":0.3}, ignore_signal=False, min_bkg_expected=0.):
    if B.value <=0.: return False
    return (
        all(rel_stat_uncert(bkgs[proc])<thresh for proc, thresh in procs_thresholds.items()) 
        and (ignore_signal or rel_stat_uncert(S) < S_threshold)
        and rel_stat_uncert(B) < total_B_threshold
        and B.value >= min_bkg_expected
    )


def rebin_bkg_rules(S, B, bkgs):
    cursor = S.axes[0].size-2 # upper bin is -1, we want at least one bin so -2
    upper = S.axes[0].size-1
    bounds = [S.axes[0].size]
    while cursor>=0:
        sl = slice(cursor, upper, hist.sum)
        if check_bkg_rules(S[sl], B[sl], {key:h[sl] for key, h in bkgs.items()}):
            bounds.append(cursor)
            upper = cursor
        cursor =  cursor -1
    # last bin needs special treatment. We need to add the last bin, eventually merging with penultimate in case the last bin would not pass bkg reqs
    if bounds[-1] != 0:
        sl = slice(0, bounds[-1], hist.sum)
        if check_bkg_rules(S[sl], B[sl], {key:h[sl] for key, h in bkgs.items()}): 
            bounds.append(0)
        else:
            bounds[-1] = 0
    return list(reversed(bounds))


class BkgReqError(Exception):
    def __init__(self, message, *args):            
        
        if len(args) >= 2:
            self.s, self.b = args
            message += f" S={self.s} B={self.b}"

        super().__init__(message)
