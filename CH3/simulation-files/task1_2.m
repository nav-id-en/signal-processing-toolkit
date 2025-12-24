
clc;
clear;
num = [1];            
den = [1 1 -2];       
H = tf(num, den, -1); 
F = tf([1], [1]);
sys = feedback(H, F);
pzmap(sys);
grid on;  
title('Pole-Zero Plot of H(s)');
hold on;
theta = linspace(0, 2*pi, 500);
plot(cos(theta), sin(theta), 'k--'); 

