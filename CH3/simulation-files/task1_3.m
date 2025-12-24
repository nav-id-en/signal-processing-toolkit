clc;
clear;

num = [0 1];       
den = [1 1 -2];    

H = tf(num, den);
F = tf([0 1], [0 1]);  % Unity feedback

figure;
hold on;
grid on;
axis equal;
title('Pole-Zero Map for varying k');
xlabel('Real Axis');
ylabel('Imaginary Axis');

colors = jet(21);  
legendEntries = {};

k_vals = -10:1:10;
for i = 1:length(k_vals)
    k = k_vals(i);
    sysK = tf([0 k], [0 1]);         
    sys = feedback(H * sysK, F);     
    p = pole(sys);                  
    plot(real(p), imag(p), 'x', 'Color', colors(i,:), 'MarkerSize', 8, 'LineWidth', 1.5);
    legendEntries{end+1} = ['k = ' num2str(k)];
end

legend(legendEntries, 'Location', 'bestoutside');


figure;
rlocus(H);            
grid on;
title('Root Locus of H(s)');

