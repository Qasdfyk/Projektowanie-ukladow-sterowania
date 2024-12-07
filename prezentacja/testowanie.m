% przykładowy tesst dla losowych wartosci
lambda_values = [0.37, 0.1, 0.71, 0.37];
psi_values = [0.1, 0.1, 10];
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