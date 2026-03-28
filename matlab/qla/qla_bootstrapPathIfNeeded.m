function qla_bootstrapPathIfNeeded()
%QLA_BOOTSTRAPPATHIFNEEDED Add matlab/ and matlab/qla to path when running GA from legacy/*.
    if exist('qla_addPaths', 'file') == 2
        qla_addPaths();
        return
    end
    p = pwd;
    for k = 1:12
        md = fullfile(p, 'matlab');
        ql = fullfile(md, 'qla');
        if exist(fullfile(ql, 'qla_addPaths.m'), 'file') == 2
            addpath(md);
            addpath(ql);
            qla_addPaths();
            return
        end
        np = fileparts(p);
        if strcmp(np, p)
            break
        end
        p = np;
    end
    error('qla:Path', ['Could not locate matlab/qla from pwd. ', ...
        'Use runScenario from matlab/, or addpath to matlab and matlab/qla.']);
end
