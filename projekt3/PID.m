function E_pid = PID (Kr, Ti, Td);


Tp = 0.5;

Ku = 0.21;
Tu = 16;

Kr = 0.10164;
Ti = 4.8044;
Td = 0.31672;

% Kr = Ku;
% Ti = 100000000;
% Td = 0;

r0 = Kr * (1 + Tp / (2 * Ti) + Td / Tp);
r1 = Kr * (-1 + Tp / (2 * Ti) - 2 * Td / Tp);
r2 = Kr * (Td / Tp);


kk = 500;
u = zeros(1, kk);
y = zeros(1, kk);

yzad(1:9) = 0;
yzad(10:150) = 0.5;
yzad(151:300) = 3;
yzad(301:kk) = 8;

e = zeros(1, kk);

for k = 7:kk
    y(k) = symulacja_obiektu1y_p3(u(k-5), u(k-6), y(k-1), y(k-2));
    e(k) = yzad(k) - y(k) ;
    u(k) = r2*e(k-2) + r1*e(k-1) + r0*e(k) + u(k-1);
    if u(k) >= 1
        u(k) = 1;
    elseif u(k) <= -1
        u(k) = -1;
    end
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
