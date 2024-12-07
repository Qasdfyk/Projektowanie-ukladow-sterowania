function E_dmc = fuzzydmc(s1, s2, s3, s4);
kk = 500;

wyu = zeros(1, kk);
wyy = zeros(1, kk);

yfuzzy = -2:0.01:12;

% Definicja funkcji trapezoidalnych dla zakresu y
low = trapmf(yfuzzy, [-2 -2 -1 0]);         % Niskie: -2 do 0
medium_low = trapmf(yfuzzy, [-1 0 0.5 1]);   % Średnio Niskie: 0 do 1
medium_high = trapmf(yfuzzy, [0.5 1 3 3.5]); % Średnio Wysokie: 1 do 3.5
high = trapmf(yfuzzy, [3 3.5 12 12]);



D=100;
N=D;
Nu=D;

lambda = 1;

u1 = zeros(1, kk);
u2 = zeros(1, kk);
u3 = zeros(1, kk);
u4 = zeros(1, kk);

u = zeros(1, kk);
y = zeros(1, kk);
e = zeros(1, kk);

deltaupk1 = zeros(1, D-1);
deltaupk2 = zeros(1, D-1);
deltaupk3 = zeros(1, D-1);
deltaupk4 = zeros(1, D-1)

M1 = zeros(N, Nu);
M2 = zeros(N, Nu);
M3 = zeros(N, Nu);
M4 = zeros(N, Nu);

for i=1:N
    for j=1:Nu
        if i>=j
            M1(i, j) = s1(i-j+1);
        end
    end
end
 for i=1:N
    for j=1:Nu
        if i>=j
            M2(i, j) = s2(i-j+1);
        end
    end
 end
 for i=1:N
    for j=1:Nu
        if i>=j
            M3(i, j) = s3(i-j+1);
        end
    end
 end
 for i=1:N
    for j=1:Nu
        if i>=j
            M4(i, j) = s4(i-j+1);
        end
    end
end


MP1 = zeros(N, D-1);
MP2 = zeros(N, D-1);
MP3 = zeros(N, D-1);
MP4 = zeros(N, D-1);

for i=1:N
    for j=1:D-1
        if i+j<=D
            MP1(i, j) = s1(i+j)-s1(j);
        else
            MP1(i, j) = s1(D)-s1(j);
        end
    end
end
for i=1:N
    for j=1:D-1
        if i+j<=D
            MP2(i, j) = s2(i+j)-s2(j);
        else
            MP2(i, j) = s2(D)-s2(j);
        end
    end
end
for i=1:N
    for j=1:D-1
        if i+j<=D
            MP3(i, j) = s3(i+j)-s3(j);
        else
            MP3(i, j) = s3(D)-s3(j);
        end
    end
end
for i=1:N
    for j=1:D-1
        if i+j<=D
            MP4(i, j) = s4(i+j)-s4(j);
        else
            MP4(i, j) = s4(D)-s4(j);
        end
    end
end


% obliczenie parametrów regulatora

I = eye(Nu);
K1 = (M1' * M1 + lambda * I)\M1';
Ku1 = K1(1, :) * MP1;
Ke1 = sum(K1(1, :));

K2 = (M2' * M2 + lambda * I)\M2';
Ku2 = K2(1, :) * MP2;
Ke2 = sum(K2(1, :));

K3 = (M3' * M3 + lambda * I)\M3';
Ku3 = K3(1, :) * MP3;
Ke3 = sum(K3(1, :));

K4 = (M4' * M4 + lambda * I)\M4';
Ku4 = K4(1, :) * MP4;
Ke4 = sum(K4(1, :));


u_min = -1;
u_max = 1;

yzad(1:9) = 0;
yzad(10:150) = 0.5;
yzad(151:300) = 3;
yzad(301:kk) = 8;

for k=7:kk

    y(k) = symulacja_obiektu1y_p3(u(k-5), u(k-6), y(k-1), y(k-2));

    e(k) = yzad(k) - y(k);

    deltauk1 = Ke1 * e(k) - Ku1 * deltaupk1';
    deltauk2 = Ke2 * e(k) - Ku2 * deltaupk2';
    deltauk3 = Ke3 * e(k) - Ku3 * deltaupk3';
    deltauk4 = Ke4 * e(k) - Ku4 * deltaupk4';

    for n=D-1:-1:2
        deltaupk1(n) = deltaupk1(n-1);
        deltaupk2(n) = deltaupk2(n-1);
        deltaupk3(n) = deltaupk3(n-1);
        deltaupk4(n) = deltaupk4(n-1);
    end

    deltaupk1(1) = deltauk1;
    deltaupk2(1) = deltauk2;
    deltaupk3(1) = deltauk3;
    deltaupk4(1) = deltauk4;

    u1(k) = u(k-1) + deltauk1;
    u2(k) = u(k-1) + deltauk2;
    u3(k) = u(k-1) + deltauk3;
    u4(k) = u(k-1) + deltauk4;

    w1 = interp1(yfuzzy, low, y(k-1));
    w2 = interp1(yfuzzy, medium_low, y(k-1));
    w3 = interp1(yfuzzy, medium_high, y(k-1));
    w4 = interp1(yfuzzy, high, y(k-1));
    u(k) = w1* u1(k) + w2*u2(k) + w3*u3(k) + w4*u4(k);

    if u(k) >= 1
        u(k) = 1;
    elseif u(k) <= -1
        u(k) = -1;
    end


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