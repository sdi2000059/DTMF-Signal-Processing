function [hd,n]=ideal_hpass(wc,N)
    a=(N-1)/2;
    m=[0:1:(N-1)];
    n=m-a+eps;
    hd=sin(n-N/2)./(n-N/2) - sin(wc*(n-N))./(pi*(n-N)); 
end

