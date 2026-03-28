function scenarios = listScenarios()
%LISTSCENARIOS Print scenario folders that contain GA.m or ESearch.m.
%
%   s = listScenarios   % also returns a cell array of relative paths (POSIX-style /)
%
% Compatible with MATLAB R2016a+.

here = fileparts(mfilename('fullpath'));
root = fileparts(here);
scenarios = {};
branches = {'Meta CAB', 'AP Meta', 'ES CAB'};

for bi = 1:numel(branches)
    bpath = fullfile(root, branches{bi});
    if exist(bpath, 'dir') ~= 7
        continue
    end
    d = dir(bpath);
    for i = 1:numel(d)
        if ~d(i).isdir
            continue
        end
        if strcmp(d(i).name, '.') || strcmp(d(i).name, '..')
            continue
        end
        sub = fullfile(bpath, d(i).name);
        hasGA = exist(fullfile(sub, 'GA.m'), 'file') == 2;
        hasES = exist(fullfile(sub, 'ESearch.m'), 'file') == 2;
        if hasGA || hasES
            rel = relPathFromRoot(root, sub);
            scenarios{end + 1} = rel; %#ok<AGROW>
        end
    end
end

scenarios = sort(scenarios);
fprintf('Available scenarios (%d):\n', numel(scenarios));
for k = 1:numel(scenarios)
    fprintf('  %s\n', scenarios{k});
end
fprintf('\nExample:\n  runScenario(fullfile(''Meta CAB'',''n=10 Hub=2''))\n');

end

function rel = relPathFromRoot(root, abspath)
    prefix = [root, filesep];
    n = numel(prefix);
    if numel(abspath) >= n && strcmpi(abspath(1:n), prefix)
        rel = abspath(n+1:end);
    else
        rel = abspath;
    end
    rel = strrep(rel, filesep, '/');
end
