% Read the data from files
dataz = readmatrix('skok2.txt');
dataz = dataz(:, 2);  % Assuming you're interested in the second column
data = readmatrix('drugiskok.txt');

% Normalize the data
s = (data - data(1)) / 24;
s_z = (dataz - dataz(1)) / 20;

% Create time vectors
t = linspace(0, length(s) - 1, length(s));
t_z = linspace(0, length(s_z) - 1, length(s_z));

% Fit polynomials
p = polyfit(t, s, 4);
s_fit = polyval(p, t);

p_z = polyfit(t_z, s_z, 4);
s_z_fit = polyval(p_z, t_z);

% Plot the results
figure;
plot(t, s, 'b', 'DisplayName', 'Normalized Drugiskok Data');
hold on;
plot(t, s_fit, 'r--', 'DisplayName', 'Fitted Polynomial');
title('Drugiskok Data and Polynomial Fit');
xlabel('Time');
ylabel('Normalized Value');
legend show;

figure;
plot(t_z, s_z, 'g', 'DisplayName', 'Normalized Skok2 Data');
hold on;
plot(t_z, s_z_fit, 'm--', 'DisplayName', 'Fitted Polynomial');
title('Skok2 Data and Polynomial Fit');
xlabel('Time');
ylabel('Normalized Value');
legend show;

hold off;
