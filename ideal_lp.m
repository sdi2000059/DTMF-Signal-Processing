function [hd,n] = ideal_lp(wc,N)
    a = (N-1)./2;
    M = [0 : 1 : N-1];
    n = M - a + eps;
    hd = sin(wc.*n)./(pi.*n);
end

