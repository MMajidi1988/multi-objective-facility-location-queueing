clc
clear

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

maxiter=500;                   % number of iteration



%%%%%%%%%%%%%%%%%%%%   Initialization   %%%%%%%%%%%%%%%%%%%%
tic
[pop,Hub]=CreateInitialPopulation();

%%%%%%%%%%%%%%%%%%%%   Main Loop     %%%%%%%%%%%%%%%%%%%%%%%%
NC=40;
Cposition=[
7205.289932 15537.36327 22828.80919 24497 28800.63956 36049.81735 44214.74057 57381.826 14489.87828 21982.44728 25546.72434 28010.43779 31667.97507 35325.57689 39010.27011 46538.46633 15642.40875 21748.59601 27669.19842 31878.07236 34261.82181 37838.3365 41800.61293 49314.93559 17135.74594 23585.26353 25526.21325 30190.41841 31036.09441 33143.70983 37541.49063 47002.06135 5679.073157 16606.42899 21080.51968 27605.6012 31389.79815 31983.14967 34646.96998 37794.98457
7026.341011 25168.8338 21365.28081 4616.420841 21073.05415 22340.5202 22113.96463 12161.43936 34680.2171 33787.97238 32441.7636 28332.19869 31234.01274 31561.32723 32965.91255 32770.83324 38977.8559 39878.02696 38378.59647 37932.54228 39477.37352 37735.4782 38697.29682 37871.66388 46454.97883 44119.10513 47274.61333 47481.00281 46460.20131 45669.81 43224.18598 42755.9911 53699.13418 51845.24425 52770.80829 50730.43641 48627.16806 51902.73113 49621.16752 49497.46564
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
                         D=inf;
                    for ii=1:s
                        aa=((Cposition(1,offspring1(i,jo))-Cposition(1,Huboff1(i,ii)))^2+(Cposition(2,offspring1(i,jo))-Cposition(2,Huboff1(i,ii)))^2)^0.5;
                    
                    if aa<D
                        D=aa;
                        bug=Huboff1(i,ii);
                    end
                    end
                    offspring1(i,jo)=bug;
                         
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
                    D=inf;
                    for ii=1:s
                        aa=((Cposition(1,offspring2(i,jo))-Cposition(1,Huboff2(i,ii)))^2+(Cposition(2,offspring2(i,jo))-Cposition(2,Huboff2(i,ii)))^2)^0.5;
                    
                    if aa<D
                        D=aa;
                        numb=Huboff2(i,ii);
                    end
                    end
                    offspring2(i,jo)=numb;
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
                    D=inf;
                    for tt=1:s
                        aa=((Cposition(1,jh)-Cposition(1,Hubmut1(y,tt)))^2+(Cposition(2,jh)-Cposition(2,Hubmut1(y,tt)))^2)^0.5;
                    
                    if aa<D
                        D=aa;
                        sh=Hubmut1(y,tt);
                    end
                    end
                    popmut1(y,jh)=sh;                    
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
    
%     disp([' Iteration = '  num2str(iter) ...
%         '     BestPop = '  num2str(BestPop()) ...
%         '      Fitness = ' num2str(fitness(iter))...
%         '     Fit1 = '     num2str(f1(iter))...
%         '      Fit2 = '    num2str(f2(iter))...
%         '   D1 = ' num2str(D1(iter)) ...
%         '    D2 = ' num2str(D2(iter)) ...
%         '    D3 = ' num2str(D3(iter)) ...
%         '      Fit3 = '    num2str(f3(iter))])
end

%%%%% Result %%%%%%%%
figure(1);
semilogy(Best);
hold on
% semilogy(Mean,'b');

legend('Best');
title('GA');
toc


