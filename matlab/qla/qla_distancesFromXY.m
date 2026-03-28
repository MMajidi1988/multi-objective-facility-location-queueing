function D = qla_distancesFromXY(Cposition)
%QLA_DISTANCESFROMXY Pairwise Euclidean distances from 2-by-N coordinates.
    [r, n] = size(Cposition);
    if r ~= 2
        error('qla:InvalidXY', 'Cposition must be 2-by-N.');
    end
    D = zeros(n, n);
    for i = 1:n
        for j = i + 1:n
            dij = hypot(Cposition(1, i) - Cposition(1, j), Cposition(2, i) - Cposition(2, j));
            D(i, j) = dij;
            D(j, i) = dij;
        end
    end
end
