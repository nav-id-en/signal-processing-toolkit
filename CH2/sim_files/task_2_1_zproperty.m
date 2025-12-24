syms z n


omega_0 = pi / 8;
cos_omega_0 = cos(omega_0);

X_z = z * (z - cos_omega_0) / (z^2 - 2*z*cos_omega_0 + 1);

zeros_X_z = solve(X_z == 0, z);

denominator = z^2 - 2*z*cos_omega_0 + 1;
poles_X_z = solve(denominator == 0, z);

zeros_numeric = double(zeros_X_z);
poles_numeric = double(poles_X_z);

figure;
hold on;
plot(real(zeros_numeric), imag(zeros_numeric), 'o', 'MarkerSize', 10, 'LineWidth', 2);  % Zeros
plot(real(poles_numeric), imag(poles_numeric), 'x', 'MarkerSize', 10, 'LineWidth', 2);  % Poles
xlabel('Real');
ylabel('Imaginary');
title('Poles and Zeros of X(z)');
grid on;
axis equal;
hold off;
legend('Zeros', 'Poles');


X2_z = subs(X_z, z, z^2);

x2_n_expr = iztrans(X2_z, z, n);


n_vals = 0:100;  
x2_n_vals = double(subs(x2_n_expr, n, n_vals));

figure;
stem(n_vals, x2_n_vals, 'filled');
title('Time-Domain Signal for x2[n] (Inverse Z-Transform of X2(z))');
xlabel('n');
ylabel('x2[n]');
grid on;

zeros_X_z = solve(X2_z == 0, z);

denominator = z^4 - 2*(z^2)*cos_omega_0 + 1;
poles_X_z = solve(denominator == 0, z);

zeros_numeric = double(zeros_X_z);
poles_numeric = double(poles_X_z);

figure;
hold on;
plot(real(zeros_numeric), imag(zeros_numeric), 'o', 'MarkerSize', 10, 'LineWidth', 2);  % Zeros
plot(real(poles_numeric), imag(poles_numeric), 'x', 'MarkerSize', 10, 'LineWidth', 2);  % Poles
xlabel('Real');
ylabel('Imaginary');
title('Poles and Zeros of X_2(z)');
grid on;
axis equal;
hold off;
legend('Zeros', 'Poles');


