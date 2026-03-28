clc
clear
close all
format shortG

%% Refactored: unified scenario + fitness (matlab/qla/; data from main2.m in this folder)
qla_bootstrapPathIfNeeded();
scen = qla_cachedScenarioForPwd();


%%%%%%%%%%%%%%%%%%%    Parametres Setting   %%%%%%%%%%%%%%%%%%
s=4;
popsize=100;                   % number of population

pc=0.9;                        % percent of crossover
ncross=2*round(popsize*pc/2);  % number of crossover offspring

pm=0.1;                        % percent of mutation
nmut=round(popsize*pm);        % number of mutation offspring

maxiter=250;                   % number of iteration



%%%%%%%%%%%%%%%%%%%%   Initialization   %%%%%%%%%%%%%%%%%%%%
tic
[pop,Hub]=CreateInitialPopulation();

%%%%%%%%%%%%%%%%%%%%   Main Loop     %%%%%%%%%%%%%%%%%%%%%%%%
NC=25;
Distance= [0	576.9631	946.4954	597.5972	373.8127	559.7673	709.0215	1208.328	603.6477	695.208	680.709	1936.572	332.4644	592.5679	908.7715	426.1877	756.1987	672.5906	1590.224	527.3008	483.4673	2140.978	2184.402	408.1648	540.7388
576.9631	0	369.5327	613.0386	429.1079	312.8831	1196.489	1502.14	405.8975	1241.961	960.3459	2318.076	786.5959	949.5669	938.7461	999.5005	179.2426	96.2744	1999.584	210.7656	736.3755	2456.263	2339.509	844.1663	36.4947
946.4954	369.5327	0	858.3308	749.6018	556.0706	1541.273	1764.791	621.3306	1603.165	1250.962	2600.078	1137.335	1266.851	1124.778	1368.267	190.3157	274.3105	2299.429	494.2224	1043.484	2703.402	2503.828	1188.549	405.7886
597.5972	613.0386	858.3308	0	255.0303	311.3071	790.1213	907.4331	237.0703	932.2173	406.3386	1741.873	485.5564	1186.858	345.8738	830.3635	720.4687	675.3437	1447.104	403.8657	255.8823	1853.617	1733.132	1005.761	592.0278
373.8127	429.1079	749.6018	255.0303	0	225.8954	794.1726	1080.374	238.944	879.5647	533.156	1889.528	402.3291	947.3188	598.541	700.4368	578.3286	512.3965	1570.725	255.6551	307.3289	2036.128	1967.256	775.239	399.2253
559.7673	312.8831	556.0706	311.3071	225.8954	0	1009.689	1216.868	94.2588	1104.574	694.9153	2047.122	627.115	1084.5	626.1548	922.3181	409.3542	365.6853	1743.432	104.6478	491.1125	2164.855	2027.319	933.196	298.8486
709.0215	1196.489	1541.273	790.1213	794.1726	1009.689	0	663.8762	982.7378	221.422	447.8044	1249.763	411.1133	1097.608	851.8228	423.7053	1362.874	1288.966	895.0908	1049.266	537.6206	1493.843	1686.675	912.2104	1161.676
1208.328	1502.14	1764.791	907.4331	1080.374	1216.868	663.8762	0	1143.791	874.5181	551.6299	841.624	880.0728	1714.651	694.0088	1066.563	1625.87	1574.822	593.4216	1301.511	780.9512	955.802	1024.566	1519.174	1475.479
603.6477	405.8975	621.3306	237.0703	238.944	94.2588	982.7378	1143.791	0	1094.906	636.9045	1978.943	620.488	1151.868	535.0244	936.2502	489.5645	453.2583	1682.489	198.9058	450.2585	2086.845	1936.304	992.3379	392.9045
695.208	1241.961	1603.165	932.2173	879.5647	1104.574	221.422	874.5181	1094.906	0	642.2092	1375.635	477.459	963.7202	1046.119	305.3132	1417.072	1337.648	1017.332	1125.041	677.0608	1649.619	1891.166	795.2136	1205.747
680.709	960.3459	1250.962	406.3386	533.156	694.9153	447.8044	551.6299	636.9045	642.2092	0	1358.213	378.5906	1236.192	405.0906	674.479	1096.712	1038.645	1048.539	768.1641	229.4867	1506.451	1503.794	1038.624	931.7148
1936.572	2318.076	2600.078	1741.873	1889.528	2047.122	1249.763	841.624	1978.943	1375.635	1358.213	0	1608.082	2335.816	1530.57	1661.778	2453.352	2396.794	358.3762	2125.512	1582.369	361.5388	986.8149	2157.517	2288.748
332.4644	786.5959	1137.335	485.5564	402.3291	627.115	411.1133	880.0728	620.488	477.459	378.5906	1608.082	0	858.251	700.8213	348.2725	955.6191	879.9795	1265.573	651.1179	254.9977	1808.52	1872.696	660.5173	751.4614
592.5679	949.5669	1266.851	1186.858	947.3188	1084.5	1097.608	1714.651	1151.868	963.7202	1236.192	2335.816	858.251	0	1500.774	675.7505	1098.282	1021.611	1977.613	1015.165	1065.599	2591.447	2725.79	197.8015	923.2229
908.7715	938.7461	1124.778	345.8738	598.541	626.1548	851.8228	694.0088	535.0244	1046.119	405.0906	1530.57	700.8213	1500.774	0	1039.77	1018.399	987.8645	1280.737	728.3743	450.3982	1589.835	1401.321	1311.21	922.3145
426.1877	999.5005	1368.267	830.3635	700.4368	922.3181	423.7053	1066.563	936.2502	305.3132	674.479	1661.778	348.2725	675.7505	1039.77	0	1178.439	1095.657	1304.043	918.5615	601.9917	1916.578	2090.089	496.4224	963.0435
756.1987	179.2426	190.3157	720.4687	578.3286	409.3542	1362.874	1625.87	489.5645	1417.072	1096.712	2453.352	955.6191	1098.282	1018.399	1178.439	0	84.3365	2143.565	328.7515	880.5469	2574.082	2415.489	1008.2	215.561
672.5906	96.2744	274.3105	675.3437	512.3965	365.6853	1288.966	1574.822	453.2583	1337.648	1038.645	2396.794	879.9795	1021.611	987.8645	1095.657	84.3365	0	2082.316	273.4106	818.1228	2526.562	2388.689	926.6267	132.7684
1590.224	1999.584	2299.429	1447.104	1570.725	1743.432	895.0908	593.4216	1682.489	1017.332	1048.539	358.3762	1265.573	1977.613	1280.737	1304.043	2143.565	2082.316	0	1814.83	1264.193	661.6543	1129.327	1800.098	1968.689
527.3008	210.7656	494.2224	403.8657	255.6551	104.6478	1049.266	1301.511	198.9058	1125.041	768.1641	2125.512	651.1179	1015.165	728.3743	918.5615	328.7515	273.4106	1814.83	0	552.4229	2253.211	2128.828	875.2542	194.5945
483.4673	736.3755	1043.484	255.8823	307.3289	491.1125	537.6206	780.9512	450.2585	677.0608	229.4867	1582.369	254.9977	1065.599	450.3982	601.9917	880.5469	818.1228	1264.193	552.4229	0	1735.937	1712.136	871.6396	706.5024
2140.978	2456.263	2703.402	1853.617	2036.128	2164.855	1493.843	955.802	2086.845	1649.619	1506.451	361.5388	1808.52	2591.447	1589.835	1916.578	2574.082	2526.562	661.6543	2253.211	1735.937	0	694.9363	2404.839	2430.269
2184.402	2339.509	2503.828	1733.132	1967.256	2027.319	1686.675	1024.566	1936.304	1891.166	1503.794	986.8149	1872.696	2725.79	1401.321	2090.089	2415.489	2388.689	1129.327	2128.828	1712.136	694.9363	0	2528.479	2321.873
408.1648	844.1663	1188.549	1005.761	775.239	933.196	912.2104	1519.174	992.3379	795.2136	1038.624	2157.517	660.5173	197.8015	1311.21	496.4224	1008.2	926.6267	1800.098	875.2542	871.6396	2404.839	2528.479	0	813.5513
540.7388	36.4947	405.7886	592.0278	399.2253	298.8486	1161.676	1475.479	392.9045	1205.747	931.7148	2288.748	751.4614	923.2229	922.3145	963.0435	215.561	132.7684	1968.689	194.5945	706.5024	2430.269	2321.873	813.5513	0
];
tic
nvalue1=zeros(popsize,1);
[finalfit1]= qla_evaluateAggregate(pop,Hub,scen);
[value1,index1]=sort(finalfit1,'descend');
% tester1=0;
Npop1=zeros(popsize,NC);
NHub1=zeros(popsize,s);
for i=1:popsize
    for j=1:NC
        for e=1:s
    Npop1(i,j)=pop(index1(i),j);
    NHub1(i,e)=Hub(index1(i),e);
        end
    end
end
for i=1:popsize
    if nvalue1(i)==inf
        continue
    end
%     if value1(i)==tester1
%         continue
%     end
    for j=i+1:popsize
        if nvalue1(j)==inf
            continue
        end
        if value1(i)==value1(j)
            if Npop1(i,:)==Npop1(j,:)
                 tester1=value1(i);
                 nvalue1(i)=value1(i);
                 nvalue1(j)=inf;
            else
                nvalue1(i)=value1(i);
                nvalue1(j)=value1(j);
            end
        else
              nvalue1(i)=value1(i);
              nvalue1(j)=value1(j);
            
        end
    end
end
bestindex1=zeros(popsize,1);
for i=1:popsize
    if nvalue1(i)~=inf
        bestindex1(i)=index1(i);
    end
end
bestpop1=zeros(popsize,NC);
bestHub1=zeros(popsize,s);
for i=1:popsize
    if  bestindex1(i)~=0
        bestpop1(i,:)=pop(bestindex1(i),:);
        bestHub1(i,:)=Hub(bestindex1(i),:);
    end
end
ffit1=sort(nvalue1);
Bpop1=zeros(10,NC);
BHub1=zeros(10,s);
jq=0;
csh=0;
while csh==0
for i=1:popsize
        if bestpop1(i,:)~=0
            jq=jq+1;
            Bpop1(jq,:)=bestpop1(i,:);
             BHub1(jq,:)= bestHub1(i,:);
        end
        if jq==10
            csh=1;
        end
   
end
end
% % % % % % % % % % %  Select For First Parent % % % % % % % % % % % % % %
BBpop1=zeros(10,NC);
BBHub1=zeros(10,s);
Bfit1=zeros(10,1);
for i=1:10
    Bfit1(i)=ffit1(i);
    BBpop1(i,:)=Bpop1(i,:);
    BBHub1(i,:)=BHub1(i,:);
end
offspring1=zeros(ncross/2,NC);
offspring2=zeros(ncross/2,NC);
crosspop=zeros(ncross,NC);
Huboff=zeros(ncross,s);  
Huboff1=zeros(ncross/2,s);
Huboff2=zeros(ncross/2,s);
Hubmut=zeros(1);
popmut=zeros(nmut,NC);
gHub=zeros(1,3);
BestHubs=zeros(1,3);
finalfit2=zeros(popsize,1);
finalfit3=zeros(nmut,1);
finalfit=zeros(110,1);
dl=zeros(1,2);
ffit=zeros(10,1);
bestpop=zeros(10,NC);
bestHub=zeros(10,s);
newpop=zeros(popsize,NC);
newHub=zeros(popsize,s);
Sfinalfit2=zeros(90,1);
BBHub2=zeros(10,s);
BBpop=zeros(10,NC);
BBHub=zeros(10,s);
BBfit=zeros(10,1);
Bfit=zeros(10,1);
popmut1=zeros(nmut,NC);
popmut2=zeros(nmut,NC);
Hubmut1=zeros(nmut,s);
Hubmut2=zeros(nmut,s);
Hubmutv1=zeros(nmut,s);

Best=zeros(maxiter,1);
Mean=zeros(maxiter,1);
cunterr=0;
for iter=1:maxiter
    
    %%%%%%%%%%%%%%%%%%%%%%       Crossover          %%%%%%%%%%%%%%%%%%%%%%%
  
i=1;
for dr=1:10
    for sr=dr+1:10
        if BBpop==0
            x1=BBpop1(dr,:);
            x2=BBpop1(sr,:); 
        else
          
            x1=BBpop(dr,:);
            x2=BBpop(sr,:); 
        end
        che=0;
        cunt=0;
        while che==0
    c=randi([1 NC-1]);
    offspring1(i,:)=x1;   
    offspring1(i,1:c)=x2(1:c);  
    sh1=1;
    THuboff=zeros(1);
    for ric=1:NC
        if offspring1(i,ric)==ric
            THuboff(sh1)=ric;
            sh1=sh1+1;
        end
    end
    if sh1>=5
        che=1;
    end 
    cunt=cunt+1;
    if cunt==10
    c=randi([1 NC-1]);
    offspring1(i,:)=x2;   
    offspring1(i,1:c)=x1(1:c);  
    sh1=1;
    THuboff=zeros(1);
    for ric=1:NC
        if offspring1(i,ric)==ric
            THuboff(sh1)=ric;
            sh1=sh1+1;
        end
    end
        che=1;
    end
        end

        if sh1==9
            Huboff1(i,:)=randsample(THuboff,4);
            v1=Huboff1(i,1);
            v2=Huboff1(i,2);
            v3=Huboff1(i,3);
            v4=Huboff1(i,4);
            offspring1(i,v1)=v1;
            offspring1(i,v2)=v2;
            offspring1(i,v3)=v3;
            offspring1(i,v4)=v4;
        end
        if sh1==8
            Huboff1(i,:)=randsample(THuboff,4);
            v1=Huboff1(i,1);
            v2=Huboff1(i,2);
            v3=Huboff1(i,3);
            v4=Huboff1(i,4);
            offspring1(i,v1)=v1;
            offspring1(i,v2)=v2;
            offspring1(i,v3)=v3;
            offspring1(i,v4)=v4;

        end
        if sh1==7
             Huboff1(i,:)=randsample(THuboff,4);
            v1=Huboff1(i,1);
            v2=Huboff1(i,2);
            v3=Huboff1(i,3);
            v4=Huboff1(i,4);
            offspring1(i,v1)=v1;
            offspring1(i,v2)=v2;
            offspring1(i,v3)=v3;
            offspring1(i,v4)=v4;
        end
        if sh1==6
             Huboff1(i,:)=randsample(THuboff,4);
            v1=Huboff1(i,1);
            v2=Huboff1(i,2);
            v3=Huboff1(i,3);
            v4=Huboff1(i,4);
            offspring1(i,v1)=v1;
            offspring1(i,v2)=v2;
            offspring1(i,v3)=v3;
            offspring1(i,v4)=v4;
        end
        if sh1==5
            Huboff1(i,1)=THuboff(1); 
            Huboff1(i,2)=THuboff(2); 
            Huboff1(i,3)=THuboff(3); 
            Huboff1(i,4)=THuboff(4);
            v1=Huboff1(i,1);
            v2=Huboff1(i,2);
            v3=Huboff1(i,3);
            v4=Huboff1(i,4);
            offspring1(i,v1)=v1;
            offspring1(i,v2)=v2;
            offspring1(i,v3)=v3;
            offspring1(i,v4)=v4;
        end
        for jo=1:NC               
               if  offspring1(i,jo)==Huboff1(i,1)
                continue 
               end
               if offspring1(i,jo)==Huboff1(i,2)
                 continue
               end
               if offspring1(i,jo)==Huboff1(i,3)
                 continue
               end
               if offspring1(i,jo)==Huboff1(i,4)
                   continue
                       else
                        for ii=1:s
                     
                        dis(i,ii)=Distance(offspring1(i,jo),Huboff1(i,ii));                        
                        
                   
                    end
                    [~,indexdis]=min(dis(i,:));
                    offspring1(i,jo)=Huboff1(i,indexdis);
                         
               end
       end
      i=i+1;
    end
end    
i=1;
for dr=1:10
    for sr=dr+1:10
        if BBpop==0
            x1=BBpop1(dr,:);
            x2=BBpop1(sr,:); 
        else
          
            x1=BBpop(dr,:);
            x2=BBpop(sr,:); 
        end 
        chk=0;
        cun=0;
        while chk==0
    c=randi([2 NC-1]);
    offspring2(i,:)=x2;   
    offspring2(i,1:c)=x1(1:c);           
    sh1=1;   
     CHuboff=zeros(1);
    for ric=1:NC
        if offspring2(i,ric)==ric
            CHuboff(sh1)=ric;
            sh1=sh1+1;
        end
    end
    if sh1>=5
        chk=1;
    end
    cun=cun+1;
    if cun==10
        c=randi([2 NC-1]);
    offspring2(i,:)=x1;   
    offspring2(i,1:c)=x2(1:c);           
    sh1=1;   
     CHuboff=zeros(1);
    for ric=1:NC
        if offspring2(i,ric)==ric
            CHuboff(sh1)=ric;
            sh1=sh1+1;
        end
    end
        chk=1;
    end
        end
        if sh1==9
            Huboff2(i,:)=randsample(CHuboff,4);
            v1=Huboff2(i,1);
            v2=Huboff2(i,2);
            v3=Huboff2(i,3);
            v4=Huboff2(i,4);
            offspring2(i,v1)=v1;
            offspring2(i,v2)=v2;
            offspring2(i,v3)=v3;
            offspring2(i,v4)=v4;
        end
        if sh1==8
            Huboff2(i,:)=randsample(CHuboff,4);
            v1=Huboff2(i,1);
            v2=Huboff2(i,2);
            v3=Huboff2(i,3);
            v4=Huboff2(i,4);
            offspring2(i,v1)=v1;
            offspring2(i,v2)=v2;
            offspring2(i,v3)=v3;
            offspring2(i,v4)=v4;

        end
        if sh1==7
             Huboff2(i,:)=randsample(CHuboff,4);
            v1=Huboff2(i,1);
            v2=Huboff2(i,2);
            v3=Huboff2(i,3);
            v4=Huboff2(i,4);
            offspring2(i,v1)=v1;
            offspring2(i,v2)=v2;
            offspring2(i,v3)=v3;
            offspring2(i,v4)=v4;

        end
         if sh1==6
             Huboff2(i,:)=randsample(CHuboff,4);
            v1=Huboff2(i,1);
            v2=Huboff2(i,2);
            v3=Huboff2(i,3);
            v4=Huboff2(i,4);
            offspring2(i,v1)=v1;
            offspring2(i,v2)=v2;
            offspring2(i,v3)=v3;
            offspring2(i,v4)=v4;

        end
        if sh1==5
            Huboff2(i,1)=CHuboff(1); 
            Huboff2(i,2)=CHuboff(2); 
            Huboff2(i,3)=CHuboff(3);
             Huboff2(i,4)=CHuboff(4);
            v1=Huboff2(i,1);
            v2=Huboff2(i,2);
            v3=Huboff2(i,3);
             v4=Huboff2(i,4);
            offspring2(i,v1)=v1;
            offspring2(i,v2)=v2;
            offspring2(i,v3)=v3;
            offspring2(i,v4)=v4;
        end
        for jo=1:NC 
               if  offspring2(i,jo)==Huboff2(i,1)
                continue 
               end
               if offspring2(i,jo)==Huboff2(i,2)
                 continue
               end
               if offspring2(i,jo)==Huboff2(i,3)
                 continue
               end
               if offspring2(i,jo)==Huboff2(i,4)
                   continue
                       else
                    for ii=1:s
                         dis(1,ii)=Distance(offspring2(i,jo),Huboff2(i,ii)); 
                    end
                     [~,indexdis]=min(dis(1,:));
                    offspring2(i,jo)=Huboff2(i,indexdis);
               end
       end
  
        i=i+1;
    end
    
end    
Huboff=[Huboff1;Huboff2];  
crosspop=[offspring1;offspring2];    

    %%%%%%%%%%%%%%%%%%%%%%%%%%%   Mutation    %%%%%%%%%%%%%%%%%%%%%%%%%
    
pi=rand();
Hubmut=zeros(1);
save=zeros(10,1);
for y=1:nmut
    ti=randi([1 90]); 
    save(y,1)=ti;
    if pi>=0.3
        popmut2(y,:)=0;
        Hubmut2(y,:)=0;   
%     if BBpop==0
%         popmut1(y,:)=BBpop1(ti,:);
%         Hubmut1(y,:)=BBHub1(ti,:);
%     else
%         BBpop1=0;
        popmut1(y,:)=crosspop(ti,:);
        Hubmut1(y,:)=Huboff(ti,:);
%     end
        
        tas=randsample(Hubmut1(y,:),1);
        pyp=zeros(1);
        for xe=1:NC            
           if popmut1(y,xe)~=xe
               pyp(xe)=xe;   
           else
               pyp(xe)=inf;
           end
        end
       
          tat=0;
       while tat==0
           ui=randsample(pyp,1);
           if ui~=inf
               tat=1;
           end
       end
        
        fi=find(Hubmut1(y,:)==tas);
        if fi==1
        Hubmut1(y,fi)=ui;
        end
        if fi==2
        Hubmut1(y,fi)=ui;
        end
        if fi==3
        Hubmut1(y,fi)=ui;
        end
         for jh=1:NC               
               for kw=1:s               
                           
                if (Hubmut1(y,kw)==jh)
                    popmut1(y,jh)=Hubmut1(y,kw);
                else
                   
                    for tt=1:s
                        
                        dis(1,tt)=Distance(jh,Hubmut1(y,tt));
                    
                    
                    end
                  
                    [~,indexdis]=min(dis(1,:));
                    popmut1(y,jh)=Hubmut1(y,indexdis);                   
                end
               end
         end
    else
        popmut1(y,:)=0;
        Hubmut1(y,:)=0;
%     if BBpop==0
        popmut2(y,:)=crosspop(ti,:);
        Hubmut2(y,:)=Huboff(ti,:);
%     else
%         BBpop1=0;
%         popmut2(y,:)=BBpop(ti,:);
%         Hubmut2(y,:)=BBHub(ti,:);
%     end
        
         pip=zeros(1);
      
       for xe=1:NC
           if popmut2(y,xe)~=xe
               pip(xe)=xe;    
           else
               pip(xe)=inf;
           end
       end
        tag=0;
       while tag==0
           ac=randsample(pip,1);
           if ac~=inf
               tag=1;
           end
       end
             
       df=popmut2(y,ac); 
       ptp=zeros(1);
       for ug=1:s
           if Hubmut2(y,ug)==df
               ptp(ug)=inf;
           else
               ptp(ug)=Hubmut2(y,ug);
           end
       end
       tab=0;
       while tab==0
           st=randsample(ptp,1);
           if st~=inf
               tab=1;
           end
       end
       
       popmut2(y,ac)=st; 
    end    
      
end
for an=1:nmut
nm=1;
for ii=1:NC
        
        if popmut1(an,ii)==ii
            Hubmutv1(an,nm)=ii;
            nm=nm+1;
        end        
end
end
%%%%%%%%%%%%%%%%%%%%%%% Update Crosspop %%%%%%%%%%%%%%%%%%%
if popmut1~=0
    for i=1:10
    Huboff(save(i,1),:)=Hubmutv1(i,:);
    crosspop(save(i,1),:)=popmut1(i,:);
    end
else
    for i=1:10
     crosspop(save(i,1),:)=popmut2(i,:);
     Huboff(save(i,1),:)=Hubmut2(i,:);
    end
end


         %%%%%%%%%%%%%%%%%%%%% Merge  %%%%%%%%%%%%%%%%%%%%%%%%%%

    if BBpop==0
    [newpop]=[crosspop;BBpop1];
    [newHub]=[Huboff;BBHub1];
    else
    [newpop]=[crosspop;BBpop];
    [newHub]=[Huboff;BBHub];
    end
      

          %%%%%%%%%%%%%%%%%%%% Sort %%%%%%%%%%%%%%%%%%%%%%%%%%%%
nbestpop=zeros(popsize,NC);
nbestHub=zeros(popsize,s);
nvalue=zeros(popsize,1);
vfit1=zeros(popsize,1);
vfit2=zeros(popsize,1);
vfit3=zeros(popsize,1);
v2fit1=zeros(popsize,1);
v2fit2=zeros(popsize,1);
v2fit3=zeros(popsize,1);
vD1=zeros(popsize,1);
vD2=zeros(popsize,1);
vD3=zeros(popsize,1);
v2D1=zeros(popsize,1);
v2D2=zeros(popsize,1);
v2D3=zeros(popsize,1);
[finalfit,fit1,fit2,fit3,D1,D2,D3]= qla_evaluatePopulation(newpop,newHub,scen);
[value,index]=sort(finalfit,'descend');
Npop=zeros(popsize,NC);
for i=1:popsize
    for j=1:NC
%         for e=1:s
    Npop(i,j)=newpop(index(i),j);
    vfit1(i)=fit1(index(i));
    vfit2(i)=fit2(index(i));
    vfit3(i)=fit3(index(i));
      vD1(i)=D1(index(i));
    vD2(i)=D2(index(i));
    vD3(i)=D3(index(i));
    
%     NHub(i,e)=newHub(index(i),e);
%         end
    end
end
% tester=0;
for i=1:popsize
%     if value(i)==tester
%         continue
%     end
    if nvalue(i)==inf
            continue
    end
    for j=i+1:popsize
        if nvalue(j)==inf
            continue
        end
        if value(i)==value(j)
            if Npop(i,:)==Npop(j,:)
                 tester=value(i);
                 nvalue(i)=value(i);
                 nvalue(j)=inf;
            else
                nvalue(i)=value(i);
                nvalue(j)=value(j);
            end
            
        else
              nvalue(i)=value(i);
              nvalue(j)=value(j);
            
        end
    end
end
bestindex=zeros(popsize,1);
for i=1:popsize
    if nvalue(i)~=inf
        bestindex(i)=index(i);
    end
end
bestpop=zeros(popsize,NC);
bestHub=zeros(popsize,s);
for i=1:popsize
    if  bestindex(i)~=0
        bestpop(i,:)=newpop(bestindex(i),:);
        bestHub(i,:)=newHub(bestindex(i),:);
    end
end

for i=1:popsize

    if nbestpop(i,:)==inf
            continue
    end
    for j=i+1:popsize
        if nbestpop(j,:)==inf
            continue
        end
        if bestpop(i,:)==bestpop(j,:)
                 nbestpop(i,:)=bestpop(i,:);
                 nbestHub(i,:)=bestHub(i,:);
                 nbestpop(j,:)=inf;
                 nbestHub(j,:)=inf;
            
            
        else
              nbestpop(i,:)=bestpop(i,:);
              nbestHub(i,:)=bestHub(i,:);
              nbestpop(j,:)=bestpop(j,:);
              nbestHub(j,:)=bestHub(j,:);
            
        end
    end
end
% ffit=sort(nvalue);
Bpop=zeros(10,NC);
BHub=zeros(10,s);
jq=0;
csh=0;
while csh==0
for i=1:popsize
        if nbestpop(i,:)~=0
            if nbestpop(i,:)~=inf
            jq=jq+1;
            v2fit1(jq)=vfit1(i);
            v2fit2(jq)=vfit2(i);
            v2fit3(jq)=vfit3(i);
            v2D1(jq)=vD1(i);
            v2D2(jq)=vD2(i);
            v2D3(jq)=vD3(i);
            Bfit(jq)=nvalue(i);
            Bpop(jq,:)=nbestpop(i,:);
            BHub(jq,:)= nbestHub(i,:);
            end
        end
        if jq==10
            csh=1;
        end
   
end
end
% [finalfit3] =main3(Bpop,BHub);

    %%%%%%%%%%%%%%%%%%%%%%%%%% Select  %%%%%%%%%%%%%%%%%%%%%%%%%%%%

for i=1:10    
    BBfit(i)=Bfit(i);
    BBpop(i,:)=Bpop(i,:);
    BBHub(i,:)=BHub(i,:);
end

    %%%%%%%%%%%%%%%%%%%%%%%%% Show Result %%%%%%%%%%%%%%%%%%%%%%%%%%
   

    Gpop=BBpop(1,:);
    GHub=BBHub(1,:);
    fitness=BBfit(1);    
    f1=v2fit1(1);
    f2=v2fit2(1);
    f3=v2fit3(1);
    D1=v2D1(1);
    D2=v2D2(1);
    D3=v2D3(1);
    fitness(iter)=fitness;
    f1(iter)=f1;
    f2(iter)=f2;
    f3(iter)=f3;
    D1(iter)=D1;
    D2(iter)=D2;
    D3(iter)=D3;
    BestPop=Gpop(1,:);  
    Best(iter)=Bfit(1);
    
%%%%%%%%%%%%%%%%%%%%%%%%% Improve Mechanism %%%%%%%%%%%%%%%%%%%%%%%%    
        
%     if iter>=2
%         if Best(iter-1)==Best(iter)
%             cunterr=cunterr+1;
%         end
%         if Best(iter-1)~=Best(iter)
%             cunterr=0;
%         end
%     end
%     if cunterr==10
%    popmut3=zeros(1,NC);         
% % for y=1:100  
%  y=1;
%  sign=1;
% while sign~=0
%    
%         Hubmut3=GHub;
%      for j=1:NC               
%        for k=1:s
%                  
%             
%                 if (Hubmut3(1,k)==j)
%                     popmut3(1,j)=Hubmut3(1,k);
%                 else
%                     D=inf;
%                     for ii=1:s
%                         aa=((Cposition(1,j)-Cposition(1,Hubmut3(1,ii)))^2+(Cposition(2,j)-Cposition(2,Hubmut3(1,ii)))^2)^0.5;
%                     
%                     if aa<D
%                         D=aa;
%                         sh=Hubmut3(1,ii);
%                     end
%                     end
%                     popmut3(1,j)=sh;
%                     
%                 end                     
%        end 
%     end 
%         pip=zeros(1);
%       
%        for xe=1:NC
%            if popmut3(1,xe)~=xe
%                pip(xe)=xe;    
%            else
%                pip(xe)=inf;
%            end
%        end
%         tag=0;
%        while tag==0
%            ac=randsample(pip,1);
%            if ac~=inf
%                tag=1;
%            end
%        end
%          tag1=0;
%        while tag1==0
%            ac1=randsample(pip,1);
%            if ac1~=inf
%                tag1=1;
%            end
%        end
%              
%        df=popmut3(1,ac); 
%        ptp=zeros(1);
%        for ug=1:s
%            if Hubmut3(1,ug)==df
%                ptp(ug)=inf;
%            else
%                ptp(ug)=Hubmut3(1,ug);
%            end
%        end
%        tab=0;
%        while tab==0
%            st=randsample(ptp,1);
%            if st~=inf
%                tab=1;
%            end
%        end
%         df1=popmut3(1,ac1); 
%        ptp1=zeros(1);
%        for ug=1:s
%            if Hubmut3(1,ug)==df1
%                ptp1(ug)=inf;
%            else
%                ptp1(ug)=Hubmut3(1,ug);
%            end
%        end
%        tab1=0;
%        while tab1==0
%            st1=randsample(ptp1,1);
%            if st1~=inf
%                tab1=1;
%            end
%        end
%         popmut3(1,ac)=st;
%         popmut3(1,ac1)=st1;
%        
%      
%      [checkfit]=main3(popmut3(1,:),Hubmut3(1,:));
%      if checkfit<Best(iter-1)
%      BBpop(1,:)=popmut3(1,:);
%      BBHub(1,:)=Hubmut3(1,:);
%      BestPop=popmut3;
%      Best(iter)=checkfit;
%      fitness(iter)=checkfit;
%      cunterr=0;
%       sign=0;
%      else
%           popmut4=popmut3;
%            Hubmut4=randsample(GHub,3);
% 
%         pip=zeros(1);
%       
%        for xe=1:NC
%            if popmut4(1,xe)~=xe
%                pip(xe)=xe;    
%            else
%                pip(xe)=inf;
%            end
%        end
%         tag=0;
%        while tag==0
%            ac=randsample(pip,1);
%            if ac~=inf
%                tag=1;
%            end
%        end
%              
%        df=popmut4(1,ac); 
%        ptp=zeros(1);
%        for ug=1:s
%            if Hubmut4(1,ug)==df
%                ptp(ug)=inf;
%            else
%                ptp(ug)=Hubmut4(1,ug);
%            end
%        end
%        tab=0;
%        while tab==0
%            st=randsample(ptp,1);
%            if st~=inf
%                tab=1;
%            end
%        end
%        
%      popmut4(1,ac)=st;
%      [checkfit2]=main3(popmut4(1,:),Hubmut4(1,:));
%      if checkfit2<Best(iter-1)
%      BBpop(1,:)=popmut4(1,:);
%      BBHub(1,:)=Hubmut4(1,:);
%      BestPop=popmut4;
%      Best(iter)=checkfit2;
%      fitness(iter)=checkfit2;
%      cunterr=0;
%       sign=0;
%      else
%          popmut5=zeros(1,NC);
%         Hubmut5=Hubmut4;
%         tas=randsample(Hubmut5,1);
%         pyp=zeros(1);
%         for xe=1:NC            
%            if popmut5(1,xe)~=xe
%                pyp(xe)=xe;   
%            else
%                pyp(xe)=inf;
%            end
%         end
%        
%           tat=0;
%        while tat==0
%            ui=randsample(pyp,1);
%            if ui~=inf
%                tat=1;
%            end
%        end
%         
%         fi=find(Hubmut5(1,:)==tas);
%         if fi==1
%         Hubmut5(1,fi)=ui;
%         end
%         if fi==2
%         Hubmut5(1,fi)=ui;
%         end
%         if fi==3
%         Hubmut5(1,fi)=ui;
%         end
%          for jh=1:NC               
%                for kw=1:s               
%                            
%                 if (Hubmut5(1,kw)==jh)
%                     popmut5(1,jh)=Hubmut5(1,kw);
%                 else
%                     D=inf;
%                     for tt=1:s
%                         aa=((Cposition(1,jh)-Cposition(1,Hubmut5(1,tt)))^2+(Cposition(2,jh)-Cposition(2,Hubmut5(1,tt)))^2)^0.5;
%                     
%                     if aa<D
%                         D=aa;
%                         sh=Hubmut5(1,tt);
%                     end
%                     end
%                     popmut5(1,jh)=sh;                    
%                 end
%                end
%          end
%          
%      end
%         [checkfit3]=main3(popmut5(1,:),Hubmut5(1,:));
%      if checkfit3<Best(iter-1)
%      BBpop(1,:)=popmut5(1,:);
%      BBHub(1,:)=Hubmut5(1,:);
%      BestPop=popmut5(1,:);
%      Best(iter)=checkfit3;
%      fitness(iter)=checkfit3;
%      cunterr=0;
%       sign=0;
%      end
%      end
%      if y==100
%          sign=0;
%      end
%      y=y+1;
%  end
% % end
%     end
%     Mean(iter)=mean(fitness);
    
       disp([' Iteration = '  num2str(iter) ...
        '     BestPop = '  num2str(BestPop()) ...
        '      Fitness = ' num2str(fitness(iter))...
        '     Fit1 = '     num2str(f1(iter))...
        '      Fit2 = '    num2str(f2(iter))...
        '   D1 = ' num2str(D1(iter)) ...
        '    D2 = ' num2str(D2(iter)) ...
        '    D3 = ' num2str(D3(iter)) ...
        '      Fit3 = '    num2str(f3(iter))])
end

%%%%% Result %%%%%%%%
figure(1);
semilogy(Best,'r');
hold on
% semilogy(Mean,'b');
xlabel('Iteration');
ylabel('Fitness');
legend('Best');
title('GA');
toc


