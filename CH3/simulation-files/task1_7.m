clc;
clear;

% System definition
num = [0 1];       
den = [1 1 -2];    
H = tf(num, den);       

F = tf([0 1], [0 1]);   
k = 14.5;               
sysK = tf([0 k], [0 1]); 

sys = feedback(H * sysK, F);

% Bode plot
figure;
bode(sys);
grid on;
title(['Bode Plot of Closed-Loop System for k = ' num2str(k)]);
figure;
pzmap(sys);
grid on;  
title('Pole-Zero Plot of H(s)');

