function [population, Hub] = CreateInitialPopulation()
%CREATEINITIALPOPULATION Delegates to qla_initPopulation (matlab/qla).
qla_bootstrapPathIfNeeded();
scen = qla_cachedScenarioForPwd();
[population, Hub] = qla_initPopulation(scen, 100);
end
