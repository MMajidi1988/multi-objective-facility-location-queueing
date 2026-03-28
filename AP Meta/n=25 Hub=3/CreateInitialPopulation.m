  function [population,hub]=CreateInitialPopulation()


s=3;     %Number of Hub
NC=25;   %Number of customer
popsize=100;
pop=zeros(popsize,NC);
Cposition=[12636.45867 22994.53478 25109.37858 35977.22805 54465.36174 16506.58187 25889.01526 30357.65372 36139.99901 44386.0534 16426.28294 25369.50703 32669.6592 37849.57761 45698.53245 20768.86832 25455.42141 30305.01631 33111.91434 43694.25232 7921.644053 20487.77222 30630.36261 32246.72839 36425.40397
    19644.93732 18316.4944 13461.0336 21761.23247 14583.89482 34491.87543 30419.91407 31045.62254 31567.07613 32801.2784 39421.336 39226.36933 38251.49682 38326.66389 38341.09769 45081.38385 46525.8094 47419.11249 45662.96508 42765.66542 53604.7165 51738.53899 49230.52004 50584.33967 49852.41302 
];
% vhub=zeros(popsize,s);
newH=zeros(popsize,s);

for i=1:popsize
    
                 newH(i,:)=randsample(NC,3);
end

for i=1:popsize
    for j=1:NC               
       for k=1:s
                 
            
                if (newH(i,k)==j)
                    pop(i,j)=newH(i,k);
                else
                    D=inf;
                    for ii=1:s
                        aa=((Cposition(1,j)-Cposition(1,newH(i,ii)))^2+(Cposition(2,j)-Cposition(2,newH(i,ii)))^2)^0.5;
                    
                    if aa<D
                        D=aa;
                        sh=newH(i,ii);
                    end
                    end
                    pop(i,j)=sh;
                    
                end                     
       end 
    end
    
   
end 
population=pop;
hub=newH;

 end