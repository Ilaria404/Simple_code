function [m, vz, nan] = stats_vec(v)
    m = mean(v);
    vz = var(v);
    nan = numel(v);
end