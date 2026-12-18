function RP  = set_n_subs_subset(RP)
    
    if ~strcmp(RP.workflow, 'ground_truth')
            
        RP.n_subs_subset_c1 = RP.n_subs_subset;
        RP.n_subs_subset_c2 = RP.n_subs_subset;

    end

end
