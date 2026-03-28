function runScenario(scenarioRelPath, scriptName)
%RUNSCENARIO Run GA.m or ESearch.m from a scenario folder under the repo root.
%
%   runScenario()  uses default: legacy/Meta CAB / n=10 Hub=2 / GA.m
%   runScenario(fullfile('legacy','Meta CAB','n=10 Hub=2'))
%   runScenario(fullfile('legacy','ES CAB','n=10 Hub=2'))   % runs ESearch.m
%   runScenario(fullfile('legacy','Meta CAB','n=10 Hub=2'), 'GA')
%
% The working directory is temporarily switched to the scenario folder so
% local scripts resolve each other as in the original layout.
%
% Compatible with MATLAB R2016a+.

if nargin < 1 || isempty(scenarioRelPath)
    scenarioRelPath = fullfile('legacy', 'Meta CAB', 'n=10 Hub=2');
end
if nargin < 2
    scriptName = [];
end

here = fileparts(mfilename('fullpath'));
root = fileparts(here);
addpath(here);
addpath(fullfile(here, 'qla'));
target = fullfile(root, scenarioRelPath);

if exist(target, 'dir') ~= 7
    error('qla:ScenarioNotFound', 'Scenario folder not found:\n%s', target);
end

if isempty(scriptName)
    if exist(fullfile(target, 'GA.m'), 'file') == 2
        scriptName = 'GA';
    elseif exist(fullfile(target, 'ESearch.m'), 'file') == 2
        scriptName = 'ESearch';
    else
        error('qla:NoEntryScript', ...
            'No GA.m or ESearch.m in:\n%s', target);
    end
end

scriptFile = fullfile(target, [scriptName, '.m']);
if exist(scriptFile, 'file') ~= 2
    error('qla:ScriptMissing', 'Script not found:\n%s', scriptFile);
end

oldDir = cd(target);
finishup = onCleanup(@() cd(oldDir));
run(scriptFile);

end
