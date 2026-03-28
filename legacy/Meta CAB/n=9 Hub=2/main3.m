 function [sol]=main3(popu,hub)

s=3;     %Number of Hub
maxc=5;
NC=10;   %Number of customer
popsize=1;
pop=popu;
Hub=hub;
landa=[19 17 18 10 12 11 15 14 13 15];
mo=[5 6 4 7 9 10 2 3 8 6];
Cposition=[
24497  24497  7205  24497  7205   57640  24497  7205  30261  24497  
0  10  1448  1448  4344  4344  5792  7240  8688  10136  
];

p0=zeros(popsize,s);
mu=zeros(popsize,s);
alfa=zeros(popsize,s);
Ro=zeros(popsize,s);
w=zeros(1,s);   
wq=zeros(1,s);
L=zeros(1,s);
fit1=zeros(popsize,1);
Lmax=8;
p=zeros(popsize,s*maxc);
pcost=zeros(popsize,s);
beta=0.2;
gama=1;
A=1.01;
mm=zeros(popsize,s);
fit2=zeros(popsize,1);
temp1=zeros(popsize,1);
Hubdemand=[38.6640000000000,1,18.5230000000000,39.4760000000000,1,9.53400000000000,51.5090000000000,32.4550000000000,1,75.6320000000000;1,1,1,1,1,1,1,1,1,1;19.3630000000000,1,9.27600000000000,19.7690000000000,1,4.77500000000000,25.7960000000000,16.2530000000000,1,37.8770000000000;19.2710000000000,1,9.23200000000000,19.6760000000000,1,4.75200000000000,25.6740000000000,16.1760000000000,1,37.6970000000000;1.26100000000000,1,1,1.28800000000000,1,1,1.68000000000000,1.05900000000000,1,2.46800000000000;7.18500000000000,1,3.44200000000000,7.33600000000000,1,11.9780000000000,9.57300000000000,6.03100000000000,1,14.0560000000000;30.2520000000000,1,14.4920000000000,30.8870000000000,1,7.46000000000000,40.3020000000000,25.3940000000000,1,59.1770000000000;11.4610000000000,1,5.49000000000000,11.7010000000000,1,2.82600000000000,15.2680000000000,9.62000000000000,1,22.4190000000000;1,1,1,1,1,1,1,1,1,1;15.7590000000000,1,7.54900000000000,16.0900000000000,1,3.88600000000000,20.9940000000000,13.2280000000000,1,30.8270000000000];
fitdelta=zeros(popsize,s);
mu3=zeros(popsize,s);
Ro3=zeros(popsize,s);
delta=zeros(popsize,s);
deltabar=zeros(popsize,s);
fit3=zeros(popsize,1);
temp3=zeros(popsize,1);
w1=0.3;
w2=0.4;
w3=0.3;
T1=1;
T2=25;
T3=10;
D1manfi=zeros(popsize,1);
D2manfi=zeros(popsize,1);
D3manfi=zeros(popsize,1);
D1mosbat=zeros(popsize,1);
D2mosbat=zeros(popsize,1);
D3mosbat=zeros(popsize,1);
finalfit=zeros(popsize,1);
p3=zeros(popsize,30);
bimali=zeros(popsize,30);
% for an=1:size(popu,1)
% num=1;
% for ii=1:NC
%         
%         if pop(an,ii)==ii
%             Hub(an,num)=ii;
%             num=num+1;
%         end        
% end
% end
%     
for i=1:popsize
          
        for a=1:s
            b=find(pop(i,:)==Hub(i,a));       
            mainlanda=sum(landa(b));
            mu(i,a)=mo(Hub(i,a));
            alfa(i,a)=mainlanda/mu(i,a);
            Ro(i,a)=mainlanda/(s*mu(i,a));
            if (Ro(i,a)==1)
                cc=((alfa(i,a).^s)/(fact(s)))*(maxc-s+1);
                bb=0;
                for g=0:s-1
                    bb=bb+(alfa(i,a).^g)/(fact(g));
                end
                
                p0(i,a)=1/(cc+bb);
               
            else
                cc=(((alfa(i,a).^s)/(fact(s)))*(((1-Ro(i,a).^(maxc-s+1))/(1-Ro(i,a)))));
                bb=0;
                for m=0:s-1
                    bb=bb+(alfa(i,a).^m)/(fact(m));
                end
                p0(i,a)=1/(cc+bb);               
                              
            end
            for u=1:maxc
                   if (a==1)
                       if (u<s)
                    
                         p(i,u)=((alfa(i,a).^u)/(fact(u)))*p0(i,a); 
                       else
                                     
                        p(i,u)=((alfa(i,a).^s)/(fact(s)))*(Ro(i,a).^(u-s))*(p0(i,a));
                                                        
                      end
                   end
                   
                   if (a==2)
                       if (u<s)
                    
                         p(i,u+5)=((alfa(i,a).^u)/(fact(u)))*p0(i,a); 
                       else
                                     
                        p(i,u+5)=((alfa(i,a).^s)/(fact(s)))*(Ro(i,a).^(u-s))*(p0(i,a));
                                                        
                      end
                   end
                   if (a==3)
                       if (u<s)
                    
                     p(i,u+10)=((alfa(i,a).^u)/(fact(u)))*p0(i,a); 
                       else
                                     
                        p(i,u+10)=((alfa(i,a).^s)/(fact(s)))*(Ro(i,a).^(u-s))*(p0(i,a));
                                                        
                      end
                   end
                
               
            end
               
                                  
            ff=0;
            for l=s:maxc-1
                if (l==1)
                    ff=ff+(l-s+1)*p(i,l);
                    dd=1/((s*mu(i,a))*(1-p(i,maxc)));
                end
                if (l==2)
                    ff=ff+(l-s+1)*p(i,l+5);
                    dd=1/((s*mu(i,a))*(1-p(i,2*maxc)));
                end
                if (l==3)
                    ff=ff+(l-s+1)*p(i,l+10);
                    dd=1/((s*mu(i,a))*(1-p(i,3*maxc)));
                end
             
                 
            end
            wq(a)=dd*ff;
            w(a)=(1/mu(i,a))+wq(a);
            L(a)=mainlanda*(1-p(i,maxc))*w(a);
        end
       
    
    temp=max(L(1),L(2));
    
    if (temp>L(3))
        fit1(i)=temp;
    else
        fit1(i)=L(3);       
    end  
         
     if (fit1(i)>Lmax)
              fit1(i)=inf;
     end
    if (fit1(i)<0)
        fit1(i)=inf;
    end
end

for z=1:popsize
    for y=1:s
        v=find(pop(z,:)==Hub(z,y));
        sv=size(v,2);
        for q=1:sv
             mm(z,y)=mm(z,y)+(norm(Cposition(:,v(q))-Cposition(:,Hub(z,y)),2));
             
            pcost(z,y)=mm(z,y)*gama*(A^(beta)*mm(z,y));
        end
    end
    fit2(z)=pcost(z,1)+pcost(z,2)+pcost(z,3);
%     qq=find(pcost(z,:)==0);
%     sqq=size(qq,2);
%     if (sqq==0)
%         temp1(z)=min(pcost(z,1),pcost(z,2)); 
%    if (temp1(z)<pcost(z,3))
%        fit2(z)=temp1(z);
%    else
%        fit2(z)=pcost(z,3);
%    end
%     end
%     if (sqq==1)
%     if(qq==1)
%          fit2(z)= min(pcost(z,2),pcost(z,3));
%     end
%     if(qq==2)
%          fit2(z)= min(pcost(z,1),pcost(z,3));
%     end
%     if(qq==3)
%          fit2(z)= min(pcost(z,1),pcost(z,2));
%     end
%         
%     end
%     if(sqq==2)
%         temp1(z)=max(pcost(z,1),pcost(z,2));
%         if (temp1(z)>pcost(z,3))
%             fit2(z)=temp1(z);
%         else
%             fit2(z)=pcost(z,3);
%         end
%         
%     end
        
end

for x=1:popsize
    for c=1:s
           rr=find(pop(x,:)==Hub(x,c));       

           
            ed=size(rr,2);
            totalHD=0;
           for or=1:ed
           totalHD=totalHD+Hubdemand(rr(or),Hub(x,c));
           end
           mainlanda3=sum(landa(rr));
            mu3(x,c)=mo(Hub(x,c));            
            Ro3(x,c)=mainlanda3/(mu3(x,c));
            srr=size(rr,2);
            delta(x,c)=totalHD;
            if c==1
                for ee=1:srr
                p3(x,ee)=p3(x,ee)+(exp(-Ro3(x,c)))*((Ro3(x,c).^ee)/(fact(ee)));
                bimali(x,ee)=bimali(x,ee)+(1/(1+ee));
                             
                
                end
                btotal=sum(bimali(x,:));
                ptotal=sum(p3(x,:));
                deltabar(x,c)=delta(x,c)*(btotal)*( ptotal); 
                
            end
            if c==2
                for ee=1:srr
                p3(x,ee+7)=p3(x,ee+7)+(exp(-Ro3(x,c)))*((Ro3(x,c).^ee)/(fact(ee)));
                bimali(x,ee+7)=bimali(x,ee+7)+(1/(1+ee));
                
                               
                
                end
                btotal=sum(bimali(x,:));
                ptotal=sum(p3(x,:));
                deltabar(x,c)=delta(x,c)*(btotal)*( ptotal);
               
            end
            if c==3
                
                for ee=1:srr
                p3(x,ee+14)=p3(x,ee+14)+(exp(-Ro3(x,c)))*((Ro3(x,c).^ee)/(fact(ee)));
                bimali(x,ee+14)=bimali(x,ee+14)+(1/(1+ee));
                             
                
                end
                btotal=sum(bimali(x,:));
                ptotal=sum(p3(x,:));
                deltabar(x,c)=delta(x,c)*(btotal)*( ptotal);
                
            end
            
            
    end
   
end
for fj=1:popsize
    fitdelta(fj,1)=delta(fj,1)-deltabar(fj,1);
    fitdelta(fj,2)=delta(fj,2)-deltabar(fj,2);
    fitdelta(fj,3)=delta(fj,3)-deltabar(fj,3);
     fit3(fj)=fitdelta(fj,1)+ fitdelta(fj,2)+ fitdelta(fj,3);
%      if fitdelta(fj,1)<0
%         fitdelta(fj,1)=inf;
%     end
%     if fitdelta(fj,2)<0
%         fitdelta(fj,2)=inf;
%     end
%     if fitdelta(fj,3)<0
%         fitdelta(fj,3)=inf;
%     end
%    temp3(fj)=min(fitdelta(fj,1),fitdelta(fj,2));
%    if (temp3(fj)<fitdelta(fj,3))
%        fit3(fj)=temp3(fj);
%    else
%        fit3(fj)=fitdelta(fj,3);
%    end
end



for i=1:popsize
    if (fit1(i)>T1)
        D1mosbat(i)=fit1(i)-T1;
    else
        D1manfi(i)=T1-fit1(i);
    end
   
    if (fit2(i)>T2)
        D2mosbat(i)=fit2(i)-T2;
    else
        D2manfi(i)=T2-fit2(i);
    end
    
    if (fit3(i)>T3)
        D3mosbat(i)=fit3(i)-T3;
    else
        D3manfi(i)=T3-fit3(i);
    end
    
    finalfit(i)=(w1.*D1mosbat(i))+(w2.*D2mosbat(i))+(w3.*D3mosbat(i));
   
end


sol=finalfit;
 end