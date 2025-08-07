function [zeros_counter] = count_zeros(DTMF_signal)
fsam = 8000;
zeros_counter = 0;

f = 880;   %frequency for the highpass filter
wc1 = 2*pi*f/fsam; %keep only 941 Hz
N=400;				
[hd_high,n_high]=ideal_hpass(wc1,N);
w_bl=(blackman(N))';
h_high=hd_high.*w_bl;


f = 1000;   %frequency for the lowpass filter
wc2 = 2*pi*f/fsam; %Keep only 1336 Hz
N=900;				
[hd_low,n_low]=ideal_lp(wc2,N);
w_bl=(blackman(N))';
h_low=hd_low.*w_bl;

subplot(211);
stem(n_high,hd_high)
title('Highpass Filter keeping the 941 Hz frequency only')
subplot(212);
stem(n_low,hd_low)
title('Lowpass Filter with cutoff frequency 1300 Hz')

     
for digit=1:10
     start = (digit-1)*4800 +1; %8000*0.6 = 4800
     stop = digit*4800;      %8000*0.6
     if digit == 10
        currier = DTMF_signal(start:end); %because it doesn't have pause 0.1
     else
        currier = DTMF_signal(start:stop);
     end
     
     y1=filter(h_high,1,currier); %Applying the lowpass filter
     y2=filter(h_low,1,y1);  %Applying the highpass filter
          
    Y2 = fft(y2);   

    [MAX]= max(abs(Y2)); disp(MAX);


     if (MAX > 0) 
         zeros_counter = zeros_counter + 1; 
     end
 end
end

