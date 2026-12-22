function d_stats = convert_edge_stats_to_d(edge_stats, test_type, n)
% Function only works for balanced sample sizes 
% Thus only, n1 = n2 for t2 test

    switch test_type
        case 't'      
            d_stats = edge_stats ./ sqrt(n);
        case 't2'       
            d_stats = edge_stats .* sqrt(1 / n + 1 / n);
        case 'r'       
            df = n - 2;
            r = edge_stats ./ sqrt(edge_stats.^2 + df);
            d_stats = 2 * r ./ sqrt(1 - r.^2);
        otherwise
            error( ...
                'unsupported test_type "%s"', ...
                test_type ...
            );
    end

end