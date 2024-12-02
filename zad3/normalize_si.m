data1 = readmatrix('odp_skok40.txt');  % Replace 'data.txt' with your file name
data1 = data1(:,2);

data2 = readmatrix('odp_skok50.txt');
data3 = readmatrix('odp_skok60.txt');

data2 = data2(:,2);
data3 = data3(:,2);
%%%%%% wyznaczenie s do DMC
s1=(data1-data1(1))/14;
s2=(data2-data2(1))/24;
s3=(data3-data3(1))/34;

figure;
plot(s1);
hold on;
plot(s2);
plot(s3);
hold off;