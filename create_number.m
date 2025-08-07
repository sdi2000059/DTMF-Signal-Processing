function [DTMF_signal] = create_number(tel_number)
fs=8000;
Ts=1/fs;

length_tone = 0.5;
length_pause = 0.1;

n=0:Ts:length_tone; 

if strlength(tel_number) ~= 10   %Check if input has 10 digits
    disp('Error! The number does not have 10 digits!');
    DTMF_signal = -1;
    return;
end

tel_number = char(tel_number); 
DTMF_signal = 0; %Initializing 
for digit = 1:10
    DTMF_freq = MAP(tel_number(digit)); 
    if DTMF_freq(1) == -1 % ignore invalid digit
        disp('Error! Not a valid digit!');
        continue;
    end
    x_curr = cos(2.*pi.*DTMF_freq(1).*n) + cos(2.*pi.*DTMF_freq(2).*n);
    if digit~=10
        x_curr = [x_curr zeros(1,length_pause*fs)]; %add zeros
    end
    DTMF_signal = [DTMF_signal x_curr]; %Add the current digit signal
end
    DTMF_signal(1) = []; 

    X = fft(DTMF_signal);  
    len=round(length(X)/2);
    newX=X(1:len);
    k=0:len-1;              %Αnalog cyclic frequency in Hz
    w=k*(2*pi/length(X));
    W=w/Ts;
    f=W/(2*pi);
    
    t=0:Ts:5.9;
    subplot(211);
    plot(DTMF_signal)
    title('DTMF signal(discrete time)')
    xlabel('Time(sec)')
    ylabel('x[n]');   
    
    subplot(212);
    plot(f,abs(newX))
    title('DTMF signal in the frequency domain')
    xlabel('Digital frequency of x[n] in Hz')
    ylabel('|X(Ω)|')
end

