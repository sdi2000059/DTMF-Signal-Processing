function [DTMF_freq] = MAP(digit)
switch digit
    case "1"
        DTMF_freq = [697 1209];
    case "2"
        DTMF_freq = [697 1336];
    case "3"
        DTMF_freq = [697 1477];
    case "A"
        DTMF_freq = [697 1633];
    case "4"
        DTMF_freq = [770 1209];
    case "5"
        DTMF_freq = [770 1336];
    case "6"
        DTMF_freq = [770 1477];
    case "B"
        DTMF_freq = [770 1633];
    case "7"
        DTMF_freq = [852 1209];
    case "8"
        DTMF_freq = [852 1336];
    case "9"
        DTMF_freq = [852 1477];
    case "C"
        DTMF_freq = [852 1633];
    case "*"
        DTMF_freq = [941 1209];
    case "0"
        DTMF_freq = [941 1336];
    case "#"
        DTMF_freq = [941 1477];
    case "D"
        DTMF_freq = [941 1633];
    otherwise
        DTMF_freq = [-1 -1];
       
end

