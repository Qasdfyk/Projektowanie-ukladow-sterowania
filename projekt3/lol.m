y = -2:0.01:12;

% Definicja funkcji trapezoidalnych dla zakresu y
low = trapmf(y, [-2 -2 -1 0]);         % Niskie: -2 do 0
medium_low = trapmf(y, [-1 0 0.5 1]);   % Średnio Niskie: 0 do 1
medium_high = trapmf(y, [0.5 1 2.25 3.5]); % Średnio Wysokie: 1 do 3.5
high = trapmf(y, [2.25 3.5 12 12]);      % Zakres [0.5, 1]

% Rysowanie funkcji trójkątnych
figure;
plot(y, low, 'b', 'LineWidth', 2); hold on;
plot(y, medium_low, 'g', 'LineWidth', 2);
plot(y, medium_high, 'r', 'LineWidth', 2);
plot(y, high, 'k', 'LineWidth', 2);

% Opis osi i legenda
title('Funkcje przynależności');
xlabel('u');
ylabel('Przynależność');
legend({'Niski', 'Średni', 'Wysoki', 'Bardzo wysoki'}, 'Location', 'Best');
grid on;
hold off;
