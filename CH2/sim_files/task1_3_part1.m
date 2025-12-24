N = 100;
n = 0:N;

x = zeros(1, N+1);
y = zeros(1, N+1);

x(1) = 1;

for k = 1:N+1
    if k >= 2
        y_n1 = y(k-1);
        x_n1 = x(k-1);
    else
        y_n1 = 0;
        x_n1 = 0;
    end

    if k >= 3
        y_n2 = y(k-2);
    else
        y_n2 = 0;
    end

    if k >= 4
        x_n3 = x(k-3);
    else
        x_n3 = 0;
    end

    y(k) = 0.5 * y_n1 - 0.25 * y_n2 + x(k) + 2 * x_n1 + x_n3;
end

stem(n, y, 'filled');
xlabel('n');
ylabel('h[n]');
title('Impulse Response of the System');
grid on;
