 clc
clear
close all
format shortG
NC=10;

population=[1,2,3,1,1,1,1,1,1,1;1,2,3,2,1,1,1,1,1,1;1,2,3,1,2,1,1,1,1,1;1,2,3,1,1,2,1,1,1,1;1,2,3,1,1,1,2,1,1,1;1,2,3,1,1,1,1,2,1,1;1,2,3,1,1,1,1,1,2,1;1,2,3,1,1,1,1,1,1,2;1,2,3,3,1,1,1,1,1,1;1,2,3,1,3,1,1,1,1,1];
hub=[1,2,3;1,2,3;1,2,3;1,2,3;1,2,3;1,2,3;1,2,3;1,2,3;1,2,3;1,2,3];

[finalfit,fit1,fit2,fit3] =main2(population, hub);
[value,index]=sort(finalfit);
Fit1=fit1(index(1));
Fit2=fit2(index(1));
Fit3=fit3(index(1));
Bestpop=zeros(1,NC);
Bestpop=population(index,:);
Fitness=value(1);
                  
 

 disp([' Bestpop = ' num2str(Bestpop(1,:)) ...
         '   Fit1 = ' num2str(fit1(index(1))) ...
        '    Fit2 = ' num2str(fit2(index(1)))...
        '    Fit3 = ' num2str(fit3(index(1)))...
        '    Fitness = ' num2str(Fitness())])
     