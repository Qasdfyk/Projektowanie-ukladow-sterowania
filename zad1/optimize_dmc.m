function [best_N, best_Nu, best_lambda] = optimize_dmc()
kk=150;
du = 0.05;
Upp = 0.5;
Ypp = 4;

y1 = zeros(1, kk);
y1(1:11) = Ypp;
u1 = Upp * ones(1, kk) + du;
% do wybrania jak zrobić, albo tak jak jest, albo tak
% u = Upp * ones(1, kk)
% u(11:end) = u(11:end) + du;

for k = 12:kk
    y1(k) = symulacja_obiektu1y_p1(u1(k-10), u1(k-11), y1(k-1), y1(k-2));
end


s = (y1-Ypp)/du;
du_max = 0.05;
kk=500;
D=100;
best_E = inf;
Upp = 0.5;
Ypp = 4;
u_max = 0.7;
u_min = 0.3;
yzad(1:9) = 4;
yzad(10:180) = 4.3;
yzad(181:350) = 3.7;
yzad(351:kk) = 4;


N_values = linspace(10, 80, 71);
Nu_values = linspace(10, 30, 21);
lambda_values = linspace(1, 1000, 200);

for N = N_values 
    for Nu = Nu_values
        for lambda = lambda_values 

            wyu = zeros(1, kk);
            wyu = max(min(wyu, u_max), u_min);
            wyy = Ypp * ones(1, kk);
            
            % s(1) = [];
            
            u = Upp * ones(1, kk);
            u = max(min(u, u_max), u_min);
            y = Ypp * ones(1, kk);
            e = zeros(1, kk);
            
            deltaupk = zeros(1, D-1);
            
            % wyznaczenie macierzy M
            
            M = zeros(N, Nu);
            
            for i=1:N
                for j=1:Nu
                    if i>=j
                        M(i, j) = s(i-j+1);
                    end
                end
            end
            
            % wyznaczenie macierzy MP
            
            MP = zeros(N, D-1);
            
            for i=1:N
                for j=1:D-1
                    if i+j<=D
                        MP(i, j) = s(i+j)-s(j);
                    else
                        MP(i, j) = s(D)-s(j);
                    end
                end
            end
            
            % obliczenie parametrów regulatora
            
            I = eye(Nu);
            K = (M' * M + lambda * I)\M';
            Ku = K(1, :) * MP;
            Ke = sum(K(1, :));
            
            for k=12:kk
            
                y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));
            
                e(k) = yzad(k) - y(k);
            
                deltauk = Ke * e(k) - Ku * deltaupk';
            
                for n=D-1:-1:2
                    deltaupk(n) = deltaupk(n-1);
                end
            
                deltaupk(1) = deltauk;
            
                u(k) = u(k-1) + deltauk;
            
                duk = u(k) - u(k-1);
                if abs(duk) > du_max
                    if duk > 0
                        u(k) = u(k-1) + du_max;
                    else
                        u(k) = u(k-1) - du_max;
                    end
                end
                u(k) = max(min(u(k), u_max), u_min);
            
                wyu(k) = u(k);
                wyy(k) = y(k);
            end
            
            E_dmc = sum(e.^2);
  
            if E_dmc < best_E
                best_E = E_dmc;
                best_N = N;
                best_Nu = Nu;
                best_lambda = lambda;
            end

        end
    end
end
display(best_N)
display(best_Nu)
display(best_lambda)
display(best_E)

end

