% fileId = fopen('pierwszyskok.txt', 'r');
% data = fscanf(fileId, '%f');
% fclose(fileId);
% figure;
% plot(data);
% 
% fileId = fopen('drugiskok.txt', 'r');
% data = fscanf(fileId, '%f');
% fclose(fileId);
% figure;
% plot(data);
% 
% fileId = fopen('trzeciskok.txt', 'r');
% data = fscanf(fileId, '%f');
% fclose(fileId);
% figure;
% plot(data);
% 
data = load('dmc2.txt');

% Separate the columns
x = data(:, 1); % First column
y = data(:, 2); % Second column

% Create the first figure for the first column
figure;
plot(x, '-'); % Plot with markers and lines
title('Sterowanie');
xlabel('Index');
ylabel('Value');
grid on;
yzad(1:360) = 45;
yzad(361:length(x)) = 50;
% Create the second figure for the second column
figure;
plot(y, '-'); % Plot with markers and lines
hold on
plot(yzad);
hold off
title('Wyjście');
xlabel('Index');
ylabel('Value');
grid on;


data = load('punktpracy.txt');
y = data(:, 2);
figure;
plot(y, '-');


data = load('pid3skok.txt');

% Separate the columns
x = data(:, 1); % First column
y = data(:, 2); % Second column

% Create the first figure for the first column
figure;
plot(x, '-'); % Plot with markers and lines
title('Sterowanie');
xlabel('Index');
ylabel('Value');
grid on;
yzad(1:360) = 45;
yzad(361:length(x)) = 50;
% Create the second figure for the second column
figure;
plot(y, '-'); % Plot with markers and lines
hold on
plot(yzad);
hold off
title('Wyjście');
xlabel('Index');
ylabel('Value');
grid on;



