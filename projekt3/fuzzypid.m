function E_pid = fuzzypid (Kr4, Ti4, Td4);


Kr=0.91827;
Ti=1.8773;
Td=0.80788;

Kr2 = 0.10164;
Ti2 = 4.8044;
Td2 = 0.31672;

Kr3=0.11632;
Ti3=5.4461;
Td3=1.0957;


Kr4=0.10;
Ti4=5.541;
Td4= 1.2661;

yfuzzy = -2:0.01:12;

% Definicja funkcji trapezoidalnych dla zakresu y
low = trapmf(yfuzzy, [-2 -2 -1 0]);         % Niskie: -2 do 0
medium_low = trapmf(yfuzzy, [-1 0 0.5 1]);   % Średnio Niskie: 0 do 1
medium_high = trapmf(yfuzzy, [0.5 1 3 3.5]); % Średnio Wysokie: 1 do 3.5
high = trapmf(yfuzzy, [3 3.5 12 12]);


Tp = 0.5;


r01 = Kr * (1 + Tp / (2 * Ti) + Td / Tp);
r11 = Kr * (-1 + Tp / (2 * Ti) - 2 * Td / Tp);
r21 = Kr * (Td / Tp);


r02 = Kr2 * (1 + Tp / (2 * Ti2) + Td2 / Tp);
r12 = Kr2 * (-1 + Tp / (2 * Ti2) - 2 * Td2 / Tp);
r22 = Kr2 * (Td2 / Tp);

r03 = Kr3 * (1 + Tp / (2 * Ti3) + Td3 / Tp);
r13 = Kr3 * (-1 + Tp / (2 * Ti3) - 2 * Td3 / Tp);
r23 = Kr3 * (Td3 / Tp);

r04 = Kr4 * (1 + Tp / (2 * Ti4) + Td4 / Tp);
r14 = Kr4 * (-1 + Tp / (2 * Ti4) - 2 * Td4 / Tp);
r24 = Kr4 * (Td4 / Tp);


kk = 500;
u = zeros(1, kk);
u1 = zeros(1, kk);
u2 = zeros(1, kk);
u3 = zeros(1, kk);
u4 = zeros(1, kk);
y = zeros(1, kk);

yzad(1:9) = 0;
yzad(10:150) = 0.5;
yzad(151:300) = 3;
yzad(301:kk) = 8;

e = zeros(1, kk);

for k = 7:kk
    y(k) = symulacja_obiektu1y_p3(u(k-5), u(k-6), y(k-1), y(k-2));
    e(k) = yzad(k) - y(k) ;
    u1(k) = r21*e(k-2) + r11*e(k-1) + r01*e(k) + u1(k-1);
    u2(k) = r22*e(k-2) + r12*e(k-1) + r02*e(k) + u2(k-1);    
    u3(k) = r23*e(k-2) + r13*e(k-1) + r03*e(k) + u3(k-1);
    u4(k) = r24*e(k-2) + r14*e(k-1) + r04*e(k) + u4(k-1);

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
