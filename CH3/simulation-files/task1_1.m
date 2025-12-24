
clc;
clear;

num = [1];            
den = [1 1 -2];       
H = tf(num, den, -1); 

pzmap(H);
grid on;  
title('Pole-Zero Plot of H(s)');


