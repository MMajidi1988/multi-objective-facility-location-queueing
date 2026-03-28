%  function [sol]=main1(popu,hub)
s=3;     %Number of Hub
maxc=5;
NC=10;   %Number of customer
popsize=10;
pop=[1,9,1,10,1,10,1,1,9,10;1,2,1,4,1,1,1,1,2,4;4,4,7,4,8,7,7,8,4,4;2,2,7,2,8,7,7,8,2,2;1,1,6,6,8,6,6,8,1,6;9,9,6,9,8,6,6,8,9,9;9,2,9,10,9,9,9,9,9,10;1,1,1,4,9,1,1,1,9,4;1,10,1,4,1,1,1,1,1,10;1,2,1,4,1,1,1,1,1,2];
Hub=[1,9,10;1,2,4;4,7,8;2,7,8;1,6,8;6,8,9;2,10,9;1,9,4;4,10,1;1,2,4];
landa=[2 2.5 4 3 1 4 5 6 8 10];
mo=[9 7.5 6.5 10 9 8 5.5 8 13 15];
Cposition=[
81  90  12  91  63   52  27  54  95  96  
95  74  50  47  90  60  61  85  80  57  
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
mm=zeros(popsize,s);
fit2=zeros(popsize,1);
temp1=zeros(popsize,1);
Hubdemand=[2.2 4 3.5 1.8 2.9 2.4 1.9 3.7 2.8 1.4];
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
T1=0;
T2=0;
T3=0;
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
                    dd=1/((s*mu(i,a))*(1-p(maxc)));
                end
                if (l==2)
                    ff=ff+(l-s+1)*p(i,l+5);
                    dd=1/((s*mu(i,a))*(1-p(2*maxc)));
                end
                if (l==3)
                    ff=ff+(l-s+1)*p(i,l+10);
                    dd=1/((s*mu(i,a))*(1-p(3*maxc)));
                end
             
                 
            end
            wq(a)=dd*ff;
            w(a)=(1/mu(i,a))+wq(a);
            L(a)=mainlanda*(1-p(maxc))*w(a);
        end
       
    
    temp=min(L(1),L(2));
    
    if (temp<L(3))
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
             
            pcost(z,y)=gama*exp(beta)*mm(z,y);
        end
    end
    qq=find(pcost(z,:)==0);
    sqq=size(qq,2);
    if (sqq==0)
        temp1(z)=min(pcost(z,1),pcost(z,2)); 
   if (temp1(z)<pcost(z,3))
       fit2(z)=temp1(z);
   else
       fit2(z)=pcost(z,3);
   end
    end
    if (sqq==1)
    if(qq==1)
         fit2(z)= min(pcost(z,2),pcost(z,3));
    end
    if(qq==2)
         fit2(z)= min(pcost(z,1),pcost(z,3));
    end
    if(qq==3)
         fit2(z)= min(pcost(z,1),pcost(z,2));
    end
        
    end
    if(sqq==2)
        temp1(z)=max(pcost(z,1),pcost(z,2));
        if (temp1(z)>pcost(z,3))
            fit2(z)=temp1(z);
        else
            fit2(z)=pcost(z,3);
        end
        
    end
    
    

       
           
end

for x=1:popsize
    for c=1:s
           rr=find(pop(x,:)==Hub(x,c));       

%            totalHD=sum(Hubdemand(rr));
           mainlanda3=sum(landa(rr));
            mu3(x,c)=mo(Hub(x,c));            
            Ro3(x,c)=mainlanda3/(mu3(x,c));
            srr=size(rr,2);
%             delta(x,c)=totalHD;
            if c==1
                for ee=1:srr
                p3(x,ee)=p3(x,ee)+(exp(-Ro3(x,c)))*((Ro3(x,c).^ee)/(fact(ee)));
                bimali(x,ee)=bimali(x,ee)+(1/(1+ee));
                             
                
                end
                btotal=sum(bimali(x,:));
                ptotal=sum(p3(x,:));
                deltabar(x,c)=delta(x,c)*(btotal)*( ptotal); 
                delta(x,c)=Hubdemand(Hub(x,c));
            end
            if c==2
                for ee=1:srr
                p3(x,ee+7)=p3(x,ee+7)+(exp(-Ro3(x,c)))*((Ro3(x,c).^ee)/(fact(ee)));
                bimali(x,ee+7)=bimali(x,ee+7)+(1/(1+ee));
                
                               
                
                end
                btotal=sum(bimali(x,:));
                ptotal=sum(p3(x,:));
                deltabar(x,c)=delta(x,c)*(btotal)*( ptotal);
                delta(x,c)=Hubdemand(Hub(x,c));
            end
            if c==3
                
                for ee=1:srr
                p3(x,ee+14)=p3(x,ee+14)+(exp(-Ro3(x,c)))*((Ro3(x,c).^ee)/(fact(ee)));
                bimali(x,ee+14)=bimali(x,ee+14)+(1/(1+ee));
                             
                
                end
                btotal=sum(bimali(x,:));
                ptotal=sum(p3(x,:));
                deltabar(x,c)=delta(x,c)*(btotal)*( ptotal);
                delta(x,c)=Hubdemand(Hub(x,c));
            end
            
            
    end
   
end
for fj=1:popsize
    fitdelta(fj,1)=delta(fj,1)-deltabar(fj,1);
    fitdelta(fj,2)=delta(fj,2)-deltabar(fj,2);
    fitdelta(fj,3)=delta(fj,3)-deltabar(fj,3);
   temp3(fj)=min(fitdelta(fj,1),fitdelta(fj,2));
   if (temp3(fj)<fitdelta(fj,3))
       fit3(fj)=temp3(fj);
   else
       fit3(fj)=fitdelta(fj,3);
   end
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
    sol=finalfit;
    [value,index]=sort(finalfit);
end
