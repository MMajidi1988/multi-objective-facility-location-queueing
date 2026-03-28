function qla_addPaths()
%QLA_ADDPATHS Ensure matlab/ and matlab/qla are on the MATLAB path.
    persistent done
    if ~isempty(done)
        return
    end
    here = fileparts(mfilename('fullpath'));
    matlabRoot = fileparts(here);
    addpath(matlabRoot);
    addpath(here);
    done = true;
end
