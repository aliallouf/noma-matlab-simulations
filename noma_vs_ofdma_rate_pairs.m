% NOMA vs OFDMA - achievable rate pairs (Figure 5), 2-user downlink
% File: noma_vs_ofdma_rate_pairs.m
% Source: Kizilirmak, "Non-Orthogonal Multiple Access (NOMA) for 5G Networks", InTech 2016
clear all;
clc;

%%% NOMA parameters
P = 1;      % normalised total power
G1 = 10;    % normalised channel gain / noise, user 1 (10 dB)
G2 = 10;    % user 2 (10 dB)
count = 1;
for alpha = 0:0.01:1 %power splitting factor
    P1 = P*alpha;
    P2 = P - P1;
    R1(count) = log2(1 + P1*G1);               % user 1 (decodes after cancelling user 2... see notes)
    R2(count) = log2(1 + P2*G2/(P1*G2 + 1));   % user 2 sees P1 as interference
    count = count + 1;
end
hold on;
plot (R1,R2,'r');
grid on;

count = 1;
for alpha = 0:0.01:1 %bandwidth splitting factor
    P1 = P/2;
    P2 = P/2;
    R1(count) = alpha*log2(1 + P1*G1/alpha);
    R2(count) = (1-alpha)*log2(1 + P2*G2/(1-alpha));
    count = count + 1;
end
hold on;
plot(R1,R2,'k');
xlabel('Rate of user 1 (bps/Hz)');
ylabel('Rate of user 2 (bps/Hz)');
grid on;
box on;
legend('NOMA','OFDMA')
