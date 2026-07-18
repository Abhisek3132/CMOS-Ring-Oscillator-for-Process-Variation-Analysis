clc;
clear;
close all;

N = 5;   % Number of inverter stages

tp = [5 10 15 20 25 30 35 40 45 50]*1e-9;

f = 1 ./ (2 * N * tp);

plot(tp*1e9, f/1e6, '-o','LineWidth',2);

xlabel('Propagation Delay (ns)');
ylabel('Frequency (GHz)');
title('Frequency vs Propagation Delay');
grid on;