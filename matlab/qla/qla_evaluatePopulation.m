function [finalfit, fit1, fit2, fit3, D1, D2, D3] = qla_evaluatePopulation(pop, Hub, scen)
%QLA_EVALUATEPOPULATION Same outputs as legacy main2.m (goal programming aggregate).
    NC = scen.NC;
    s = scen.s;
    popsize = size(pop, 1);
    maxc = scen.maxc(:).';
    landa = scen.landa(:).';
    mo = scen.mo(:).';
    Dist = scen.Distance;
    Hubdemand = scen.Hubdemand;
    beta = scen.beta;
    gama = scen.gama;
    A = scen.A;
    w1 = scen.w1;
    w2 = scen.w2;
    w3 = scen.w3;
    gp = scen.gp;

    maxMc = max(maxc);
    p0 = zeros(popsize, maxMc, s);
    p = zeros(popsize, maxMc, s);
    mainlanda = zeros(popsize, s);
    mu = zeros(popsize, s);
    Ro = zeros(popsize, s);
    ls = zeros(popsize, s);
    lb = zeros(popsize, s);
    L = zeros(popsize, s);
    fit1 = zeros(popsize, 1);

    for i = 1:popsize
        for a = 1:s
            b = find(pop(i, :) == Hub(i, a));
            mainlanda(i, a) = sum(landa(b));
            mu(i, a) = mo(Hub(i, a));
            Ro(i, a) = mainlanda(i, a) / mu(i, a);
            K = maxc(a);
            for u = 1:K
                if Ro(i, a) == 1
                    p0(i, u, a) = 1 / (K - 1);
                    p(i, u, a) = 1 / (K - 1);
                else
                    p0(i, u, a) = (1 - Ro(i, a)) / (1 - Ro(i, a)^(K + 1));
                    p(i, u, a) = (1 - Ro(i, a)) * (Ro(i, a)^u) / (1 - Ro(i, a)^(K + 1));
                end
            end
            ff = 0;
            for l = 1:K
                ff = ff + l * p(i, l, a);
            end
            ls(i, a) = ff;
            lb(i, a) = 1 - p0(i, 1, a);
            L(i, a) = ls(i, a) - lb(i, a);
        end
        fit1(i) = max(L(i, 1:s));
    end

    mm = zeros(popsize, s);
    pcost = zeros(popsize, s);
    fit2 = zeros(popsize, 1);
    for z = 1:popsize
        for y = 1:s
            v = find(pop(z, :) == Hub(z, y));
            sv = numel(v);
            for q = 1:sv
                mm(z, y) = mm(z, y) + Dist(v(q), Hub(z, y));
                pcost(z, y) = mm(z, y) * gama * (A^((beta) * mm(z, y)));
            end
        end
        fit2(z) = sum(pcost(z, 1:s)) / 1000;
    end

    p3 = zeros(popsize, maxMc, s);
    landazegon = zeros(popsize, s);
    for x = 1:popsize
        for c = 1:s
            rr = find(pop(x, :) == Hub(x, c));
            mainlanda3 = sum(landa(rr));
            mu3 = mo(Hub(x, c));
            Ro3 = mainlanda3 / mu3;
            K = maxc(c);
            for u = 1:K
                if Ro3 == 1
                    p3(x, u, c) = 1 / (K - 1);
                else
                    p3(x, u, c) = ((1 - Ro3) * ((Ro3^u)) / (1 - (Ro3)^(K + 1)));
                end
            end
            landazegon(x, c) = mainlanda3 * p3(x, K, c);
        end
    end

    fit3 = zeros(popsize, 1);
    for fj = 1:popsize
        fit3(fj) = sum(landazegon(fj, 1:s));
    end

    D1 = zeros(popsize, 1);
    D2 = zeros(popsize, 1);
    D3 = zeros(popsize, 1);
    finalfit = zeros(popsize, 1);
    for i = 1:popsize
        D1(i) = (gp.f1_hi - fit1(i)) / (gp.f1_hi - gp.f1_lo);
        D1(i) = max(0, min(1, D1(i)));
        D2(i) = (gp.f2_hi - fit2(i)) / (gp.f2_hi - gp.f2_lo);
        D2(i) = max(0, min(1, D2(i)));
        D3(i) = (gp.f3_hi - fit3(i)) / (gp.f3_hi - gp.f3_lo);
        D3(i) = max(0, min(1, D3(i)));
        finalfit(i) = ((D1(i)^w1) * (D2(i)^w2) * (D3(i)^w3))^0.5;
    end
end
