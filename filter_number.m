function [filtered_signal] = filter_number(s)
    figure();
    fsam = 8000;
    Ts=1./fsam;
    
    wc = 2*pi*800/fsam; %Lower than 852 Hz 
    N=120;				
    lp=ideal_lp(wc,N); %lowpass filter
    w_bl=(blackman(N))';
    h_low=lp.*w_bl;
    %filtered_signal=filter(h_low,1,s);

    wc = 2*pi*1200/fsam; %keep higher than 1209 Hz 
    N=1500;				
    hp=ideal_hpass(wc,N); %highpass filter
    w_bl=(blackman(N))';
    h_high=hp.*w_bl;
    
     y1=filter(h_high,1,s); %Applying the lowpass filter
     y2=filter(h_low,1,y1);  %Applying the highpass filter
          
    Y2 = fft(y2);   

    len=round(length(Y2)/2);
    newFsignal=Y2(1:len);
    k=0:len-1;             
    w=k*(2*pi/length(Y2));
    W=w/Ts;
    f=W/(2*pi);
    
    plot(f,abs(newFsignal))
    title('The filtered signal in the frequency domain')
    xlabel('Digital frequency of x[n] in Hz')
    ylabel('|X(Ω)|')
end

