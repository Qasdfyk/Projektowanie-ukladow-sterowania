function [best_Kr, best_Ti, best_Td] = optimize_pid()
Tp = 0.5;
best_E = inf;
Upp = 0.5;
Ypp = 4;
u_max = 0.7;
u_min = 0.3;



Kr_values = linspace(0, 2, 500);
Ti_values = linspace(0, 5, 500);
Td_values = linspace(0, 5, 500);

for Kr = Kr_values 
    for Ti = Ti_values
        for Td = Td_values 
            r0 = Kr * (1 + Tp / (2 * Ti) + Td / Tp);
            r1 = Kr * (-1 + Tp / (2 * Ti) - 2 * Td / Tp);
            r2 = Kr * (Td / Tp);
            
            du_max = 0.05;
            
            kk = 500;
            u = Upp * ones(1, kk);
            % u = max(min(u, u_max), u_min);
            y = Ypp * ones(1, kk);
            yzad(1:9) = 4;
            yzad(10:180) = 4.3;
            yzad(181:350) = 3.7;
            yzad(351:kk) = 4;
            e = zeros(1, kk);
            
            for k = 12:kk
            y(k) = symulacja_obiektu1y_p1(u(k-10), u(k-11), y(k-1), y(k-2));
            e(k) = yzad(k) - y(k) ;
            u(k) = r2*e(k-2) + r1*e(k-1) + r0*e(k) + u(k-1);
            
            duk = u(k) - u(k-1);
            if abs(duk) > du_max
                if duk > 0
                    u(k) = u(k-1) + du_max;
                else
                    u(k) = u(k-1) - du_max;
                end
            end
            u(k) = max(min(u(k), u_max), u_min);
            end
            
            E_pid = sum(e.^2);
            if E_pid < best_E
                best_E = E_pid;
                best_Kr = Kr;
                best_Ti = Ti;
                best_Td = Td;
            end

        end
    end
end
display(best_Kr)
display(best_Ti)
display(best_Td)
display(best_E)
