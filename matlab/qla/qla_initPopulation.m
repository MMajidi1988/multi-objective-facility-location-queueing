function [population, Hub] = qla_initPopulation(scen, popsize)
%QLA_INITPOPULATION Random hubs + nearest-hub assignment (legacy CreateInitialPopulation).
    NC = scen.NC;
    s = scen.s;
    Dist = scen.Distance;
    pop = zeros(popsize, NC);
    newH = zeros(popsize, s);
    for i = 1:popsize
        newH(i, :) = randsample(NC, s)';
    end
    for i = 1:popsize
        for j = 1:NC
            hit = false;
            for k = 1:s
                if newH(i, k) == j
                    pop(i, j) = newH(i, k);
                    hit = true;
                    break
                end
            end
            if ~hit
                dis = zeros(1, s);
                for kk = 1:s
                    dis(1, kk) = Dist(j, newH(i, kk));
                end
                [~, idx] = min(dis(1, :));
                pop(i, j) = newH(i, idx);
            end
        end
    end
    population = pop;
    Hub = newH;
end
