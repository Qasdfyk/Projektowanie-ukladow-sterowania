kk = 500;

%%% zad 1 %%%%%

y = zeros(1, kk);
u = zeros(1, kk);
z = zeros(1, kk);

for k = 12:kk
    y(k) = symulacja_obiektu1y_p2(u(k-6), u(k-7), z(k-2), z(k-3), y(k-1), y(k-2));
end


figure;
stairs(y);
xlabel('k'); ylabel('y');
title("Punkt pracy");

%%%%%%%%%% zad 2 %%%%%%%%%%


% wejscie wyjscie
y1 = zeros(1, kk);
u1 = ones(1, kk);

y2 = zeros(1, kk);
u2 = ones(1, kk) + 0.25;

y3 = zeros(1, kk);
u3 = ones(1, kk) + 0.5;

z = zeros(1, kk);
%z = ones(101, kk);
for k = 8:kk
    y1(k) = symulacja_obiektu1y_p2(u1(k-6), u1(k-7), z(k-2), z(k-3), y1(k-1), y1(k-2));
    y2(k) = symulacja_obiektu1y_p2(u2(k-6), u2(k-7), z(k-2), z(k-3), y2(k-1), y2(k-2));
    y3(k) = symulacja_obiektu1y_p2(u3(k-6), u3(k-7), z(k-2), z(k-3), y3(k-1), y3(k-2));
end

figure;
stairs(y1);
hold on
stairs(y2);
stairs(y3);
xlabel('k'); ylabel('y');
title("Odpowiedzi skokowe wejscie wyjscie");
legend("u=1", "u=1.25", "u=1.5");

%%%%%%%%%% zad 2 %%%%%%%%%%


% zakłocenie wyjscie
y1_z = zeros(1, kk);
z1 = ones(1, kk);

y2 = zeros(1, kk);
z2 = ones(1, kk) + 0.25;

y3 = zeros(1, kk);
z3 = ones(1, kk) + 0.5;

u = zeros(1, kk);

for k = 8:kk
    y1_z(k) = symulacja_obiektu1y_p2(u(k-6), u(k-7), z1(k-2), z1(k-3), y1_z(k-1), y1_z(k-2));
    y2(k) = symulacja_obiektu1y_p2(u(k-6), u(k-7), z2(k-2), z2(k-3), y2(k-1), y2(k-2));
    y3(k) = symulacja_obiektu1y_p2(u(k-6), u(k-7), z3(k-2), z3(k-3), y3(k-1), y3(k-2));
end

figure;
stairs(y1_z);
hold on
stairs(y2);
stairs(y3);
xlabel('k'); ylabel('y');
title("Odpowiedzi skokowe zaklocenie wyjscie");
legend("z=1", "z=1.25", "z=1.5");

%%% statyczna
u_values = linspace(0, 1, 50);
y_values = zeros(1, length(u_values));
z = zeros(1, kk);
for i = 1:length(u_values)
    y = zeros(1, kk);
    u = u_values(i) * ones(1, kk);
    u(7:end) = u(7:end);
    
    for k = 8:kk
        y(k) = symulacja_obiektu1y_p2(u(k-6), u(k-7), z(k-2), z(k-3), y1(k-1), y1(k-2));
    end

    y_values(i) = y(k);
end

figure;
plot(u_values, y_values);
xlabel('u'); ylabel('y');
title("Charakterystyka statyczna u");

% statyczna z

z_values = linspace(0, 1, 50);
y_values = zeros(1, length(z_values));
u = zeros(1, kk);
for i = 1:length(z_values)
    y = zeros(1, kk);
    z = z_values(i) * ones(1, kk);
    z(3:end) = z(3:end);
    
    for k = 8:kk
        y(k) = symulacja_obiektu1y_p2(u(k-6), u(k-7), z(k-2), z(k-3), y1(k-1), y1(k-2));
    end

    y_values(i) = y(k);
end

figure;
plot(u_values, y_values);
xlabel('u'); ylabel('y');
title("Charakterystyka statyczna z");

%%%%%%% s i s_z

s = y1;
s_z = y1_z;

%%% punkt 4 z poprzednich labow
%%%%%       DMC   punkt 5       %%%%%%%%%%%%%%%%%%
clear;
kk = 160;
Tp=0.5;
time=0:Tp:Tp*(kk-1);

% Symulacja dla y_zad=1
yzad = 1;

% parametry DMC poza Dz
N = 8;
Nu = 1;
D = 192;
lambda = 0.0023567;

% testowane choryzonty dynamiki zakłoćeń Dz

Dz = [10 20 35];

% Symulacja dla z=1
z(1:50)=0;z(51:kk+7)=1;

[y, u] = p4_funkcja_dmc(kk, yzad, N, Nu, D, lambda, z);
[y1, u1] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz(1), z);
[y2, u2] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz(2), z);
[y3, u3] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz(3), z);


% wyniki symulacji
figure; 
stairs(time,u, '-'); hold on; 
stairs(time,u1, '--'); 
stairs(time,u2, '-.'); 
stairs(time,u3, ':');
stairs(time,z(8:end), ':');
ylabel('u'); xlabel('t [s]'); 
legend('u: brak Dz',sprintf('u: Dz=%d', Dz(1)), sprintf('u: Dz=%d', Dz(2)), ...
       sprintf('u: Dz=%d', Dz(3)), 'z', 'Location','northwest');
title('Sygnały wejściowe'); % Tytuł wykresu
zamien_kropki();



figure; 
stairs(time, y, '-'); hold on;
stairs(time, y1, '--');
stairs(time, y2, '-.');
stairs(time, y3, ':');
stairs(time, yzad * ones(kk, 1), '--');
xlabel('t [s]'); ylabel('y'); 
legend('y: brak Dz',sprintf('y: Dz=%d', Dz(1)), sprintf('y: Dz=%d', Dz(2)), ...
       sprintf('y: Dz=%d', Dz(3)), 'y_{zad}', 'Location','northwest');
title('Sygnał wyjściowy'); % Tytuł wykresu
zamien_kropki(); 



E = (yzad-y')'*(yzad-y');
E1 = (yzad-y1')'*(yzad-y1');
E2 = (yzad-y2')'*(yzad-y2');
E3 = (yzad-y3')'*(yzad-y3');

disp(['Błąd DMC bez Dz: ', num2str(E)]);
disp(['Błąd DMC 1: ', num2str(E1)]);
disp(['Błąd DMC 2: ', num2str(E2)]);
disp(['Błąd DMC 3: ', num2str(E3)]);

% Symulacja dla z=4
z(1:100)=0;z(101:kk+7)=4;

[y, u] = p4_funkcja_dmc(kk, yzad, N, Nu, D, lambda, z);
[y1, u1] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz(1), z);
[y2, u2] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz(2), z);
[y3, u3] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz(3), z);


% wyniki symulacji
figure; 
stairs(time,u, '-'); hold on; 
stairs(time,u1, '--'); 
stairs(time,u2, '-.'); 
stairs(time,u3, ':');
stairs(time,z(8:end), ':');
ylabel('u'); xlabel('t [s]'); 
legend('u: brak Dz',sprintf('u: Dz=%d', Dz(1)), sprintf('u: Dz=%d', Dz(2)), ...
       sprintf('u: Dz=%d', Dz(3)), 'z', 'Location','northwest');
title('Sygnały wejściowe'); % Tytuł wykresu
zamien_kropki();



figure; stairs(time,y); hold on; stairs(time,y1); stairs(time,y2); 
stairs(time,y3); stairs(time,yzad*ones(kk,1),'--');
xlabel('t [s]'); ylabel('y'); 
legend('y: brak Dz',sprintf('y: Dz=%d', Dz(1)), sprintf('y: Dz=%d', Dz(2)), ...
       sprintf('y: Dz=%d', Dz(3)), 'y_{zad}', 'Location','northwest');
title('Sygnał wyjściowy'); % Tytuł wykresu
zamien_kropki(); 



E = (yzad-y')'*(yzad-y');
E1 = (yzad-y1')'*(yzad-y1');
E2 = (yzad-y2')'*(yzad-y2');
E3 = (yzad-y3')'*(yzad-y3');

disp(['Błąd DMC bez Dz: ', num2str(E)]);
disp(['Błąd DMC 1: ', num2str(E1)]);
disp(['Błąd DMC 2: ', num2str(E2)]);
disp(['Błąd DMC 3: ', num2str(E3)]);


%%%%%%%%%%% DMC punkt 6 %%%%%%%%%%%%%%%%%%

clear;
kk = 160;
Tp=0.5;
time=0:Tp:Tp*(kk-1);
k_z_step=51;

% Symulacja dla y_zad=1
yzad = 1;

% parametry DMC
N = 8;
Nu = 1;
D = 192;
lambda = 0.0023567;
Dz = 35;

% Symulacja dla maks sin = 1
z(1:50)=0; z(51:kk+7)=sin(-2*pi:(4*pi/(kk-k_z_step+7)):2*pi);

[y, u] = p4_funkcja_dmc(kk, yzad, N, Nu, D, lambda, z);
[yz, uz] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz, z);

% wyniki symulacji
figure; 
stairs(time,u, '-'); hold on; 
stairs(time,uz, '-.'); 
stairs(time,z(8:end), '-.');
ylabel('u'); xlabel('t [s]'); 
legend('u: DMC bez pomiaru z', 'u: DMC z pomiarem z', 'z', 'Location','northwest');
title('Sygnały wejściowe zakłócenie sinusoidalne'); % Tytuł wykresu
zamien_kropki();
close;

figure; 
stairs(time, y, '-'); hold on;
stairs(time, yz, '-.');
stairs(time, yzad * ones(kk, 1), '--');
xlabel('t [s]'); ylabel('y'); 
legend('y: DMC bez pomiaru z', 'y: DMC z pomiarem z', 'y_{zad}', 'Location','northwest');
title('Sygnał wyjściowy zakłócenie sinusoidalne'); % Tytuł wykresu
zamien_kropki(); 


E = (yzad-y')'*(yzad-y');
Ez = (yzad-yz')'*(yzad-yz');

disp(['Błąd DMC bez Dz: ', num2str(E)]);
disp(['Błąd DMC z Dz: ', num2str(Ez)]);


%%%%%%%%% PUNKT 7 !!

clear;
kk = 160;
Tp=0.5;
time=0:Tp:Tp*(kk-1);
k_z_step=51;

% Symulacja dla y_zad=1
yzad = 1;
z(1:kk+7)=0;

% parametry DMC
N = 8;
Nu = 1;
D = 192;
lambda = 0.0023567;
Dz = 35;

% Symulacja dla z_szum_max_val=0.1
z_szum_max_val = 0.01;

[y, u] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz, z);
[yz, uz, z_szum] = p7_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz, z, z_szum_max_val);

% wyniki symulacji
figure; 
stairs(time,u, '-'); hold on; 
stairs(time,uz, '--');
stairs(time,z_szum, '-');
ylabel('u, z'); xlabel('t [s]'); 
legend('u: DMC bez szumu', 'u: DMC z szumem', 'pomiar z', 'Location','northwest');
title('Sygnały wejściowe'); % Tytuł wykresu
zamien_kropki();


figure; 
stairs(time, y, '-'); hold on;
stairs(time, yz, '-.');
stairs(time, yzad * ones(kk, 1), '--');
xlabel('t [s]'); ylabel('y');
legend('y: DMC bez szumu', 'y: DMC z szumem', 'y_{zad}', 'Location','northwest');
title('Sygnał wyjściowy'); % Tytuł wykresu
zamien_kropki(); 

E = (yzad-y')'*(yzad-y');
Ez = (yzad-yz')'*(yzad-yz');

disp(['Błąd DMC bez szumu: ', num2str(E)]);
disp(['Błąd DMC z szumem: ', num2str(Ez)]);

% Symulacja dla z_szum_max_val=0.05
z_szum_max_val = 0.05;

[y, u] = p5_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz, z);
[yz, uz, z_szum] = p7_funkcja_dmc(kk, yzad, N, Nu, D, lambda, Dz, z, z_szum_max_val);

% wyniki symulacji
figure; 
stairs(time,u, '-'); hold on; 
stairs(time,uz, '--');
stairs(time,z_szum, '-');
ylabel('u, z'); xlabel('t [s]');
legend('u: DMC bez szumu', 'u: DMC z szumem', 'pomiar z', 'Location','northwest');
title('Sygnały wejściowe'); % Tytuł wykresu
zamien_kropki();



figure; 
stairs(time, y, '-'); hold on;
stairs(time, yz, '-.');
stairs(time, yzad * ones(kk, 1), '--');
xlabel('t [s]'); ylabel('y'); 
legend('y: DMC bez szumu', 'y: DMC z szumem', 'y_{zad}', 'Location','northwest');
title('Sygnał wyjściowy'); % Tytuł wykresu
zamien_kropki(); 


E = (yzad-y')'*(yzad-y');
Ez = (yzad-yz')'*(yzad-yz');

disp(['Błąd DMC bez szumu: ', num2str(E)]);
disp(['Błąd DMC z szumem: ', num2str(Ez)]);