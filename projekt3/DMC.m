s = y1;

wyu = zeros(1, kk);
wyy = zeros(1, kk);

% s(1) = [];

D=100;
N=D;
Nu=D;

lambda = 10000;

u = zeros(1, kk);
y = zeros(1, kk);
e = zeros(1, kk);

deltaupk = zeros(1, D-1);

% wyznaczenie macierzy M

M = zeros(N, Nu);

for i=1:N
    for j=1:Nu
        if i>=j
            M(i, j) = s(i-j+1);
        end
    end
end

% wyznaczenie macierzy MP

MP = zeros(N, D-1);

for i=1:N
    for j=1:D-1
        if i+j<=D
            MP(i, j) = s(i+j)-s(j);
        else
            MP(i, j) = s(D)-s(j);
        end
    end
end

% obliczenie parametrów regulatora

I = eye(Nu);
K = (M' * M + lambda * I)\M';
Ku = K(1, :) * MP;
Ke = sum(K(1, :));
u_min = -1;
u_max = 1;

yzad(1:9) = 0;
yzad(10:150) = 0.5;
yzad(151:300) = 3;
yzad(301:kk) = 8;

for k=7:kk

    y(k) = symulacja_obiektu1y_p3(u(k-5), u(k-6), y(k-1), y(k-2));

    e(k) = yzad(k) - y(k);

    deltauk = Ke * e(k) - Ku * deltaupk';

    for n=D-1:-1:2
        deltaupk(n) = deltaupk(n-1);
    end

    deltaupk(1) = deltauk;

    u(k) = u(k-1) + deltauk;

    u(k) = max(min(u(k), u_max), u_min);

    wyu(k) = u(k);
    wyy(k) = y(k);
end

E_dmc = sum(e.^2)

figure;
stairs(wyu);
xlabel('k'); ylabel('u');
title("Sygnał sterujący");

figure;
stairs(wyy);
hold on;
stairs(yzad);
xlabel('k'); ylabel('y,y_{zad}');
title(['Sygnał wyjściowy, E=\bf{', num2str(E_dmc), '}, D=\bf{', num2str(D),'},N=\bf{', num2str(N),'},Nu=\bf{', num2str(Nu),'},\lambda=\bf{', num2str(lambda),'}']);