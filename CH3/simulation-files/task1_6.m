clc;
clear;

num = [1];            
den = [1 1 -2];       
H = tf(num, den, 0); 
F = tf([1], [1], 0);
k=2.25;
G = feedback(H*k, F);

t = 0:0.01:30;
u = ones(size(t));
%u = zeros(size(t));
d = 0.1 * sin(2*t);    % d(t) = 0.5 * sin(2t)
total_input = u + d;
y1 = lsim(G, total_input, t);
y2 = lsim(G, u, t);

% Plot
figure;
plot(t, y1, 'b', 'LineWidth', 2);
hold on;
plot(t, d, 'r--', 'LineWidth', 1.5);
hold on;
plot(t, u + d, 'g', 'LineWidth', 1.5);
legend('System Output', 'Disturbance', 'input signal');
xlabel('Time (s)');
ylabel('Amplitude');
title('input and output with disturbance');
grid on;


figure;
plot(t, y2, 'b', 'LineWidth', 2);
hold on;

plot(t, u, 'g', 'LineWidth', 1.5);
legend('System Output', 'original input signal');
xlabel('Time (s)');
ylabel('Amplitude');
title('input and output without disturbance');
grid on;

