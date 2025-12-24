clc;
clear;

%{
% Define the function
syms t
f = 12*exp(3*t);    
a = 2;         
y0 = 3;        
y_sym = solveFirstOrderLaplace(a, y0, f);
pretty(simplify(y_sym));
disp(simplify(y_sym));
y_func = matlabFunction(y_sym);
t = linspace(0, 10, 500);
y = y_func(t);

figure;
plot(t, y, 'LineWidth', 2);
grid on;
xlabel('Time t');
ylabel('y(t)');
title('Solution');
%}

syms t x(t) y(t) dx_dt dy_dt

% Initial conditions
x0 = 0;
y0 = 0;
dx_dt0 = -1;
dy_dt0 = -1;

% Solve system
[x_sol, y_sol] = solveCoupledSystemLaplace_secondorder( x0, y0, dx_dt0, dy_dt0);

disp('x(t) = ');
pretty(x_sol);
disp('y(t) = ');
pretty(y_sol);

fplot(x_sol, [0, 5], 'LineWidth', 2); hold on;
fplot(y_sol, [0, 5], 'LineWidth', 2);
legend('x(t)', 'y(t)');
xlabel('Time t'); ylabel('Solutions');
title('Solution of Coupled System using Laplace Transform');
grid on;


function y_t = solveFirstOrderLaplace(a, y0, f_t)
    
    syms t s Y
    F = laplace(f_t, t, s); 
    eqn_laplace = s*Y - y0 + a*Y == F;
    Y_s = solve(eqn_laplace, Y);
    y_t = ilaplace(Y_s, s, t);
    y_t = simplify(y_t);
end

function [x_t, y_t] = solveCoupledSystemLaplace( x0, y0)  
    syms t s X Y 
    eq1 = s*X-x0 == X + 2*(s*Y-y0);
    eq2 = s*Y-y0 == 6*X + 3*Y;
    sol = solve([eq1, eq2], [X, Y]);
    x_t = simplify(ilaplace(sol.X, s, t));
    y_t = simplify(ilaplace(sol.Y, s, t));
end

function [x_t, y_t] = solveCoupledSystemLaplace_secondorder( x0, y0, dx_dt0, dy_dt0)  
    syms t s X Y 
    eq1 = s^2 * X - s*x0 - dx_dt0 + 2*(s*X - x0) + 4*Y == 0;
    eq2 = s^2 * Y - s*y0 - dy_dt0 + 6*X + 2*Y ==0;
    sol = solve([eq1, eq2], [X, Y]);
    x_t = simplify(ilaplace(sol.X, s, t));
    y_t = simplify(ilaplace(sol.Y, s, t));
end

