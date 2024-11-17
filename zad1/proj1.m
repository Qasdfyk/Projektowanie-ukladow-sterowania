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
xlabel('k'); ylabel('y');
title("Punkt pracy");

% zad 2

du = 0.05;
u_max = 0.7;
u_min = 0.3;

y1 = zeros(1, kk);
y1(1:11) = Ypp;
u1 = Upp * ones(1, kk) + du;
y2 = zeros(1, kk);
y2(1:11) = Ypp;
u2 = Upp * ones(1, kk) + 0.5*du;
y3 = zeros(1, kk);
y3(1:11) = Ypp;
u3 = Upp * ones(1, kk) + 0.2*du;
% do wybrania jak zrobić, albo tak jak jest, albo tak
% u = Upp * ones(1, kk)
% u(11:end) = u(11:end) + du;

for k = 12:kk
    y1(k) = symulacja_obiektu1y_p1(u1(k-10), u1(k-11), y1(k-1), y1(k-2));
    y2(k) = symulacja_obiektu1y_p1(u2(k-10), u2(k-11), y2(k-1), y2(k-2));
    y3(k) = symulacja_obiektu1y_p1(u3(k-10), u3(k-11), y3(k-1), y3(k-2));
end

% figure;
% stairs(y1);
% hold on
% stairs(y2);
% stairs(y3);
% xlabel('k'); ylabel('y');
% title("Odpowiedzi skokowe");
% legend("du=0.05", "du=0.025", "du=0.001");

% zad 3

s = (y1-Ypp)/du;

% figure;
% stairs(s);
% xlabel('k'); ylabel('s');
% title("Przekształcona odpowiedź skokowa");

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

% figure;
% plot(u_values, y_values);
% xlabel('u'); ylabel('y');
% title("Charakterystyka statyczna");

Ks = (y_values(end) - Ypp)/(u_values(end) - Upp);

% zad 4

% pid %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Tp = 0.5;

Kr = 1.07;
Ti = 4.09;
Td = 4.13;

r0 = Kr * (1 + Tp / (2 * Ti) + Td / Tp);
r1 = Kr * (-1 + Tp / (2 * Ti) - 2 * Td / Tp);
r2 = Kr * (Td / Tp);

du_max = 0.05;

kk = 500;
u = Upp * ones(1, kk);
% u = max(min(u, u_max), u_min);
y = Ypp * ones(1, kk);
yzad(1:9) = 4;
yzad(10:180) = 4.3;
yzad(181:350) = 3.7;
yzad(351:kk) = 4;
e = zeros(1, kk);

for k = 12:kk
    y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));
    e(k) = yzad(k) - y(k) ;
    u(k) = r2*e(k-2) + r1*e(k-1) + r0*e(k) + u(k-1);

    duk = u(k) - u(k-1);
    if abs(duk) > du_max
        if duk > 0
            u(k) = u(k-1) + du_max;
        else
            u(k) = u(k-1) - du_max;
        end
    end
    u(k) = max(min(u(k), u_max), u_min);
end

E_pid = sum(e.^2)

figure;
stairs(u);
xlabel('k'); ylabel('u');
title("Sygnał sterujący");

figure;
stairs(y); 
hold on;
stairs(yzad,':');
xlabel('k'); ylabel('y,y_{zad}');
title(['Sygnał wyjściowy, E=\bf{', num2str(E_pid), '}, Kr=\bf{', num2str(Kr),'},Ti=\bf{', num2str(Ti),'},Td=\bf{', num2str(Td),'}']);

% dmc %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

wyu = zeros(1, kk);
wyu = max(min(wyu, u_max), u_min);
wyy = Ypp * ones(1, kk);

% s(1) = [];

D=100;
N=23;
Nu=17;

lambda = 36;

u = Upp * ones(1, kk);
u = max(min(u, u_max), u_min);
y = Ypp * ones(1, kk);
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

for k=12:kk

    y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));

    e(k) = yzad(k) - y(k);

    deltauk = Ke * e(k) - Ku * deltaupk';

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