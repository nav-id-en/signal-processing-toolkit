clc;
clear;
syms n z;

x_n =  cos(n*pi/8) ; 

% Compute the Z-transform
X_z = ztrans(x_n, n, z);
disp('Z-transform:');
pretty(X_z)

% Find the numerator and denominator
[num, denom] = numden(X_z);

% Solve for zeros and poles
zeros = solve(num, z);
poles = solve(denom, z);

disp('Zeros:');
disp(zeros);
disp('Poles:');
disp(poles);


zeros = double(zeros);
poles = double(poles);

figure;
hold on;
grid on;
plot(real(zeros), imag(zeros), 'bo', 'MarkerSize', 8, 'LineWidth', 2); % Zeros (blue circles)
plot(real(poles), imag(poles), 'rx', 'MarkerSize', 8, 'LineWidth', 2); % Poles (red crosses)

theta = linspace(0, 2*pi, 100);
plot(cos(theta), sin(theta), 'k--'); % Unit circle

xlabel('Real Part');
ylabel('Imaginary Part');
title('Pole-Zero Plot');
legend('Zeros', 'Poles', 'Unit Circle');
axis equal;
hold off;

