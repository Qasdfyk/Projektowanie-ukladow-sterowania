kk = 300;
nu = 4; ny = 3;
y = zeros(ny, nu, kk);
for k=5:kk
    for i=1:nu
        u_i = zeros(1, 4*nu); u_i(i*nu-3:i*nu) = 1;
        y_1 = squeeze(y(1, i, k-1:-1:k-4));
        y_2 = squeeze(y(2, i, k-1:-1:k-4));
        y_3 = squeeze(y(3, i, k-1:-1:k-4));
        v = [u_i, y_1', y_2', y_3'];
        [y1, y2, y3] = symulacja_obiektu1y_p4(v(1), v(2), v(3), v(4), ...
                                             v(5), v(6), v(7), v(8), ...
                                             v(9), v(10), v(11), v(12), ...
                                             v(13), v(14), v(15), v(16), ...
                                             v(17), v(18), v(19), v(20), ...
                                             v(21), v(22), v(23), v(24), ...
                                             v(25), v(26), v(27), v(28));
        y(:, i, k) = [y1, y2, y3];
    end
end

figure;
for i = 1:ny
    for j = 1:nu
        subplot(ny, nu, (i-1)*nu + j);
        plot(1:kk, squeeze(y(i, j, :)), 'LineWidth', 1.5);
        title(['s^{', num2str(i), ',', num2str(j), '}']);
        xlabel('k'); ylabel(['y_{', num2str(i), num2str(j), '}']);
        grid on;
    end
end

s = y;


