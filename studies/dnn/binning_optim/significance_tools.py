import numpy as np
import math
import hist


def compute_asimvov_significance_squared(s, b, sigma_B=0.):
    """ Asimov significance squared. sigma_B is relative
    Taken from https://root.cern.ch/doc/master/RooStatsUtils_8cxx_source.html#l00059
    """
    if isinstance(s, float):
        S, B = s, b 
    else:
        S, B = np.float64(s.value), np.float64(b.value)
    # return S/(3/2+np.sqrt(B)) # 3=nb of sigmas  # this formula (from Punzi paper) has the davantage to be proportionnal to signal, but it does not take into account uncertainties
    
    if sigma_B == 0.:
        return np.where(B>0, 2.*( (S+B) * np.log(1. + S/B) -S ), 0.)
    else:
        if sigma_B == "MCstat":
            sigma_B = np.sqrt(b.variance)
        else:
            assert not isinstance(sigma_B, str)
            sigma_B = B*sigma_B
        assert np.all(np.square(sigma_B)/B>1e-12)
        sb2 = np.square(sigma_B)
        bpsb2 = B + sb2
        b2 = np.square(B)
        spb = S+B
        return 2.*( (spb)* np.log( ( spb)*(bpsb2)/(b2+ spb*sb2) ) - (b2/sb2) * np.log(1. + ( sb2 * S)/(B * bpsb2) ) )

def compute_asimov_significance_batched(S, B, sigma_B=0.):
    return np.sqrt(compute_asimvov_significance_squared(S, B, sigma_B=sigma_B))
def compute_asimov_significance(S, B, sigma_B=0.): # this functions combines the significances
    return np.sqrt(np.sum(compute_asimvov_significance_squared(S, B, sigma_B=sigma_B)))

def compare_significance_sq_merging(S1, B1, S2, B2, sigma_B=0.):
    """ Compute the significance for two hypotheses : bins separetyd or bins merged """
    return compute_asimvov_significance_squared(S1, B1, sigma_B=sigma_B)+compute_asimvov_significance_squared(S2, B2, sigma_B=sigma_B), compute_asimvov_significance_squared(S1+S2, B1+B2, sigma_B=sigma_B)
def compare_significance_merging(total_sign_sq, S1, B1, S2, B2, sigma_B=0.):
    """ 
    total_sign_sq should be the total sign. with bins split
    Split : sqrt(total)
    Merged : sqrt(total - split + merged)
        as total - split = significance in all other bins
    """
    split, merged = compare_significance_sq_merging(S1, B1, S2, B2, sigma_B=sigma_B)
    if total_sign_sq - split + merged < 0:
        if total_sign_sq - split + merged > -1e12: return 0
        else: raise ValueError(total_sign_sq - split + merged)
    return math.sqrt(total_sign_sq - split + merged)

    #return S/np.where(B>0, np.sqrt(B), np.inf)
def compute_SoverB(S, B):
    return S/np.where(B>0, B, np.inf)
def compute_SoverB_uncertainty(S, B):
    return S.value/B.value * np.sqrt(S.variance/np.square(S.value) + B.variance/np.square(B.value))
def compute_significance_uncertainty(S, B): # assume sign=S/sqrt(B)
    return np.sqrt(S.variance/B.value + np.square(S.value)*B.variance/(4*np.power(B.value, 3)))
    #return S.value/B.value * np.sqrt(S.variance/np.square(S.value) + B.variance/np.square(B.value))

def equivalent_unweighted(v): # equivalent unweighted events
    return v.value**2/v.variance
def rel_stat_uncert(v): # relative stat error. cutting on this is equivalent to equivalent unweighted events.  1/sqrt(x) <-> 1/y**2
    return math.sqrt(v.variance)/v.value if v.value >0 else math.inf
