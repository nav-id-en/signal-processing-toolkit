num = [1 2 0 1];       % z^3 + 2z^2 + 0*z + 1
den = [1 -0.5 0.25 0]; % z^3 - 0.5z^2 + 0.25z + 0


Hz = tf(num, den, -1);  

figure;
zplane(num, den);
title('Pole-Zero Diagram of H(z)');

figure;
impz(num, den, 100); 
title('Impulse Response using Z-transform');
xlabel('n'); ylabel('h[n]');
grid on;


