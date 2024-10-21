fileId = fopen('pierwszyskok.txt', 'r');
data = fscanf(fileId, '%f');
fclose(fileId);
figure;
plot(data);

fileId = fopen('drugiskok.txt', 'r');
data = fscanf(fileId, '%f');
fclose(fileId);
figure;
plot(data);

fileId = fopen('trzeciskok.txt', 'r');
data = fscanf(fileId, '%f');
fclose(fileId);
figure;
plot(data);

