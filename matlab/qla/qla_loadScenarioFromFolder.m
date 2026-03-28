function scen = qla_loadScenarioFromFolder(folder)
%QLA_LOADSCENARIOFROMFOLDER Build scenario struct by parsing main2.m in folder.
    main2 = fullfile(folder, 'main2.m');
    if exist(main2, 'file') ~= 2
        error('qla:MissingFile', 'main2.m not found in %s', folder);
    end
    txt = fileread(main2);

    tok = regexp(txt, 'NC\s*=\s*(\d+)', 'tokens', 'once');
    if isempty(tok), error('qla:Parse', 'NC not found'); end
    scen.NC = str2double(tok{1});

    tok = regexp(txt, 's\s*=\s*(\d+)\s*;', 'tokens', 'once');
    if isempty(tok), error('qla:Parse', 's not found'); end
    scen.s = str2double(tok{1});

    scen.maxc = zeros(1, scen.s);
    for k = 1:scen.s
        pat = sprintf('maxc%d\\s*=\\s*(\\d+)', k);
        tk = regexp(txt, pat, 'tokens', 'once');
        if isempty(tk)
            error('qla:Parse', 'maxc%d not found', k);
        end
        scen.maxc(k) = str2double(tk{1});
    end

    tok = regexp(txt, 'landa\s*=\s*\[([^\]]+)\]', 'tokens', 'once');
    if isempty(tok), error('qla:Parse', 'landa not found'); end
    scen.landa = str2num(['[' tok{1} ']']); %#ok<ST2NM>

    tok = regexp(txt, 'mo\s*=\s*\[([^\]]+)\]', 'tokens', 'once');
    if isempty(tok), error('qla:Parse', 'mo not found'); end
    scen.mo = str2num(['[' tok{1} ']']); %#ok<ST2NM>

    if ~isempty(strfind(txt, 'Cposition'))
        body = qlaExtractBracketBody(txt, 'Cposition');
        flat = qlaFlattenMatrixText(body);
        scen.Cposition = str2num(['[' flat ']']); %#ok<ST2NM>
        if size(scen.Cposition, 2) ~= scen.NC || size(scen.Cposition, 1) ~= 2
            error('qla:Parse', 'Cposition size mismatch');
        end
        scen.Distance = qla_distancesFromXY(scen.Cposition);
    else
        body = qlaExtractBracketBody(txt, 'Distance');
        flat = qlaFlattenMatrixText(body);
        scen.Distance = str2num(['[' flat ']']); %#ok<ST2NM>
        scen.Cposition = [];
    end

    body = qlaExtractBracketBody(txt, 'Hubdemand');
    flat = qlaFlattenMatrixText(body);
    scen.Hubdemand = str2num(['[' flat ']']); %#ok<ST2NM>

    tok = regexp(txt, 'beta\s*=\s*([\d.]+)', 'tokens', 'once');
    scen.beta = str2double(tok{1});
    tok = regexp(txt, 'gama\s*=\s*([\d.]+)', 'tokens', 'once');
    scen.gama = str2double(tok{1});
    tok = regexp(txt, 'A\s*=\s*([\d.]+)', 'tokens', 'once');
    scen.A = str2double(tok{1});

    tok = regexp(txt, 'w1\s*=\s*([\d.]+)', 'tokens', 'once');
    scen.w1 = str2double(tok{1});
    tok = regexp(txt, 'w2\s*=\s*([\d.]+)', 'tokens', 'once');
    scen.w2 = str2double(tok{1});
    tok = regexp(txt, 'w3\s*=\s*([\d.]+)', 'tokens', 'once');
    scen.w3 = str2double(tok{1});

    t1 = regexp(txt, 'D1\(i\)=\(([\d.]+)-fit1\(i\)\)/\(([\d.]+)-([\d.]+)\)', 'tokens', 'once');
    t2 = regexp(txt, 'D2\(i\)=\(([\d.]+)-fit2\(i\)\)/\(([\d.]+)-([\d.]+)\)', 'tokens', 'once');
    t3 = regexp(txt, 'D3\(i\)=\(([\d.]+)-fit3\(i\)\)/\(([\d.]+)-([\d.]+)\)', 'tokens', 'once');
    if isempty(t1) || isempty(t2) || isempty(t3)
        error('qla:Parse', 'Goal-programming D1/D2/D3 lines not found');
    end
    scen.gp.f1_hi = str2double(t1{1});
    scen.gp.f1_lo = str2double(t1{3});
    scen.gp.f2_hi = str2double(t2{1});
    scen.gp.f2_lo = str2double(t2{3});
    scen.gp.f3_hi = str2double(t3{1});
    scen.gp.f3_lo = str2double(t3{3});

    scen.folder = folder;
    scen.defaultPopsize = 100;
end

function body = qlaExtractBracketBody(txt, key)
    en = regexp(txt, [key '\s*=\s*\['], 'end', 'once');
    if isempty(en)
        error('qla:Parse', 'Could not find %s= [', key);
    end
    start = en + 1;
    d = 1;
    p = en;
    while d > 0
        p = p + 1;
        if p > numel(txt)
            error('qla:Parse', 'Unclosed matrix for %s', key);
        end
        if txt(p) == '['
            d = d + 1;
        elseif txt(p) == ']'
            d = d - 1;
        end
    end
    body = txt(start:p - 1);
end

function flat = qlaFlattenMatrixText(body)
    flat = regexprep(body, sprintf('\r?\n'), ' ');
    flat = regexprep(flat, '\s+', ' ');
    flat = strtrim(flat);
end
