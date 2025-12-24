numH = [1 2 0 1];      
denH = [1 -0.5 0.25 0]; 
Hz = tf(numH, denH, -1); 

n = 0:100;

x = (5 + 3*cos(0.2*pi*n) + 4*sin(0.6*pi*n)) .* (n >= 0); % u[n] = (n >= 0)

y = filter(numH, denH, x);

figure;
stem(n, y, 'filled');
title('Output y[n] of the System');
xlabel('n');
ylabel('y[n]');
grid on;


