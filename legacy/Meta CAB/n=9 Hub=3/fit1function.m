 function [sfit1]=fit1function(popu,hub)

s=3;     %Number of Hub
maxc=11;
NC=20;   %Number of customer
popsize=1;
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
Lmax=5;
p=zeros(popsize,s*maxc);


    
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

    if (fit1(i)<0)
        fit1(i)=inf;
    end
end
 sfit1=fit1(i);
 end