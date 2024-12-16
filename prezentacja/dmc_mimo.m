D=300;
N=10;
Nu=3;

nu=4;
ny=3;

Upp = 0;
Ypp = 0;

lambda_values = [1, 2, 3, 4];
psi_values = [5, 6, 7];

kk = 500;
y_zad = zeros(ny, kk);
y_zad(1, 10:end) = 1;
y_zad(2, 150:end) = 2;
y_zad(3, 300:end) = 3;

u = Upp * ones(nu, kk);
y = Ypp * ones(ny, kk);
e = zeros(ny, kk);

diagonal_vector = repmat(lambda_values, 1, Nu);
lambda = diag(diagonal_vector);

diagonal_vector = repmat(psi_values, 1, N);
psi = diag(diagonal_vector);

deltaupk = zeros(nu, D-1);

M = zeros(N*ny, Nu*nu);

for i=1:N
    for j=1:Nu
        if i>=j
            M((i-1)*ny+1:i*ny, (j-1)*nu+1:j*nu) = s(:, :, i-j+1);
        end
    end
end

MP = zeros(N*ny, (D-1)*nu);

for i=1:N
    for j=1:D-1
        if i+j<=D
            MP((i-1)*ny+1:i*ny, (j-1)*nu+1:j*nu) = s(:, :, i+j)-s(:, :, j);
        else
            MP((i-1)*ny+1:i*ny, (j-1)*nu+1:j*nu) = s(:, :, D)-s(:, :, j);
        end
    end
end

K = (M' * psi * M + lambda)\(M' * psi);
Ke = zeros(nu, ny);
for i=1:N
    Ke = Ke + K(1:nu, (i-1)*ny+1:i*ny);
end
Ku = zeros(nu, nu, D-1);
for i=1:D-1
    Ku(:, :, i) = K(1:nu, :) * MP(:, (i-1)*nu+1:i*nu);
end
for k=5:kk
    u_input = reshape(u(:, k-1:-1:k-4)', [], 1);
    y_input = reshape(y(:, k-1:-1:k-4)', [], 1);
    v = [u_input', y_input'];
    [y1, y2, y3] = symulacja_obiektu1y_p4(v(1), v(2), v(3), v(4), ...
                                         v(5), v(6), v(7), v(8), ...
                                         v(9), v(10), v(11), v(12), ...
                                         v(13), v(14), v(15), v(16), ...
                                         v(17), v(18), v(19), v(20), ...
                                         v(21), v(22), v(23), v(24), ...
                                         v(25), v(26), v(27), v(28));
    y(:, k) = [y1, y2, y3];

    e(:, k) = y_zad(:, k) - y(:, k);

    deltauk = Ke * e(:, k);
    for i=1:D-1
        deltauk = deltauk - (Ku(:, :, i) * deltaupk(:, i));
    end

    for n=D-1:-1:2
        deltaupk(:, n) = deltaupk(:, n-1);
    end

    deltaupk(:, 1) = deltauk;

    u(:, k) = u(:, k-1) + deltauk;
end


figure;
for m=1:ny
    subplot(ny, 1, m);
    hold on;
    plot(1:kk, y(m, :));
    plot(1:kk, y_zad(m, :), '--');
    ylabel(['y_', num2str(m)]);
    xlabel('k');
    grid on;
    hold off;
end

figure;
for p=1:nu
    subplot(nu, 1, p);
    plot(1:kk, u(p, :));
    ylabel(['u_', num2str(p)]);
    xlabel('k');
    grid on;
end

error = mean((y(:) - y_zad(:)).^2)