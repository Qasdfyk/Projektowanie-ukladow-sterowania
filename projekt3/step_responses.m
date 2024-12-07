kk = 500;

%%% zad 1 %%%

y = zeros(1, kk);
u = zeros(1, kk);


for k = 12:kk
    y(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y(k-1), y(k-2));
end

figure;
stairs(y);
xlabel('k'); ylabel('y');
title("Punkt pracy");


%%% zad 2 %%%

% u = 1%
y1 = zeros(1, kk);
u = ones(1, kk);

for k = 12:kk
    y1(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y1(k-1), y1(k-2));
end



figure;
stairs(y1);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego 1");


% u = 0.75 %
y2 = zeros(1, kk);
u = ones(1, kk) - 0.25;


for k = 12:kk
    y2(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y2(k-1), y2(k-2));
end

s4 = y2/1;

figure;
stairs(y2);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego 0.75");


% u = 0.5 %

y3 = zeros(1, kk);
u = ones(1, kk) - 0.5;


for k = 12:kk
    y3(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y3(k-1), y3(k-2));
end

s3 = y3/1;

figure;
stairs(y3);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego 0.5");


% u = 0.25 %

y4 = zeros(1, kk);
u = ones(1, kk) - 0.75;


for k = 12:kk
    y4(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y4(k-1), y4(k-2));
end
s2 = y4/0.25;

figure;
stairs(y4);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego 0.25");

% u = -0.25 % 

y5 = zeros(1, kk);
u = ones(1, kk) - 1.25;


for k = 12:kk
    y5(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y5(k-1), y5(k-2));
end
s1= y5/-0.25;

figure;
stairs(y5);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego -0.25");


% u = -0.5 % 

y6 = zeros(1, kk);
u = ones(1, kk) - 1.5;


for k = 12:kk
    y6(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y6(k-1), y6(k-2));
end

figure;
stairs(y6);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego -0.5");


% u = -0.75 % 


y7 = zeros(1, kk);
u = ones(1, kk) - 1.75;


for k = 12:kk
    y7(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y7(k-1), y7(k-2));
end

figure;
stairs(y7);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego -0.75");

% u = -1 % 


y8 = zeros(1, kk);
u = ones(1, kk) - 2;


for k = 12:kk
    y8(k) = symulacja_obiektu1y_p3(u(k-5),u(k-6), y8(k-1), y8(k-2));
end

figure;
stairs(y8);
xlabel('k'); ylabel('y');
title("Skok dla sterowania rownego -1");



figure;
stairs(y8);
hold on;
stairs(y7);
stairs(y6);
stairs(y5);
stairs(y4);
stairs(y3);
stairs(y2);
stairs(y1);
hold off;
xlabel('k'); ylabel('y');
title("odpowiedzi skokowe");

%%% CH-KA statyczna %
stat_y = zeros(1, 9);
stat_u = zeros(1, 9);

stat_y(1,1) = y8(1, kk);
stat_u(1,1) = -1;

stat_y(1,2) = y7(1, kk);
stat_u(1,2) = -0.75;

stat_y(1,3) = y6(1, kk);
stat_u(1,3) = -0.5;

stat_y(1,4) = y5(1, kk);
stat_u(1,4) = -0.25;

stat_y(1,5) = y(1, kk);
stat_u(1,5) = 0;

stat_y(1,6) = y4(1, kk);
stat_u(1,6) = 0.25;

stat_y(1,7) = y3(1, kk);
stat_u(1,7) = 0.5;

stat_y(1,8) = y2(1, kk);
stat_u(1,8) = 0.75;

stat_y(1,9) = y1(1, kk);
stat_u(1,9) = 1;


figure;
plot(stat_u, stat_y);
xlabel('u'); ylabel('y');
title("Charakterystyka statyczna y(u)");