% % fileId = fopen('pierwszyskok.txt', 'r');
% % data = fscanf(fileId, '%f');
% % fclose(fileId);
% % figure;
% % plot(data);
% % 
% % fileId = fopen('drugiskok.txt', 'r');
% % data = fscanf(fileId, '%f');
% % fclose(fileId);
% % figure;
% % plot(data);
% % 
% % fileId = fopen('trzeciskok.txt', 'r');
% % data = fscanf(fileId, '%f');
% % fclose(fileId);
% % figure;
% % plot(data);
% % 
% data = load('dmc2.txt');
% 
% % Separate the columns
% x = data(:, 1); % First column
% y = data(:, 2); % Second column
% 
% % Create the first figure for the first column
% figure;
% plot(x, '-'); % Plot with markers and lines
% title('Sterowanie');
% xlabel('Index');
% ylabel('Value');
% grid on;
% yzad(1:360) = 45;
% yzad(361:length(x)) = 50;
% % Create the second figure for the second column
% figure;
% plot(y, '-'); % Plot with markers and lines
% hold on
% plot(yzad);
% hold off
% title('Wyjście');
% xlabel('Index');
% ylabel('Value');
% grid on;
% 
% 
% data = load('punktpracy.txt');
% y = data(:, 2);
% figure;
% plot(y, '-');
% 
% 
% data = load('pid_lab3_rozmyty.txt');
% 
% % Separate the columns
% x = data(:, 1); % First column
% y = data(:, 2); % Second column
% yzad = data(:,4); % Second column


% % Create the first figure for the first column
% figure;
% plot(x, '-'); % Plot with markers and lines
% title('Sterowanie');
% xlabel('Index');
% ylabel('Value');
% grid on;
% % Create the second figure for the second column
% figure;
% plot(y, '-'); % Plot with markers and lines
% hold on
% plot(yzad);
% hold off
% title('Wyjście');
% xlabel('Index');
% ylabel('Value');
% grid on;

% data20 = load('odp_skok20.txt', 'r');
% 
% data30 = load('odp_skok30.txt', 'r');
% 
% data40 = load('odp_skok40.txt', 'r');
% 
% data50 = load('odp_skok50.txt', 'r');
% 
% data60 = load('odp_skok60.txt', 'r');
% 
% data70 = load('odp_skok70.txt', 'r');
% 
% data80 = load('odp_skok80.txt', 'r');
% 
% y20 = data20(end, 2);
% y30 = data30(end, 2);
% y40 = data40(end, 2);
% y50 = data50(end, 2);
% y60 = data60(end, 2);
% y70 = data70(end, 2);
% y80 = data80(end, 2);
% 
% figure
% plot([20, 30, 40, 50, 60, 70, 80], [y20, y30, y40, y50, y60, y70, y80])
% 
% figure
% plot(data20(:,2))
% hold on
% plot(data30(:,2))
% plot(data40(:,2))
% plot(data50(:,2))
% plot(data60(:,2))
% plot(data70(:,2))
% plot(data80(:,2))

% datapidlab1 = load('dmc_lab1.txt', 'r');
% E_pidlab1 = sum(datapidlab1(:,3).^2)
% figure
% plot(datapidlab1(:,2))
% title('Wyjście');
% xlabel('Index');
% ylabel('Wartość');
% hold on 
% plot(yzad)
% legend("y","yzad")
% figure
% plot(datapidlab1(:,1))
% title('Sterowanie');
% xlabel('Index');
% ylabel('Wartość');

datapidlab1 = load('dmc_lab3_rozmyty_test2.txt', 'r');
E_pidlab1 = sum(datapidlab1(:,3).^2)
figure
plot(datapidlab1(:,2))
title('Wyjście');
xlabel('Index');
ylabel('Wartość');
hold on 
plot(yzad)
legend("y","yzad")
figure
plot(datapidlab1(:,1))
title('Sterowanie');
xlabel('Index');
ylabel('Wartość');