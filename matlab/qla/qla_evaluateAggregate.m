function finalfit = qla_evaluateAggregate(pop, hub, scen)
%QLA_EVALUATEAGGREGATE Same scalar fitness as legacy main1 (first output only).
    [finalfit, ~, ~, ~, ~, ~, ~] = qla_evaluatePopulation(pop, hub, scen);
end
