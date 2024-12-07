% Algorytm genetyczny do optymalizacji nastaw PID w MATLAB

% Parametry algorytmu genetycznego
pop_size = 50;           % Liczba osobników w populacji
num_generations = 200;   % Liczba pokoleń
mutation_rate = 0.2;     % Prawdopodobieństwo mutacji
k_bounds = [0.01, 1];      % Granice dla Kp
Ti_bounds = [0.1, 10];   % Granice dla Ti
Td_bounds = [0.01, 5];   % Granice dla Td

% Funkcja celu
error_function = @(params) fuzzypid(params(1), params(2), params(3));

% Inicjalizacja populacji
population = [rand(pop_size, 1) * diff(k_bounds) + k_bounds(1), ...
              rand(pop_size, 1) * diff(Ti_bounds) + Ti_bounds(1), ...
              rand(pop_size, 1) * diff(Td_bounds) + Td_bounds(1)
              ];

% Główna pętla algorytmu genetycznego
for gen = 1:num_generations
    % Obliczenie dopasowania
    fitness = zeros(pop_size, 1);
    for i = 1:pop_size
        fitness(i) = error_function(population(i, :));
    end

    % Selekcja - turniej
    new_population = zeros(size(population));
    for i = 1:pop_size
        candidates = randperm(pop_size, 2);
        if fitness(candidates(1)) < fitness(candidates(2))
            new_population(i, :) = population(candidates(1), :);
        else
            new_population(i, :) = population(candidates(2), :);
        end
    end

    % Krzyżowanie
    for i = 1:2:pop_size-1
        if rand < 0.8 % prawdopodobieństwo krzyżowania
            alpha = rand();
            parent1 = new_population(i, :);
            parent2 = new_population(i+1, :);
            new_population(i, :) = alpha * parent1 + (1 - alpha) * parent2;
            new_population(i+1, :) = alpha * parent2 + (1 - alpha) * parent1;
        end
    end

    % Mutacja
for i = 1:pop_size
    if rand < mutation_rate
        % Dodanie niewielkiej mutacji do aktualnych parametrów
        new_population(i, :) = new_population(i, :) + mutation_scale * [...
            (rand - 0.5) * diff(k_bounds), ...
            (rand - 0.5) * diff(Ti_bounds), ...
            (rand - 0.5) * diff(Td_bounds)];
        
        % Ograniczenie wartości do podanych zakresów
        new_population(i, 1) = min(max(new_population(i, 1), k_bounds(1)), k_bounds(2));
        new_population(i, 2) = min(max(new_population(i, 2), Ti_bounds(1)), Ti_bounds(2));
        new_population(i, 3) = min(max(new_population(i, 3), Td_bounds(1)), Td_bounds(2));
    end
end

    % Aktualizacja populacji
    population = new_population;

    % Wyświetlanie postępu
    best_fitness = min(fitness);
    disp(['Generacja ', num2str(gen), ': Najlepsza funkcja celu = ', num2str(best_fitness)]);
end

% Wynik optymalizacji
[~, best_idx] = min(fitness);
best_params = population(best_idx, :);
disp('Optymalne nastawy PID:');
disp(['Kp = ', num2str(best_params(1)), ', Ti = ', num2str(best_params(2)), ', Td = ', num2str(best_params(3))]);
