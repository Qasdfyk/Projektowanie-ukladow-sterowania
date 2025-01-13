

for i = 1:length(deltaupk)
    fprintf('deltaupk[%d, %d] := %d;\n', 1, i-1, 0);
end

% D=30;
% N=10;
% Nu=3;
% 
% nu=2;
% ny=2;
% 
% s = zeros(ny, nu, D);
% 
% s(1, 1, :) = s11(1:10:300);
% s(1, 2, :) = s12(1:10:300);
% s(2, 1, :) = s21(1:10:300);
% s(2, 2, :) = s22(1:10:300);
% 
% lambda_values = [1, 1];
% psi_values = [1, 1];
% 
% diagonal_vector = repmat(lambda_values, 1, Nu);
% lambda = diag(diagonal_vector);
% 
% diagonal_vector = repmat(psi_values, 1, N);
% psi = diag(diagonal_vector);
% 
% deltaupk = zeros(nu, D-1);
% 
% M = zeros(N*ny, Nu*nu);
% 
% for i=1:N
%     for j=1:Nu
%         if i>=j
%             M((i-1)*ny+1:i*ny, (j-1)*nu+1:j*nu) = s(:, :, i-j+1);
%         end
%     end
% end
% 
% MP = zeros(N*ny, (D-1)*nu);
% 
% for i=1:N
%     for j=1:D-1
%         if i+j<=D
%             MP((i-1)*ny+1:i*ny, (j-1)*nu+1:j*nu) = s(:, :, i+j)-s(:, :, j);
%         else
%             MP((i-1)*ny+1:i*ny, (j-1)*nu+1:j*nu) = s(:, :, D)-s(:, :, j);
%         end
%     end
% end
% 
% K = (M' * psi * M + lambda)\(M' * psi);
% Ke = zeros(nu, ny);
% for i=1:N
%     Ke = Ke + K(1:nu, (i-1)*ny+1:i*ny);
% end
% Ku = zeros(nu, nu, D-1);
% for i=1:D-1
%     Ku(:, :, i) = K(1:nu, :) * MP(:, (i-1)*nu+1:i*nu);
% end