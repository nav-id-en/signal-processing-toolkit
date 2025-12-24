clc;
clear;
syms n z;

% Define the symbolic signal x[n]
x_n = cos(n*pi/8);

% Compute the Z-transform of x[n]
X_z = ztrans(x_n, n, z);
disp('Z-transform of x[n]:');
pretty(X_z);

% Compute X(z^2) by substituting z^2 for z
X_z2 = subs(X_z, z, z^2);
disp('Z-transform of x[n] with z^2:');
pretty(X_z2);

% Find the numerator and denominator of X(z^2)
[num, denom] = numden(X_z2);

% Solve for zeros and poles of X(z^2)
zeros = solve(num, z);
poles = solve(denom, z);

disp('Zeros of X(z^2):');
disp(zeros);
disp('Poles of X(z^2):');
disp(poles);

% Convert to numerical values for plotting
zeros = double(zeros);
poles = double(poles);

% Plot poles and zeros for X(z^2) on the complex plane
figure;
hold on;
grid on;
plot(real(zeros), imag(zeros), 'bo', 'MarkerSize', 8, 'LineWidth', 2); % Zeros (blue circles)
plot(real(poles), imag(poles), 'rx', 'MarkerSize', 8, 'LineWidth', 2); % Poles (red crosses)

% Plot unit circle
theta = linspace(0, 2*pi, 100);
plot(cos(theta), sin(theta), 'k--'); % Unit circle

xlabel('Real Part');
ylabel('Imaginary Part');
title('Pole-Zero Plot of X(z^2)');
legend('Zeros', 'Poles', 'Unit Circle');
axis equal;
hold off;

% Compute the inverse Z-transform of X(z^2) symbolically
x_n_z2_inv = iztrans(X_z2, z, n);

% Simplify the inverse Z-transform expression
x_n_z2_inv_simplified = simplify(x_n_z2_inv);

disp('Simplified Inverse Z-transform of X(z^2):');
pretty(x_n_z2_inv_simplified);

% Convert the inverse Z-transform to a function for plotting
x_n_z2_inv_func = matlabFunction(x_n_z2_inv_simplified, 'Vars', n);

% Plot the time-domain signal (inverse Z-transform)
n_values = 0:20;  % Define a range for n
y_values = x_n_z2_inv_func(n_values);  % Evaluate the function at n_values

figure;
stem(n_values, y_values, 'filled');
xlabel('n');
ylabel('x[n]');
title('Time-Domain Signal (Inverse Z-Transform of X(z^2))');
grid on;
