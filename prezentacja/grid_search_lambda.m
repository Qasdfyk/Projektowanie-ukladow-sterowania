function best_lambda = grid_search_lambda(psi_values, s)
    % Funkcja do znajdowania najlepszych lambda_values metodą grid search
    % psi_values: stałe wartości psi_values
    % s: struktura lub inne dane potrzebne dla dmc_mimo_fun
    
    % Ustawienia zakresu
    range = logspace(log10(0.1), log10(10), 8); % Logarytmiczna siatka 20 punktów
    num_lambdas = 4; % Liczba wartości lambda
    
    % Przygotowanie kombinacji do testowania
    grid = all_combinations(range, num_lambdas);
    
    best_error = inf;
    best_lambda = [];
    
    % Iteracja po wszystkich kombinacjach
    for i = 1:size(grid, 1)
        lambda = grid(i, :);
        [~, ~, e] = dmc_mimo_fun(lambda, psi_values, s);
        current_error = e; % Suma błędu kwadratowego
        
        % Sprawdź, czy nowy wynik jest lepszy
        if current_error < best_error
            best_error = current_error;
            best_lambda = lambda;
        end
    end
end

function combinations = all_combinations(range, num_params)
    % Generuje wszystkie kombinacje dla podanego zakresu i liczby parametrów
    [C{1:num_params}] = ndgrid(range);
    combinations = cell2mat(cellfun(@(x) x(:), C, 'UniformOutput', false));
end
