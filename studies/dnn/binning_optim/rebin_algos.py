import numpy as np
import math
import hist

from binning_rules import BkgReqError, check_bkg_rules
from significance_tools import compare_significance_sq_merging, compute_asimvov_significance_squared, compute_significance_uncertainty, compute_SoverB_uncertainty, compare_significance_merging


def rebin_significance_v3(S, B, bkgs, insignificant_threshold_vsInitial=0.01, insignificant_threshold_vsCurrent=0.005, sparse_bin_threshold=0, multiplicator_sparse_bins=2, debug=False, check_bkg_settings=dict(), sigma_B=0.):
    """ algo merging bins ordered by S/B criteria"""
    nbins = S.axes[0].size
    if S[::hist.sum].value <=0: return [0, nbins], dict()
    
    # Step 1 : rebin respecting background rules
    cursor = S.axes[0].size-1 # upper bin is -1, we
    bounds = [S.axes[0].size]
    
    while cursor>=0:
        sl = slice(cursor, bounds[-1], hist.sum)
        cursor_x = S.axes[0].bin(cursor)[0]
        if check_bkg_rules(S[sl], B[sl], {key:h[sl] for key, h in bkgs.items()}, **check_bkg_settings):
            # possible bin creation
            # s, b = S[sl], B[sl
            if debug: print(f"{cursor_x} ({cursor}) : Splitting")
            bounds.append(cursor)
        cursor = cursor-1
    
    # last bin needs special treatment. We need to add the last bin, eventually merging with penultimate in case the last bin would not pass bkg reqs
    if bounds[-1] != 0:
        sl = slice(0, bounds[-1], hist.sum)
        s, b = S[sl], B[sl]
        if check_bkg_rules(s, b, {key:h[sl] for key, h in bkgs.items()}, **check_bkg_settings, ignore_signal=True): # the last bin is allowed to be bkg-only 
            bounds.append(0)
        elif len(bounds) > 1:
            bounds[-1] = 0
        else:
            raise BkgReqError(f"Warning no bin passing stat. requirements : [S]={rel_stat_uncert(s)}", s, b)
            bounds.append(0) # just make one bin

    bounds = list(reversed(bounds))
    
    significances_sq_step1, significance_errors_step1, significance_step1_midx, sOverB, sOverB_uncert = [], [], [], [], [] #
    for bound_low, bound_high in zip(bounds, bounds[1:]):
        sl = slice(bound_low, bound_high, hist.sum)
        s, b = S[sl], B[sl]
        significances_sq_step1.append(compute_asimvov_significance_squared(s, b, sigma_B=sigma_B)), significance_errors_step1.append(compute_significance_uncertainty(s, b))
        significance_step1_midx.append((S.axes[0].edges[bound_low]+S.axes[0].edges[bound_high])/2)
        sOverB.append(s.value/b.value)
        sOverB_uncert.append(compute_SoverB_uncertainty(s, b))
    total_significance_sq = sum(significances_sq_step1)
    if total_significance_sq < -1e10: raise ValueError(total_significance_sq)
    total_significance = math.sqrt(total_significance_sq) if total_significance_sq >=0 else 0


    
    removed_bounds_step2 = []
    while len(bounds) > 2:
        has_merged = False
        # compute significances of each merged bin
        significances_sq = []
        for bound_low, bound_high in zip(bounds, bounds[1:]):
            sl = slice(bound_low, bound_high, hist.sum)
            s, b = S[sl], B[sl]
            significances_sq.append(compute_asimvov_significance_squared(s, b, sigma_B=sigma_B))#, significance_errors.append(compute_significance_uncertainty(s, b))
            #significance_step1_midx.append((S.axes[0].edges[bound_low]+S.axes[0].edges[bound_high])/2)
            # sOverB.append(s.value/b.value)
            #sOverB_uncert.append(compute_SoverB_uncertainty(s, b))
        total_significance_sq = np.sum(significances_sq)
        min_idxs = np.argsort(np.sqrt(significances_sq))
        for min_i in min_idxs:
            if min_i+2 >= len(bounds): continue
            bound_low, bound_mid, bound_high = bounds[min_i], bounds[min_i+1], bounds[min_i+2]
            sl = slice(bound_low, bound_mid, hist.sum)
            s1, b1 = S[sl], B[sl] # values in bin 1 ie [bound_low-bound_mid]
            sl = slice(bound_mid, bound_high, hist.sum)
            s2, b2 = S[sl], B[sl]

            sig_split, sig_merged = compare_significance_sq_merging(s1, b1, s2, b2, sigma_B=sigma_B)
            if debug: print(f"Checking {S.axes[0].bin(bound_mid)[0]} ({bound_mid})  : Sign. split={sig_split} merged={sig_merged} (total sign={math.sqrt(total_significance_sq)}) realtive ratio={math.sqrt(sig_merged)/math.sqrt(sig_split)}    absolute ratio={np.sqrt(total_significance_sq - sig_split+ sig_merged)/np.sqrt(total_significance_sq)}")
            if min(b1.value, b2.value) < 5:
                split_merged_relative_threshold, total_significance_threshold = 0.1, 0.2
            elif min(b1.value, b2.value) < 10:
                split_merged_relative_threshold, total_significance_threshold = 0.08, 0.15
            else:
                split_merged_relative_threshold, total_significance_threshold = 0.04, 0.07
            #    the merged sign is more than 99 % worse than the split one                                  the total significance considering the meregd bins is at least 95% of the total signif
            if math.sqrt(sig_merged) >= (1-split_merged_relative_threshold)*math.sqrt(sig_split) or np.sqrt(total_significance_sq - sig_split+ sig_merged) >= (1-total_significance_threshold)*np.sqrt(total_significance_sq): 
                bounds.pop(min_i+1)
                removed_bounds_step2.append(bounds[min_i+1])
                has_merged = True
                break
        if not has_merged: break
    return bounds, dict(significance_step1_midx=significance_step1_midx, significance_step1=np.sqrt(significances_sq_step1), significance_error_step1=significance_errors_step1, sOverB_step1=sOverB, sOverB_error_step1=sOverB_uncert, removed_bounds_step2=removed_bounds_step2)


def rebin_significance_v2(S, B, bkgs, insignificant_threshold_vsInitial=0.01, insignificant_threshold_vsCurrent=0.005, sparse_bin_threshold=0, multiplicator_sparse_bins=2, debug=False, check_bkg_settings=dict(), sigma_B=0.):
    """ rebinning algo starting right to left then passing left to right """
    if S[::hist.sum].value <=0: return [0, S.axes[0].size], dict()
    
    # Step 1 : rebin respecting background rules
    cursor = S.axes[0].size-1 # upper bin is -1, we
    bounds = [S.axes[0].size]
    
    while cursor>=0:
        sl = slice(cursor, bounds[-1], hist.sum)
        cursor_x = S.axes[0].bin(cursor)[0]
        if check_bkg_rules(S[sl], B[sl], {key:h[sl] for key, h in bkgs.items()}, **check_bkg_settings):
            # possible bin creation
            # s, b = S[sl], B[sl]
            merge_into_previous = False
            if len(bounds) >= 2:
                s1, b1 = S[sl], B[sl] # values in bin 1 ie [bound_low-bound_mid]
                sl2 = slice(bounds[-1], bounds[-2], hist.sum) # previous bin
                s2, b2 = S[sl2], B[sl2]
                
                sig_split, sig_merged = compare_significance_sq_merging(s1, b1, s2, b2, sigma_B=sigma_B)
                if math.sqrt(sig_merged) >= 0.9999*math.sqrt(sig_split) or compute_asimvov_significance_squared(s1, b1, sigma_B=sigma_B) > compute_asimvov_significance_squared(s2, b2, sigma_B=sigma_B):
                    merge_into_previous = True

            if merge_into_previous:
                if debug: print(f"{cursor_x} ({cursor}) : Merge into previous sig_split={sig_split} sig_merged={sig_merged} sig_cur={compute_asimvov_significance_squared(s1, b1, sigma_B=sigma_B)} sig_prev={compute_asimvov_significance_squared(s2, b2, sigma_B=sigma_B)}")
                bounds[-1] = cursor
            else:
                if debug: print(f"{cursor_x} ({cursor}) : Splitting")
                bounds.append(cursor)
        cursor = cursor-1
    
    # last bin needs special treatment. We need to add the last bin, eventually merging with penultimate in case the last bin would not pass bkg reqs
    if bounds[-1] != 0:
        sl = slice(0, bounds[-1], hist.sum)
        s, b = S[sl], B[sl]
        if check_bkg_rules(s, b, {key:h[sl] for key, h in bkgs.items()}, **check_bkg_settings, ignore_signal=True): # the last bin is allowed to be bkg-only 
            bounds.append(0)
        elif len(bounds) > 1:
            bounds[-1] = 0
        else:
            raise BkgReqError(f"Warning no bin passing stat. requirements : [S]={rel_stat_uncert(s)} -- bkg settings {check_bkg_settings} ", s, b)
            bounds.append(0) # just make one bin
    
    bounds = list(reversed(bounds))
    
    significances_sq, significance_errors, significance_step1_midx, sOverB, sOverB_uncert = [], [], [], [], [] #
    for bound_low, bound_high in zip(bounds, bounds[1:]):
        sl = slice(bound_low, bound_high, hist.sum)
        s, b = S[sl], B[sl]
        significances_sq.append(compute_asimvov_significance_squared(s, b, sigma_B=sigma_B)), significance_errors.append(compute_significance_uncertainty(s, b))
        significance_step1_midx.append((S.axes[0].edges[bound_low]+S.axes[0].edges[bound_high])/2)
        sOverB.append(s.value/b.value)
        sOverB_uncert.append(compute_SoverB_uncertainty(s, b))
    total_significance_sq = sum(significances_sq)
    if total_significance_sq < -1e10: raise ValueError(total_significance_sq)
    total_significance = math.sqrt(total_significance_sq) if total_significance_sq >=0 else 0

    # Step 2 : merge bins when it does not change the total significance
    i_bound = 0
    removed_bounds = []
    new_total_significance = total_significance
    #for bound_low, bound_mid, bound_high in zip(bounds, bounds[1:], bounds[2:]):
    while i_bound+2<len(bounds):
        if i_bound == 0 and i_bound+2 == len(bounds) - 1: break # don't merge bins if we already only have 2
        # we have two bins [bound_low-bound_mid] and [bound_mid-bound_high]
        bound_low, bound_mid, bound_high = bounds[i_bound], bounds[i_bound+1], bounds[i_bound+2]
        sl = slice(bound_low, bound_mid, hist.sum)
        s1, b1 = S[sl], B[sl] # values in bin 1 ie [bound_low-bound_mid]
        sl = slice(bound_mid, bound_high, hist.sum)
        s2, b2 = S[sl], B[sl]

        sig_split_vsInitial, sig_merged_vsInitial = total_significance, compare_significance_merging(total_significance_sq, s1, b1, s2, b2, sigma_B=sigma_B)
        sig_split_vsCurrent, sig_merged_vsCurrent = new_total_significance, compare_significance_merging(np.square(new_total_significance), s1, b1, s2, b2, sigma_B=sigma_B)
        current_insignificant_threshold_vsInitial, current_insignificant_threshold_vsCurrent = insignificant_threshold_vsInitial, insignificant_threshold_vsCurrent
        if min(b1.value, b2.value) < sparse_bin_threshold: # the background expected in one of the bins is very low
            current_insignificant_threshold_vsInitial *= multiplicator_sparse_bins
            current_insignificant_threshold_vsCurrent *= multiplicator_sparse_bins
        should_merge = (sig_merged_vsInitial >= (1-current_insignificant_threshold_vsInitial)*sig_split_vsInitial) and ( (sig_merged_vsCurrent >= (1-current_insignificant_threshold_vsCurrent)*sig_split_vsCurrent) )

        if should_merge:
            if debug: print(f"{S.axes[0].bin(bound_mid)[0]} ({bound_mid}) Removing bound due to negligible sign effect (sign. split={sig_split_vsCurrent:.4g},  sign. merged={sig_merged_vsCurrent:.4g}, ratio={sig_merged_vsCurrent/sig_split_vsCurrent:.4g}, ratioVsInitial={sig_merged_vsInitial/sig_split_vsInitial:.4g} --- B1={b1.value:.3g},B2={b2.value:.3g}, S1={s1.value:.3g},S2={s2.value:.3g})")
            bounds.pop(i_bound+1)
            removed_bounds.append(bound_mid)

            new_total_significance = sig_merged_vsCurrent
        else:
            i_bound += 1
            
            if debug: print(f"{S.axes[0].bin(bound_mid)[0]} ({bound_mid}) Not removing bound due to sign. effect (sign. split={sig_split_vsCurrent:.4g},  sign. merged={sig_merged_vsCurrent:.4g}, ratio={sig_merged_vsCurrent/sig_split_vsCurrent:.4g}, ratioVsInitial={sig_merged_vsInitial/sig_split_vsInitial:.4g} --- B1={b1.value:.3g},B2={b2.value:.3g}, S1={s1.value:.3g},S2={s2.value:.3g}, )")
    
    # Step 3 : merge bins again when it does not change the total significance, focusing on low background bins
    i_bound = 0
    removed_bounds_step3 = []
    total_significance = new_total_significance
    #for bound_low, bound_mid, bound_high in zip(bounds, bounds[1:], bounds[2:]):
    while i_bound+2<len(bounds):
        if i_bound == 0 and i_bound+2 == len(bounds) - 1: break # don't merge bins if we already only have 2
        # we have two bins [bound_low-bound_mid] and [bound_mid-bound_high]
        bound_low, bound_mid, bound_high = bounds[i_bound], bounds[i_bound+1], bounds[i_bound+2]
        sl = slice(bound_low, bound_mid, hist.sum)
        s1, b1 = S[sl], B[sl] # values in bin 1 ie [bound_low-bound_mid]
        sl = slice(bound_mid, bound_high, hist.sum)
        s2, b2 = S[sl], B[sl]

        if not min(b1.value, b2.value) <= 10:
            i_bound += 1
            continue

        sig_split_vsInitial, sig_merged_vsInitial = total_significance, compare_significance_merging(total_significance*total_significance, s1, b1, s2, b2, sigma_B=sigma_B)
        sig_split_vsCurrent, sig_merged_vsCurrent = new_total_significance, compare_significance_merging(np.square(new_total_significance), s1, b1, s2, b2, sigma_B=sigma_B)
        current_insignificant_threshold_vsInitial, current_insignificant_threshold_vsCurrent = insignificant_threshold_vsInitial*multiplicator_sparse_bins, insignificant_threshold_vsCurrent*multiplicator_sparse_bins
        should_merge = (sig_merged_vsInitial >= (1-current_insignificant_threshold_vsInitial)*sig_split_vsInitial) and ( (sig_merged_vsCurrent >= (1-current_insignificant_threshold_vsCurrent)*sig_split_vsCurrent) )

        if should_merge:
            if debug: print(f"STEP3 {S.axes[0].bin(bound_mid)[0]} ({bound_mid}) Removing bound due to negligible sign effect (sign. split={sig_split_vsCurrent:.4g},  sign. merged={sig_merged_vsCurrent:.4g}, ratio={sig_merged_vsCurrent/sig_split_vsCurrent:.4g}, ratioVsInitial={sig_merged_vsInitial/sig_split_vsInitial:.4g} --- B1={b1.value:.3g},B2={b2.value:.3g}, S1={s1.value:.3g},S2={s2.value:.3g})")
            bounds.pop(i_bound+1)
            removed_bounds_step3.append(bound_mid)

            new_total_significance = sig_merged_vsCurrent
        else:
            i_bound += 1
            
            if debug: print(f"STEP3 {S.axes[0].bin(bound_mid)[0]} ({bound_mid}) Not removing bound due to sign. effect (sign. split={sig_split_vsCurrent:.4g},  sign. merged={sig_merged_vsCurrent:.4g}, ratio={sig_merged_vsCurrent/sig_split_vsCurrent:.4g}, ratioVsInitial={sig_merged_vsInitial/sig_split_vsInitial:.4g} --- B1={b1.value:.3g},B2={b2.value:.3g}, S1={s1.value:.3g},S2={s2.value:.3g}, )")
    
    
        
    
    return bounds, dict(significance_step1_midx=significance_step1_midx, significance_step1=np.sqrt(significances_sq), significance_error_step1=significance_errors, sOverB_step1=sOverB, sOverB_error_step1=sOverB_uncert, removed_bounds_step2=removed_bounds)


def rebin_significance_multiTry(*args, **kwargs):
    try:
        res = rebin_significance_v2(*args, **kwargs)
        # retry_looser_S_stat = len(res[0]) <= 1 and args[0][::hist.sum].value > 0
        retry_looser_S_stat = False
    except BkgReqError as e:
        print(e.args[0])
        s_rel_stat_error = rel_stat_uncert(e.s)
        if s_rel_stat_error > 0.3: 
            return [0, args[0].axis[0].size], dict()#raise e from None
        else:
            retry_looser_S_stat = True
    
    if retry_looser_S_stat:
        print(f"Retrying looser stat reqs")
        check_bkg_settings = copy.deepcopy(kwargs["check_bkg_settings"])
        s_rel_stat_error = math.sqrt(args[0][::hist.sum].variance)/args[0][::hist.sum].value
        check_bkg_settings["S_threshold"]=max(0.2, min(0.4, 1.5*s_rel_stat_error))
        return rebin_significance_v2(*args, **(kwargs|dict(check_bkg_settings=check_bkg_settings)))
    return res


def rebin_significance(S, B, bkgs, significance_alpha_thresh=1., significance_beta_thresh=1., debug=False):
    """ Rebin according to significance
    Input : should be S & B histos, removing luminosity scaling
    Algorithm : 
     move a cursor from right to left
     - create a bin when we pass bkg requirements (enough MC for bkg & signal)
     - if the new bin significance is greater than the previous bin, merge into the previous one
     - if the new bin significance is compatible within uncertainties with the previous (considering only the irst bin every merged, not considering multiple iterations of merging), merge

    At the end : 
     - all bins from leftmost to the point where the significance is 10x less than the last bin are merged (->bkg-only bins)
    """
    cursor = S.axes[0].size-2 # upper bin is -1, we want at least one bin so -2
    bounds = [S.axes[0].size]
    significances, significance_errors = [], [] #

    merging_bounds_higherSignificance, merging_bounds_nonSignicativeShift, significances_beforeSplit_x, significances_beforeSplit, significances_beforeSplit_error = [], [], [], [], [] # log of decisions for debugging only
    while cursor>=0:
        sl = slice(cursor, bounds[-1], hist.sum)
        cursor_x = S.axes[0].bin(cursor)[0]
        if check_bkg_rules(S[sl], B[sl], {key:h[sl] for key, h in bkgs.items()}):
            # possible bin creation
            s, b = S[sl], B[sl]
            significance, significance_error = compute_asimov_significance(s.value, b.value), compute_significance_uncertainty(s, b)
            significances_beforeSplit_x.append([cursor, bounds[-1]]), significances_beforeSplit.append(significance), significances_beforeSplit_error.append(significance_error)
            merge_in_previous = False
            if len(significances)>0 and significance > significances[-1]:
                # merge into previous bin
                merge_in_previous = True
                if debug: print(f"{cursor_x} ({cursor}) : Merging into previous due to higher significance")
                merging_bounds_higherSignificance.append(bounds[-1])
            elif len(significances)>0 and significance+significance_alpha_thresh*significance_error > significances[-1]-significance_alpha_thresh*significance_errors[-1]: # TODO this criteria should scale acording to S+B ?
                merge_in_previous = True
                if debug: print(f"{cursor_x} ({cursor}) : Merging into previous due non significative significance shift")
                merging_bounds_nonSignicativeShift.append(bounds[-1])
            else:
                if debug: print(f"{cursor_x} ({cursor}) : Splitting")
            
            if merge_in_previous:
                bounds[-1] = cursor
                # do not update the significance (intentionally)
            else:
                bounds.append(cursor)
                significances.append(significance)
                significance_errors.append(significance_error)
                
        cursor =  cursor -1
    # last bin needs special treatment. We need to add the last bin, eventually merging with penultimate in case the last bin would not pass bkg reqs
    if bounds[-1] != 0:
        sl = slice(0, bounds[-1], hist.sum)
        s, b = S[sl], B[sl]
        if check_bkg_rules(s, b, {key:h[sl] for key, h in bkgs.items()}): 
            bounds.append(0)
            significances.append(compute_asimov_significance(s.value, b.value))
            significance_errors.append(compute_significance_uncertainty(s, b))
        else:
            bounds[-1] = 0
            # TODO significance should be recomputed
    bounds = list(reversed(bounds))
    significances = list(reversed(significances)) # length is one less compared to bounds. bounds[i] is the left bound of significance[i]
    significance_errors = list(reversed(significance_errors))
    print(bounds, significances)

     # procedure to merge bkg-dominated bins
    previous_significance, previous_significance_error = significances[0], significance_errors[0]
    bounds_toRemove = []
    for bound, significance, significance_error in zip(bounds[1:-1], significances[1:], significance_errors[1:], strict=True):
        if significance-significance_beta_thresh*significance_error <= previous_significance+significance_beta_thresh*previous_significance_error and significance/np.max(significances)<0.2: # TODO this criteria should scale acording to S+B ?
            # this significance is not higher signifcantly compared to the previous one
            bounds_toRemove.append(bound)
            if debug: print(f"{S.axes[0].bin(bound)[0]} ({bound}) Removing bound due to bkg dominated identical to previous (sign={significance}, prev sign.={previous_significance}, max sign.={np.max(significances)})")
        else:
            previous_significance, previous_significance_error = significance, significance_error # do not update in case we merge bins


    return [x for x in bounds if x not in bounds_toRemove], dict(merging_bounds_higherSignificance=merging_bounds_higherSignificance, merging_bounds_nonSignicativeShift=merging_bounds_nonSignicativeShift, significances_beforeSplit_x=significances_beforeSplit_x, significances_beforeSplit=significances_beforeSplit, significances_beforeSplit_error=significances_beforeSplit_error)
