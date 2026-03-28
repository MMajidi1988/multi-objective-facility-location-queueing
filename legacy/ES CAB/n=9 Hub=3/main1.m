 function [sol]=main1(popu,hub)

s=3;     %Number of Hub
maxc1=19;
maxc2=19;
maxc3=19;
NC=10;   %Number of customer
popsize=10;
pop=popu;
Hub=hub;
landa=[19 17 18 10 12 11 15 14 13 15];
mo=[8 7 9 8 9 10 8 6 9 10];
Cposition=[
24497  24497  7205  24497  7205   57640  24497  7205  30261  24497  
0  10  1448  1448  4344  4344  5792  7240  8688  10136  
];


mu=zeros(popsize,s);

Ro=zeros(popsize,s);
Lenght=zeros(popsize,s);   
ls=zeros(popsize,s);
lb=zeros(popsize,s);
L=zeros(popsize,s);
mainlanda=zeros(popsize,s);

fit1=zeros(popsize,1);

p01=zeros(popsize,maxc1);
p02=zeros(popsize,maxc2);
p03=zeros(popsize,maxc3);

p1=zeros(popsize,maxc1);
p2=zeros(popsize,maxc2);
p3=zeros(popsize,maxc3);


p013=zeros(popsize,maxc1);
p023=zeros(popsize,maxc2);
p033=zeros(popsize,maxc3);

p13=zeros(popsize,maxc1);
p23=zeros(popsize,maxc2);
p33=zeros(popsize,maxc3);

pcost=zeros(popsize,s);
beta=0.2;
gama=1;
A=1.01;
mm=zeros(popsize,s);
fit2=zeros(popsize,1);
temp1=zeros(popsize,1);

mu3=zeros(popsize,s);
Ro3=zeros(popsize,s);
landabar=zeros(popsize,s);
landazegon=zeros(popsize,s);
fit3=zeros(popsize,1);
temp3=zeros(popsize,1);
w1=0.3;
w2=0.4;
w3=0.3;
T1=15.0358;
T2=2.352594357869385e+21 ;
T3=7.0654;
D1manfi=zeros(popsize,1);
D2manfi=zeros(popsize,1);
D3manfi=zeros(popsize,1);
D1mosbat=zeros(popsize,1);
D2mosbat=zeros(popsize,1);
D3mosbat=zeros(popsize,1);
finalfit=zeros(popsize,1);



    
for i=1:popsize
          
        for a=1:s
            b=find(pop(i,:)==Hub(i,a));       
            mainlanda(i,a)=sum(landa(b));
            mu(i,a)=mo(Hub(i,a));

            Ro(i,a)=mainlanda(i,a)/(mu(i,a));
              
            
            
                   if (a==1)
                       for u=1:maxc1
                       if  Ro(i,a)==1
                         p01(i,u)=1/(maxc1-1);
                         p1(i,u)=1/(maxc1-1);
                        
                       else
                                     
                        p01(i,u)=((1-Ro(i,a))/(1-(Ro(i,a)).^(maxc1+1)));
                        p1(i,u)=((1-Ro(i,a))*((Ro(i,a).^u))/(1-(Ro(i,a)).^(maxc1+1)));                                
                      end
                       end
                   end
            
                   if (a==2)
                    for u=1:maxc2
                       if  Ro(i,a)==1
                         p02(i,u)=1/(maxc2-1);
                         p2(i,u)=1/(maxc2-1);
                        
                       else
                                     
                        p02(i,u)=((1-Ro(i,a))/(1-(Ro(i,a)).^(maxc2+1)));
                        p2(i,u)=((1-Ro(i,a))*((Ro(i,a).^u))/(1-(Ro(i,a)).^(maxc2+1)));                                
                      end
                  
                    end
                    end
           
                   if (a==3)
                        for u=1:maxc3
                      if  Ro(i,a)==1
                         p03(i,u)=1/(maxc3-1);
                         p3(i,u)=1/(maxc3-1);
                        
                       else
                                     
                        p03(i,u)=((1-Ro(i,a))/(1-(Ro(i,a)).^(maxc3+1)));
                        p3(i,u)=((1-Ro(i,a))*((Ro(i,a).^u))/(1-(Ro(i,a)).^(maxc3+1)));                                
                      end
                       end
                
                   end
                   if (a==4)
                        for u=1:maxc4
                      if  Ro(i,a)==1
                         p04(i,u)=1/(maxc4-1);
                         p4(i,u)=1/(maxc4-1);
                        
                       else
                                     
                        p04(i,u)=((1-Ro(i,a))/(1-(Ro(i,a)).^(maxc4+1)));
                        p4(i,u)=((1-Ro(i,a))*((Ro(i,a).^u))/(1-(Ro(i,a)).^(maxc4+1)));                                
                      end
                       end
                
                   end
            
               
                                  
            ff=0;
            
                if (a==1)
                    for l=1:maxc1
                    ff=ff+(l*p1(i,l));
                    dd=1-p01(i,1);
                    ls(i,a)=ff;
                    lb(i,a)=dd;
                    end
                end
            
                if (a==2)
                    for l=1:maxc2
                    ff=ff+(l*p2(i,l));
                    dd=1-p02(i,l);
                   ls(i,a)=ff;
                   lb(i,a)=dd;
                    end
                end
            
                if (a==3)
                    for l=1:maxc3
                    ff=ff+l*(p3(i,l));
                    dd=1-p03(i,l);
                    ls(i,a)=ff;
                    lb(i,a)=dd;
                    end
                end
                if (a==4)
                    for l=1:maxc4
                    ff=ff+l*(p4(i,l));
                    dd=1-p04(i,l);
                    ls(i,a)=ff;
                    lb(i,a)=dd;
                    end
                end
             L(i,1)=ls(i,1)-lb(i,1);
            L(i,2)=ls(i,2)-lb(i,2);
            L(i,3)=ls(i,3)-lb(i,3);
           
            Lenght(i,a)=L(i,a);    
            end
                  
            

[val,~]=max(Lenght(i,:));
     fit1(i)=val;
 
         
     
        end
       
    
     
         
    


for z=1:popsize
    for y=1:s
        v=find(pop(z,:)==Hub(z,y));
        sv=size(v,2);
        for q=1:sv
             mm(z,y)=mm(z,y)+(norm(Cposition(:,v(q))-Cposition(:,Hub(z,y)),2));
             
            pcost(z,y)=mm(z,y)*gama*(A^((beta)*mm(z,y)));
        end
    end
    fit2(z)=(pcost(z,1)+pcost(z,2)+pcost(z,3))/1000;

    
end

for x=1:popsize
    for c=1:s
           rr=find(pop(x,:)==Hub(x,c));       

         
           mainlanda3=sum(landa(rr));
            mu3(x,c)=mo(Hub(x,c));            
            Ro3(x,c)=mainlanda3/(mu3(x,c));
            srr=size(rr,2);
            
            
           
           
                   if (c==1)
                        for u=1:maxc1
                       if  Ro3(x,c)==1
                         p013(x,u)=1/(maxc1-1);
                         p13(x,u)=1/(maxc1-1);
                        
                       else
                                     
                        p013(x,u)=((1-Ro3(x,c))/(1-(Ro3(x,c)).^(maxc1+1)));
                        p13(x,u)=((1-Ro3(x,c))*((Ro3(x,c).^u))/(1-(Ro3(x,c)).^(maxc1+1)));                                
                       end
                       landabar(x,c)= mainlanda3*(1-p13(x,maxc1));
                       landazegon(x,c)= mainlanda3*p13(x,maxc1);
                      
                        end
                  end
            
                   if (c==2)
                       for u=1:maxc2
                    
                       if  Ro3(x,c)==1
                         p023(x,u)=1/(maxc2-1);
                         p23(x,u)=1/(maxc2-1);
                        
                       else
                                     
                        p023(x,u)=((1-Ro3(x,c))/(1-(Ro3(x,c)).^(maxc2+1)));
                        p23(x,u)=((1-Ro3(x,c))*((Ro3(x,c).^u))/(1-(Ro3(x,c)).^(maxc2+1)));                                
                       end
                       landabar(x,c)= mainlanda3*(1-p23(x,maxc2));
                       landazegon(x,c)= mainlanda3*p23(x,maxc2);
                       end
                  end
            
                   if (c==3)
                       for u=1:maxc3
                      if  Ro3(x,c)==1
                         p033(x,u)=1/(maxc3-1);
                         p33(x,u)=1/(maxc3-1);
                        
                       else
                                     
                        p033(x,u)=((1-Ro3(x,c))/(1-(Ro3(x,c)).^(maxc3+1)));
                        p33(x,u)=((1-Ro3(x,c))*((Ro3(x,c).^u))/(1-(Ro3(x,c)).^(maxc3+1)));                                
                      end
                       landabar(x,c)= mainlanda3*(1-p33(x,maxc3));
                       landazegon(x,c)= mainlanda3*p33(x,maxc3);
                       end
                
                   end
                  if (c==4)
                        for u=1:maxc4
                       if  Ro3(x,c)==1
                         p043(x,u)=1/(maxc4-1);
                         p43(x,u)=1/(maxc4-1);
                        
                       else
                                     
                        p043(x,u)=((1-Ro3(x,c))/(1-(Ro3(x,c)).^(maxc4+1)));
                        p43(x,u)=((1-Ro3(x,c))*((Ro3(x,c).^u))/(1-(Ro3(x,c)).^(maxc4+1)));                                
                       end
                       landabar(x,c)= mainlanda3*(1-p43(x,maxc4));
                       landazegon(x,c)= mainlanda3*p43(x,maxc4);
                      
                        end
                  end
            
            
    end
   for fj=1:popsize
  
    fit3(fj)=landazegon(fj,1)+landazegon(fj,2)+landazegon(fj,3);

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
   
end

sol=finalfit;
 end