function best_psi = grid_search_psi(lambda_values, s)
    % Funkcja do znajdowania najlepszych psi_values metodą grid search
    % lambda_values: stałe wartości lambda
    % s: struktura lub inne dane potrzebne dla dmc_mimo_fun
    
    % Ustawienia zakresu
    range = logspace(log10(0.1), log10(10), 8); % Logarytmiczna siatka 20 punktów
    num_psis = 3; % Liczba wartości psi
    
    % Przygotowanie kombinacji do testowania
    grid = all_combinations(range, num_psis);
    
    best_error = inf;
    best_psi = [];
    
    % Iteracja po wszystkich kombinacjach
    for i = 1:size(grid, 1)
        psi = grid(i, :);
        [~, ~, e] = dmc_mimo_fun(lambda_values, psi, s);
        current_error = e; % Suma błędu kwadratowego
        
        % Sprawdź, czy nowy wynik jest lepszy
        if current_error < best_error
            best_error = current_error;
            best_psi = psi;
        end
    end
end

function combinations = all_combinations(range, num_params)
    % Generuje wszystkie kombinacje dla podanego zakresu i liczby parametrów
    [C{1:num_params}] = ndgrid(range);
    combinations = cell2mat(cellfun(@(x) x(:), C, 'UniformOutput', false));
end
