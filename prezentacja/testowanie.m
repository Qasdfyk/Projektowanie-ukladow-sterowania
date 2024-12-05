% przykładowy tesst dla losowych wartosci
lambda_values = [1, 1, 1, 1];
psi_values = [5, 5, 5];
[y, u, e] = dmc_mimo_fun(lambda_values, psi_values, s);


figure;
for m=1:3
    subplot(ny, 1, m);
    hold on;
    plot(1:500, y(m, :));
    plot(1:500, y_zad(m, :), '--');
    ylabel(['y_', num2str(m)]);
    xlabel('k');
    grid on;
    hold off;
end
figure;
for p=1:4
    subplot(nu, 1, p);
    plot(1:kk, u(p, :));
    ylabel(['u_', num2str(p)]);
    xlabel('k');
    grid on;
end
e

% optymalizacja parametrow (cos dziala)

% best_lambda = grid_search_lambda(psi_values, s);
% best_psi = grid_search_psi(lambda_values, s);

best_lambda = [0.37, 0.1, 0.71, 0.37];
best_psi = [6, 7, 4];
[y, u, e] = dmc_mimo_fun(best_lambda, best_psi, s);

figure;
for m=1:3
    subplot(ny, 1, m);
    hold on;
    plot(1:500, y(m, :));
    plot(1:500, y_zad(m, :), '--');
    ylabel(['y_', num2str(m)]);
    xlabel('k');
    grid on;
    hold off;
end
figure;
for p=1:4
    subplot(nu, 1, p);
    plot(1:kk, u(p, :));
    ylabel(['u_', num2str(p)]);
    xlabel('k');
    grid on;
end
e

% testowanie róznych zmian psi dla lambd = 1 
% małe psi
lambda_values = [1, 1, 1, 1];
psi_values = [1, 1, 1];
[y, u, e] = dmc_mimo_fun(lambda_values, psi_values, s);


figure;
for m=1:3
    subplot(ny, 1, m);
    hold on;
    plot(1:500, y(m, :));
    plot(1:500, y_zad(m, :), '--');
    ylabel(['y_', num2str(m)]);
    xlabel('k');
    grid on;
    hold off;
end
figure;
for p=1:4
    subplot(nu, 1, p);
    plot(1:kk, u(p, :));
    ylabel(['u_', num2str(p)]);
    xlabel('k');
    grid on;
end
e
% duze psi
lambda_values = [1, 1, 1, 1];
psi_values = [20, 20, 20];
[y, u, e] = dmc_mimo_fun(lambda_values, psi_values, s);


figure;
for m=1:3
    subplot(ny, 1, m);
    hold on;
    plot(1:500, y(m, :));
    plot(1:500, y_zad(m, :), '--');
    ylabel(['y_', num2str(m)]);
    xlabel('k');
    grid on;
    hold off;
end
figure;
for p=1:4
    subplot(nu, 1, p);
    plot(1:kk, u(p, :));
    ylabel(['u_', num2str(p)]);
    xlabel('k');
    grid on;
end
e