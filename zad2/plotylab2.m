data = readmatrix("dmc1.txt");
u = data(:, 1);
y = data(:, 2);
e = data(:, 3);
yzad = data(:, 4);
z = data(:, 5);

figure;
hold on;
plot(y);
plot(yzad);
grid on;
hold off;

figure;
hold on;
plot(u);
plot(z);
grid on;
hold off;