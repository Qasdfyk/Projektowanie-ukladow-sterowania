clear
data = readmatrix('drugiskok.txt');  % Replace 'data.txt' with your file name

%%%%%% wyznaczenie s do DMC
s=(data-data(1))/24;
K = 0.37;
Tp = 1;
Td = 5;

%przykładowe wartości
best_T1 = 42;
best_T2 = 60;

%%%%%%%%% OPTYMALIZACJA APROKSYMACJI %%%%%%%%
num = K;             % Licznik transmitancji
den = [best_T1*best_T2, best_T1 + best_T2, 1];  % Mianownik transmitancji: (T1*s + 1)(T2*s + 1)
sys = tf(num, den);  % Tworzenie obiektu transmitancji bez opóźnienia

% Aproksymacja Padé dla opóźnienia
delay = pade(Td, 1); % Aproksymacja Padé pierwszego rzędu dla opóźnienia Td

% Połączenie transmitancji z opóźnieniem
sys_delayed = sys * delay;
time = linspace(0, 450, length(s));
response = step(sys, time);


error = mean((response - s).^2)

x = linspace(0, 450, length(s)); % Generate a time vector from 0 to 300
% Create a figure and plot both datasets
figure;
plot(x, s, 'b-', 'LineWidth', 1.5);       % Plot `s` in blue
hold on;
plot(x, response, 'r--', 'LineWidth', 1.5); % Plot `response` in red dashed line
hold off;

% Add labels, title, and legend
xlabel('Time (seconds)');
ylabel('Response');
title('Comparison of Experimental and Simulated Step Responses');
legend('Experimental Data', 'Simulated Response', 'Location', 'southeast'); % Legend in bottom-right

% Set x-axis limit from 0 to 300
xlim([0 450]); 
% Optional: Set y-axis limit based on your data
ylim([min(min(s), min(response)), max(max(s), max(response))]); 

% Display grid lines
grid on;