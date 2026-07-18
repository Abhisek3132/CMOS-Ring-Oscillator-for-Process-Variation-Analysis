clc;
clear;
close all;

width = [0.5 0.7 1.0 1.2 1.5];

frequency = [15 18 20 22 24];

plot(width, frequency, '-d','LineWidth',2);

xlabel('NMOS Width (um)');
ylabel('Frequency (GHz)');
title('Frequency vs NMOS Width');
grid on;