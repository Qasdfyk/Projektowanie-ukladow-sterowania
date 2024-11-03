Upp = 0.5;
Ypp = 4;

kk = 150;

% zad 1
y = zeros(1, kk);
y(1:11) = Ypp;
u = Upp * ones(1, kk);

for k = 12:kk
    y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));
end

figure;
stairs(y);

% zad 2

du = 0.05;
u_max = 0.7;
u_min = 0.3;

y = zeros(1, kk);
y(1:11) = Ypp;
u = Upp * ones(1, kk) + du;
% do wybrania jak zrobić, albo tak jak jest, albo tak
% u = Upp * ones(1, kk)
% u(11:end) = u(11:end) + du;

for k = 12:kk
    y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));
end

figure;
stairs(y);

% zad 3

s = (y-Ypp)/du;

s_z = 1;

figure;
stairs(s);

u_values = linspace(u_min, u_max, 50);
y_values = zeros(1, length(u_values));

for i = 1:length(u_values)
    y = zeros(1, kk);
    y(1:11) = Ypp;
    u = u_values(i) * ones(1, kk);
    u(11:end) = u(11:end);
    
    for k = 12:kk
        y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));
    end

    y_values(i) = y(k);
end

figure;
plot(u_values, y_values);

Ks = (y_values(end) - Ypp)/(u_values(end) - Upp)

% dmc

wyu = zeros(1, kk);
wyu = max(min(wyu, u_max), u_min);
wyy = zeros(1, kk);

% s(1) = [];

Dz = 100;
D=100;
N=20;
Nu=3;

lambda = 350;

u = zeros(1, kk);
u = max(min(u, u_max), u_min);
y = zeros(1, kk);
e = zeros(1, kk);

deltaupk = zeros(1, D-1);
deltazk = zeros(1, Dz);

zkm1 = 0;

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

MP_z = zeros(N, Dz);

for i=1:N
    for j=1:Dz
        if j == 1
            MP_z(i, j) = s_z(i);
        elseif i+j-1<=Dz
            MP_z(i, j) = s_z(i+j-1)-s_z(j-1);
        else
            MP_z(i, j) = s_z(Dz)-s_z(j-1);
        end
    end
end

% obliczenie parametrów regulatora

I = eye(Nu);
K = (M' * M + lambda * I)\M';
Ku = K(1, :) * MP;
Ke = sum(K(1, :));
Kz = K(1, :) * MP_z;

for k=12:kk

    y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));

    e(k) = yzad(k) - y(k);

    zk = Z(k);

    for n=Dz:-1:2
        deltazk(n) = deltazk(n-1);
    end

    deltazk(1) = zk - zmk1;

    deltauk = Ke * e(k) - Ku * deltaupk' - Kz * MP_z * deltazk';

    for n=D-1:-1:2
        deltaupk(n) = deltaupk(n-1);
    end

    deltaupk(1) = deltauk;

    u(k) = u(k-1) + deltauk;

    duk = u(k) - u(k-1);
    if abs(duk) > du_max
        if duk > 0
            u(k) = u(k-1) + du_max;
        else
            u(k) = u(k-1) - du_max;
        end
    end
    u(k) = max(min(u(k), u_max), u_min);

    wyu(k) = u(k);
    wyy(k) = y(k);

    zkm1 = zk;
end

E_dmc = sum(e.^2)

figure;
stairs(wyu);

figure;
stairs(yzad);
hold on;
stairs(wyy);
