 function [sol]=main1(popu,hub)

s=4;     %Number of Hub
maxc=5;
NC=20;   %Number of customer
popsize=100;
pop=popu;
Hub=hub;
landa=[19 17 18 10 12 11 15 14 13 15 10 9 20 13 8 21 16 10 17 19];
mo=[5 6 4 7 9 10 2 3 8 6 9 3 8 8 2 5 10 9 6 3];
Cposition=[
24497 24497 7205 24497 7205 57640 24497 7205 30261 24497 56199 14410 21615 53317 28820 57640 23056 51876 23056 31702
0 10 1448 1448 4344 4344 5792 7240 8688 10136 10136 13032 13032 13032 14480 14480 15928 17376 18824 18824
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
Hubdemand=[38.6640000000000,1,18.5230000000000,39.4760000000000,1,9.53400000000000,51.5090000000000,32.4550000000000,1,75.6320000000000,1,19.8960000000000,1,1,1,28.4710000000000,27.0230000000000,1.10500000000000,66.8210000000000,46.6920000000000;1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1;19.3630000000000,1,9.27600000000000,19.7690000000000,1,4.77500000000000,25.7960000000000,16.2530000000000,1,37.8770000000000,1,9.96300000000000,1,1,1,14.2580000000000,13.5330000000000,1,33.4640000000000,23.3830000000000;19.2710000000000,1,9.23200000000000,19.6760000000000,1,4.75200000000000,25.6740000000000,16.1760000000000,1,37.6970000000000,1,9.91600000000000,1,1,1,14.1910000000000,13.4690000000000,1,33.3050000000000,23.2720000000000;1.26100000000000,1,1,1.28800000000000,1,1,1.68000000000000,1.05900000000000,1,2.46800000000000,1,1,1,1,1,1,1,1,2.18000000000000,1.52300000000000;7.18500000000000,1,3.44200000000000,7.33600000000000,1,11.9780000000000,9.57300000000000,6.03100000000000,1,14.0560000000000,1,3.69700000000000,1,1,1,35.7680000000000,5.02200000000000,1.38800000000000,12.4180000000000,58.6580000000000;30.2520000000000,1,14.4920000000000,30.8870000000000,1,7.46000000000000,40.3020000000000,25.3940000000000,1,59.1770000000000,1,15.5670000000000,1,1,1,22.2760000000000,21.1430000000000,1,52.2820000000000,36.5330000000000;11.4610000000000,1,5.49000000000000,11.7010000000000,1,2.82600000000000,15.2680000000000,9.62000000000000,1,22.4190000000000,1,5.89700000000000,1,1,1,8.43900000000000,8.01000000000000,1,19.8070000000000,13.8400000000000;1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1;15.7590000000000,1,7.54900000000000,16.0900000000000,1,3.88600000000000,20.9940000000000,13.2280000000000,1,30.8270000000000,1,8.10900000000000,1,1,1,11.6040000000000,11.0140000000000,1,27.2350000000000,19.0310000000000;1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1.54300000000000;6.34400000000000,1,3.03900000000000,6.47700000000000,1,1.56400000000000,8.45100000000000,5.32500000000000,1,12.4100000000000,1,3.26400000000000,1,1,1,4.67100000000000,4.43400000000000,1,10.9640000000000,7.66100000000000;1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1;1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1;1,1,1,1,1,1,1,1,1,1.22800000000000,1,1,1,1,1,1,1,1,1.08500000000000,1;17.4750000000000,1,8.37100000000000,17.8420000000000,1,29.1300000000000,23.2810000000000,14.6690000000000,1,34.1840000000000,1,8.99200000000000,1,1,1,86.9840000000000,12.2130000000000,3.37700000000000,30.2010000000000,142.651000000000;3.92500000000000,1,1.88000000000000,4.00800000000000,1,1,5.22900000000000,3.29500000000000,1,7.67900000000000,1,2.02000000000000,1,1,1,2.89000000000000,2.74300000000000,1,6.78400000000000,4.74000000000000;2.73000000000000,1,1.30700000000000,2.78700000000000,1,4.55000000000000,3.63700000000000,2.29100000000000,1,5.34000000000000,1,1.40400000000000,1,1,1,13.5890000000000,1.90800000000000,1,4.71800000000000,22.2850000000000;60.8110000000000,1,29.1330000000000,62.0880000000000,1,14.9960000000000,81.0140000000000,51.0450000000000,1,118.955000000000,1,31.2920000000000,1,1,1,44.7800000000000,42.5010000000000,1.73800000000000,105.096000000000,73.4370000000000;18.8680000000000,1,9.03900000000000,19.2640000000000,1,31.4510000000000,25.1360000000000,15.8380000000000,1,36.9080000000000,1,9.70900000000000,1,1,1,93.9160000000000,13.1870000000000,3.64600000000000,32.6080000000000,154.018000000000];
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
p3=zeros(popsize,50);
bimali=zeros(popsize,50);
   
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
                   if (a==4)
                       if (u<s)
                    
                     p(i,u+15)=((alfa(i,a).^u)/(fact(u)))*p0(i,a); 
                       else
                                     
                        p(i,u+15)=((alfa(i,a).^s)/(fact(s)))*(Ro(i,a).^(u-s))*(p0(i,a));
                                                        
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
                if (l==4)
                    ff=ff+(l-s+1)*p(i,l+15);
                    dd=1/((s*mu(i,a))*(1-p(i,4*maxc)));
                end
                 
            end
            wq(a)=dd*ff;
            w(a)=(1/mu(i,a))+wq(a);
            L(a)=mainlanda*(1-p(i,maxc))*w(a);
            Lenght(a)=L(a);
            
        end
       
    [val,~]=sort(Lenght);
     fit1(i)=val(4);
%     temp=max(L(1),L(2));
%     
%     if (temp>L(3))
%         fit1(i)=temp;
%     else
%         fit1(i)=L(3);       
%     end  
         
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
    fit2(z)=pcost(z,1)+pcost(z,2)+pcost(z,3)+pcost(z,4);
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
            if c==4
                
                for ee=1:srr
                p3(x,ee+21)=p3(x,ee+21)+(exp(-Ro3(x,c)))*((Ro3(x,c).^ee)/(fact(ee)));
                bimali(x,ee+21)=bimali(x,ee+21)+(1/(1+ee));
                             
                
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
    fitdelta(fj,4)=delta(fj,4)-deltabar(fj,4);
    
     if fitdelta(fj,1)<0
        fitdelta(fj,1)=0;
    end
    if fitdelta(fj,2)<0
        fitdelta(fj,2)=0;
    end
    if fitdelta(fj,3)<0
        fitdelta(fj,3)=0;
    end
    if fitdelta(fj,4)<0
        fitdelta(fj,4)=0;
    end
    fit3(fj)=fitdelta(fj,1)+fitdelta(fj,2)+fitdelta(fj,3)+fitdelta(fj,4);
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