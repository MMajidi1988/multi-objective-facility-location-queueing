 clc
clear
close all
format shortG


s=3;     %Number of Hub
NC=10;   %Number of customer
popsize=120;
popsize1=262440;

pop1=zeros(popsize1,NC);


newH=zeros(popsize,s);

tic
    i=1;
    for a=1:NC-2
        for b=a+1:NC-1
            for c=b+1:NC
               newH(i,:)=[a,b,c]; 
               i=i+1;
            end
        end
    end
 eb=zeros(popsize1,NC-s);
 eh=zeros(popsize1,s);
    ii=0;
    ca=0;
    for uu=1:120 
        ii=ii+1;
        
        for uq=1:2187
            ca=ca+1;            
               for d=1:NC
                   for k=1:s
                        if(newH(ii,k)==d)                    
                            pop1(ca,d)=newH(ii,k);
                          
                        else 
                          
                        end
                   end
               end 
                 eb(ca,:)=find(pop1(ca,:)==0);           
                 eh(ca,:)=find(pop1(ca,:)~=0);
        end
    end
 m=1;
   for v=1:120
    fh=newH(v,:);
    for w=fh(1):fh(3)
        for x=fh(1):fh(3)
            for y=fh(1):fh(3)
                for z=fh(1):fh(3)
                     for t=fh(1):fh(3)
                          for o=fh(1):fh(3)
                                for p=fh(1):fh(3)
                              
                    if v==1
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                    end
                    if v==2
                        rc1=fh(3)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                              if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                        end
                        if v==3
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                    end
                    if v==4
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                    end
                    if v==5
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==6
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                      if v==7
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                        rc6=fh(3)-6;
                            if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                              if p~=rc1
                                                                              if p~=rc2
                                                                             if p~=rc3
                                                                             if p~=rc4
                                                                             if p~=rc5
                                                                              if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                      end
                       if v==8
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                        rc6=fh(3)-6;
                        rc7=fh(3)-7;
                           if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                       end
                       if v==9
                        rc1=fh(2)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                             if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                         
                       if v==10
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                       end
                     if v==11
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                       if p~=rc1
                                                                      if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                     end
                     if v==12
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                         if p~=rc2
                                                            if p~=rc3
                                                           if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                    if v==13
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(2)-1;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                            if p~=rc3
                                                                               if p~=rc4
                                                                               if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==14
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                        rc6=fh(2)-1;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                              if p~=rc1
                                                                              if p~=rc2
                                                                             if p~=rc3
                                                                             if p~=rc4
                                                                             if p~=rc5
                                                                              if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                    end
                      if v==15
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                        rc6=fh(3)-6;
                        rc7=fh(2)-1;
                           if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                       end
                   
                       if v==16
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                       end
                       if v==17
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                    end
                    if v==18
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                     if v==19
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                        rc5=fh(2)-2;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                   if v==20
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(2)-1;
                        rc6=fh(2)-2;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                   end
                        if v==21
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                        rc6=fh(2)-1;
                        rc7=fh(2)-2;
                           if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                       end
                    if v==22
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                    end
                     if v==23
                          rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                   if v==24
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                        rc5=fh(2)-3;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==25
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                        rc5=fh(2)-2;
                        rc6=fh(2)-3;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                    end
                        if v==26
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(2)-1;
                        rc6=fh(2)-2;
                        rc7=fh(2)-3;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                       end
                    if v==27
                          rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==28
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                        rc5=fh(2)-4;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==29
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                        rc5=fh(2)-3;
                        rc6=fh(2)-4;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                    end
                        if v==30
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                        rc5=fh(2)-2;
                        rc6=fh(2)-3;
                        rc7=fh(2)-4;
                           if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                       end
                    if v==31
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                        rc5=fh(2)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==32
                          rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                        rc5=fh(2)-4;
                        rc6=fh(2)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                    end
                        if v==33
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                        rc5=fh(2)-3;
                        rc6=fh(2)-4;
                        rc7=fh(2)-5;
                           if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                        end
                       if v==34
                          rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                        rc5=fh(2)-5;
                        rc6=fh(2)-6;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                       end
                         if v==35
                         rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                        rc5=fh(2)-4;
                        rc6=fh(2)-5;
                        rc7=fh(2)-6;
                           if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                         end
                       if v==36
                         rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                        rc5=fh(2)-5;
                        rc6=fh(2)-6;
                        rc7=fh(2)-7;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if w~=rc7
                                                      if x~=rc1
                                                          if x~=rc2
                                                           if x~=rc3
                                                             if x~=rc4
                                                              if x~=rc5
                                                            if x~=rc6
                                                             if x~=rc7
                                                              if y~=rc1
                                                             if y~=rc2
                                                             if y~=rc3
                                                              if y~=rc4
                                                              if y~=rc5
                                                            if y~=rc6
                                                              if y~=rc7
                                                                  if z~=rc1
                                                                if z~=rc2
                                                                  if z~=rc3
                                                                  if z~=rc4
                                                                   if z~=rc5
                                                                   if z~=rc6
                                                                   if z~=rc7
                                                                      if t~=rc1
                                                                       if t~=rc2
                                                                         if t~=rc3
                                                                        if t~=rc4
                                                                        if t~=rc5
                                                                           if t~=rc6
                                                                            if t~=rc7
                                                                         if o~=rc1
                                                            if o~=rc2
                                                            if o~=rc3
                                                           if o~=rc4
                                                           if o~=rc5
                                                          if o~=rc6
                                                          if o~=rc7
                                                              if p~=rc1
                                                              if p~=rc2
                                                             if p~=rc3
                                                            if p~=rc4
                                                           if p~=rc5
                                                            if p~=rc6
                                                                   if p~=rc7
                                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                         m=m+1;
                                                                 
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                       end
                       if v==37
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                       end
                       if v==38
                        rc1=fh(3)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                              if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                        if v==39
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                        end
                    if v==40
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                    end
                    if v==41
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==42
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==43
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                        rc6=fh(3)-6;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                      end
                     if v==44
                        rc1=fh(2)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                             if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                        if v==45
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                        end 
                       if v==46
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                       if p~=rc1
                                                                      if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                     if v==47
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                         if p~=rc2
                                                            if p~=rc3
                                                           if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                      if v==48
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(2)-1;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                            if p~=rc3
                                                                               if p~=rc4
                                                                               if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                      end
                      if v==49
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                        rc6=fh(2)-1;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                      end
                    if v==50
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                    end
                       if v==51
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                    if v==52
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==53
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                        rc5=fh(2)-2;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==54
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(2)-1;
                        rc6=fh(2)-2;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                      end
                     if v==55
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                     end
                     if v==56
                          rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                          if v==57
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                        rc5=fh(2)-3;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                          end
                           if v==58
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                        rc5=fh(2)-2;
                        rc6=fh(2)-3;
                           if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                      end
                     if v==59
                          rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                     if v==60
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                        rc5=fh(2)-4;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                     else
                     end
                      if v==61
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                        rc5=fh(2)-3;
                        rc6=fh(2)-4;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                      end
                     if v==62
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                        rc5=fh(2)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                    if v==63
                          rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                        rc5=fh(2)-4;
                        rc6=fh(2)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                    end
                       if v==64
                          rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                        rc5=fh(2)-5;
                        rc6=fh(2)-6;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if w~=rc6
                                                  if x~=rc1
                                                      if x~=rc2
                                                          if x~=rc3
                                                           if x~=rc4
                                                             if x~=rc5
                                                              if x~=rc6
                                                            if y~=rc1
                                                             if y~=rc2
                                                              if y~=rc3
                                                             if y~=rc4
                                                             if y~=rc5
                                                              if y~=rc6
                                                              if z~=rc1
                                                            if z~=rc2
                                                              if z~=rc3
                                                                  if z~=rc4
                                                                if z~=rc5
                                                                  if z~=rc6
                                                                  if t~=rc1
                                                                   if t~=rc2
                                                                   if t~=rc3
                                                                   if t~=rc4
                                                                      if t~=rc5
                                                                       if t~=rc6
                                                                         if o~=rc1
                                                                        if o~=rc2
                                                                        if o~=rc3
                                                                           if o~=rc4
                                                                            if o~=rc5
                                                                         if o~=rc6
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                                if p~=rc3
                                                                               if p~=rc4
                                                                              if p~=rc5
                                                                                if p~=rc6
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                      else
                          
                      end
                     if v==65
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                     end
                     if v==66
                        rc1=fh(3)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                              if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                     end
                        if v==67
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                        end
                        if v==68
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                    end
                    if v==69
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==70
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(3)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                     if v==71
                        rc1=fh(2)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                             if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                       if v==72
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                       end  
                       if v==73
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                       if p~=rc1
                                                                      if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                     if v==74
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                         if p~=rc2
                                                            if p~=rc3
                                                           if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                      if v==75
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                        rc5=fh(2)-1;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                               if p~=rc1
                                                                               if p~=rc2
                                                                            if p~=rc3
                                                                               if p~=rc4
                                                                               if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                      end
                     if v==76
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                     end
                       if v==77
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                    if v==78
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                    if v==79
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                        rc5=fh(2)-2;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                     if v==80
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                     end
                     if v==81
                          rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                          if v==82
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                        rc5=fh(2)-3;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                          end
                     if v==83
                          rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                     if v==84
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                        rc5=fh(2)-4;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                     if v==85
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                        rc5=fh(2)-5;
                          if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if w~=rc5
                                              if x~=rc1
                                                  if x~=rc2
                                                      if x~=rc3
                                                          if x~=rc4
                                                           if x~=rc5
                                                             if y~=rc1
                                                              if y~=rc2
                                                            if y~=rc3
                                                             if y~=rc4
                                                              if y~=rc5
                                                             if z~=rc1
                                                             if z~=rc2
                                                              if z~=rc3
                                                              if z~=rc4
                                                            if z~=rc5
                                                              if t~=rc1
                                                                  if t~=rc2
                                                                if t~=rc3
                                                                  if t~=rc4
                                                                  if t~=rc5
                                                                   if o~=rc1
                                                                   if o~=rc2
                                                                   if o~=rc3
                                                                      if o~=rc4
                                                                          if o~=rc5
                                                                             if p~=rc1
                                                                            if p~=rc2
                                                                              if p~=rc3
                                                                           if p~=rc4
                                                                             if p~=rc5
                                                           fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                     if v==86
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                     end
                     if v==87
                        rc1=fh(3)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                              if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                     end
                        if v==88
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                        end
                    if v==89
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                    end
                    if v==90
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(3)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                      if v==91
                        rc1=fh(2)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                             if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                        if v==92
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                        end 
                       if v==93
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                       if p~=rc1
                                                                      if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                     if v==94
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                        rc4=fh(2)-1;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                         if p~=rc2
                                                            if p~=rc3
                                                           if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                     if v==95
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                     end
                       if v==96
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                    if v==97
                          rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                        rc4=fh(2)-2;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                     if v==98
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                     end
                     if v==99
                          rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                        rc4=fh(2)-3;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                     end
                     if v==100
                          rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                        rc4=fh(2)-4;
                         if w~=rc1
                                              if w~=rc2
                                                  if w~=rc3
                                                      if w~=rc4
                                                          if x~=rc1
                                              if x~=rc2
                                                  if x~=rc3
                                                      if x~=rc4
                                                          if y~=rc1
                                                        if y~=rc2
                                                          if y~=rc3
                                                          if y~=rc4
                                                          if z~=rc1
                                                           if z~=rc2
                                                          if z~=rc3
                                                          if z~=rc4
                                                           if t~=rc1
                                                          if t~=rc2
                                                           if t~=rc3
                                                          if t~=rc4
                                                          if o~=rc1
                                                           if o~=rc2
                                                           if o~=rc3
                                                          if o~=rc4
                                                            if p~=rc1
                                                            if p~=rc2
                                                            if p~=rc3
                                                            if p~=rc4
                                                         fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end
                                          else
                                          end
                    else
                    end
                     if v==101
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                     end
                     if v==102
                        rc1=fh(3)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                              if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                     end
                        if v==103
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                        end
                    if v==104
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(3)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                    end
                     if v==105
                        rc1=fh(2)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                             if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                        if v==106
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                        end 
                       if v==107
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                        rc3=fh(2)-1;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                       if p~=rc1
                                                                      if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                     if v==108
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                     end
                       if v==109
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                        rc3=fh(2)-2;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                       end
                     if v==110
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                        rc3=fh(2)-3;
                         if w~=rc1
                                                  if w~=rc2
                                                      if w~=rc3
                                                          if x~=rc1
                                                              if x~=rc2
                                                                  if x~=rc3
                                                                      if y~=rc1
                                                                      if y~=rc2
                                                                     if y~=rc3
                                                                     if z~=rc1
                                                                     if z~=rc2
                                                                     if z~=rc3
                                                                     if t~=rc1
                                                                     if t~=rc2
                                                                     if t~=rc3
                                                                     if o~=rc1
                                                                      if o~=rc2
                                                                     if o~=rc3
                                                                         if p~=rc1
                                                                        if p~=rc2
                                                                       if p~=rc3
                                                                      fcell(m,:)=[w,x,y,z,t,o,p];
                                                                      m=m+1;
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                                  else
                                                                  end
                                                              else
                                                              end
                                                          else
                                                          end
                                                      else
                                                      end
                                                  else
                                                  end
                                              else
                                              end 
                    else
                     end
                     if v==111
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                     end
                     if v==112
                        rc1=fh(3)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                              if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                     end
                     if v==113
                        rc1=fh(3)-1;
                        rc2=fh(3)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                    end
                         if v==114
                        rc1=fh(2)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                             if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                      if v==115
                        rc1=fh(3)-1;
                        rc2=fh(2)-1;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                 if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                      end 
                       if v==116
                        rc1=fh(2)-1;
                        rc2=fh(2)-2;
                          if w~=rc1
                                  if w~=rc2
                                             if x~=rc1
                                               if x~=rc2
                                                 if y~=rc1
                                                 if y~=rc2
                                               if z~=rc1
                                                if z~=rc2
                                                if t~=rc1
                                                 if t~=rc2
                                                if o~=rc1
                                               if o~=rc2
                                                 if p~=rc1
                                                if p~=rc2
                                                 fcell(m,:)=[w,x,y,z,t,o,p];
                                                    m=m+1;
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                               else
                                               end
                                             else
                                           end
                                         else
                                         end
                                     else
                                     end
                    else
                       end
                     if v==117
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                     end
                    if v==118
                        rc1=fh(3)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                              if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                    end
                          if v==119
                        rc1=fh(2)-1;
                          if w~=rc1
                                 if x~=rc1
                                      if y~=rc1
                                         if z~=rc1
                                          if t~=rc1
                                          if o~=rc1
                                             if p~=rc1
                                    fcell(m,:)=[w,x,y,z,t,o,p];
                                     m=m+1;
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                                else
                                end
                           else
                         end
                    else
                       end
                     if v==120
                         fcell(m,:)=[w,x,y,z,t,o,p];
                           m=m+1;
                    else
                    end
                                end
                          end
                     end
                end
            end
        end
    end
   end
nhub=zeros(popsize1,s);
for i=1:popsize1
    e=1;
    u=1;
    for h=1:NC
        
              if pop1(i,h)==0            
              pop1(i,h)=fcell(i,e);
              e=e+1;
              
            
              else
              if pop1(i,h)==h
                  nhub(i,u)=h;
                  u=u+1;
              else
              end
            
            
              end
        
    end
      
  
end                     
[finalfit,fit1,fit2,fit3,D1,D2,D3] =main2(pop1,nhub);
[value,index]=sort(finalfit,'descend');
Fit1=fit1(index(1));
Fit2=fit2(index(1));
Fit3=fit3(index(1));
Dd1=D1(index(1));
Dd2=D2(index(1));
Dd3=D3(index(1));
Bestpop=zeros(1,NC);
Bestpop=pop1(index,:);
Fitness=value(1);
                  
 

 disp([' Bestpop = ' num2str(Bestpop(1,:)) ...
         '   Fit1 = ' num2str(fit1(index(1))) ...
        '    Fit2 = ' num2str(fit2(index(1)))...
        '    Fit3 = ' num2str(fit3(index(1)))...
        '   D1 = ' num2str(D1(index(1))) ...
        '    D2 = ' num2str(D2(index(1))) ...
        '    D3 = ' num2str(D3(index(1))) ...
        '    Fitness = ' num2str(Fitness())])

toc                                           
                                          
                                             
                           




 
   
  
   

   




