function scen = qla_cachedScenarioForPwd()
%QLA_CACHEDSCENARIOFORPWD Parse scenario from pwd/main2.m (cached per folder).
    qla_addPaths();
    persistent cachedPwd cachedScen
    f = pwd;
    if isempty(cachedPwd) || ~strcmp(cachedPwd, f)
        cachedScen = qla_loadScenarioFromFolder(f);
        cachedPwd = f;
    end
    scen = cachedScen;
end
