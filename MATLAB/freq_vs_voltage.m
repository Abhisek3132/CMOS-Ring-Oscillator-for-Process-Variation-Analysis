clc;
clear;
close all;

voltage = [1.0 1.5 2.0 2.5];

frequency = [8 12 16 20 ];

plot(voltage, frequency, '-s','LineWidth',2);

xlabel('Supply Voltage (V)');
ylabel('Frequency (GHz)');
title('Frequency vs Supply Voltage');
grid on;