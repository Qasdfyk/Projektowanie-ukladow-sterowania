data = readmatrix('drugiskok.txt');  % Replace 'data.txt' with your file name

%%%%%% wyznaczenie s do DMC
s=(data-data(1))/24;
plot(s);

K = 0.37;
Tp = 1;
Td = 5;
T1 = 

%%%%%% aproksymacja