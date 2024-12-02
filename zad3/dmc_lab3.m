function dmc_lab3(response1, response2, response3)
    s1=response1;
    s2=response2;
    s3=response3;
    addpath('D:\SerialCommunication'); % add a path to the functions
    initSerialControl COM4 % initialise com port
    fileID = fopen("dmc_lab3_rozmyty_test4.txt", 'w');
    D=300;
    N=40;
    Nu=20;
    lambda = 0.05;
    yzad = 34.5;
    ukm11 = 0;
    ukm12 = 0;
    ukm13 = 0;

    deltaupk1 = zeros(1, D-1);
    deltaupk2 = zeros(1, D-1);
    deltaupk3 = zeros(1, D-1);
    
    M1 = zeros(N, Nu);
    M2 = zeros(N, Nu);
    M3 = zeros(N, Nu);

    for i=1:N
        for j=1:Nu
            if i>=j
                M1(i, j) = s1(i-j+1);
            end
        end
    end
     for i=1:N
        for j=1:Nu
            if i>=j
                M2(i, j) = s2(i-j+1);
            end
        end
     end
     for i=1:N
        for j=1:Nu
            if i>=j
                M3(i, j) = s3(i-j+1);
            end
        end
    end
    
    MP1 = zeros(N, D-1);
    MP2 = zeros(N, D-1);
    MP3 = zeros(N, D-1);

    for i=1:N
        for j=1:D-1
            if i+j<=D
                MP1(i, j) = s1(i+j)-s1(j);
            else
                MP1(i, j) = s1(D)-s1(j);
            end
        end
    end
    for i=1:N
        for j=1:D-1
            if i+j<=D
                MP2(i, j) = s2(i+j)-s2(j);
            else
                MP2(i, j) = s2(D)-s2(j);
            end
        end
    end
    for i=1:N
        for j=1:D-1
            if i+j<=D
                MP3(i, j) = s3(i+j)-s3(j);
            else
                MP3(i, j) = s3(D)-s3(j);
            end
        end
    end

    % obliczenie parametrów regulatora

    I = eye(Nu);
    K1 = (M1' * M1 + lambda * I)\M1';
    Ku1 = K1(1, :) * MP1;
    Ke1 = sum(K1(1, :));
    K2 = (M2' * M2 + lambda * I)\M2';
    Ku2 = K2(1, :) * MP2;
    Ke2 = sum(K2(1, :));
    K3 = (M3' * M3 + lambda * I)\M3';
    Ku3 = K3(1, :) * MP3;
    Ke3 = sum(K3(1, :));
    i=0;
   w1 = 0.60;
            w2 = 0.27;
                w3 = 0.13;
      % Prepare arrays to store data for plotting
    iterations = [];
    yzad_values = [];
    y_values = [];
    while(1)
        if i == 200
            yzad = 39.5;
        end
        if i == 400
            yzad = 49.5;
        end
        if i == 600
            yzad = 34.5;
        end
        i = i + 1;
       % DMC


        %% obtaining measurements
        measurements = readMeasurements(1:7); % read measurements from 1 to 7
        measurements1 = readMeasurements(1);
        measurements5 = readMeasurements(5);
        %% processing of the measurements and new control values calculation
        y = measurements1;
        ek = yzad - y;

        deltauk1 = Ke1 * ek - Ku1 * deltaupk1';
        
        for n=D-1:-1:2
            deltaupk1(n) = deltaupk1(n-1);
        end

        deltaupk1(1) = deltauk1;

        uk1 = ukm11 + deltauk1;
        
        deltauk2 = Ke2 * ek - Ku2 * deltaupk2';
        
        for n=D-1:-1:2
            deltaupk2(n) = deltaupk2(n-1);
        end

        deltaupk2(1) = deltauk2;

        uk2 = ukm12 + deltauk2;
        
        deltauk3 = Ke3 * ek - Ku3 * deltaupk3';
        
        for n=D-1:-1:2
            deltaupk3(n) = deltaupk3(n-1);
        end

        deltaupk3(1) = deltauk3;

        uk3 = ukm13 + deltauk3;

        
        
        
        if y <= 40 
              w1 = 0.70;
            w2 = 0.27;
                w3 = 0.03;
        elseif y <= 46
             w1 = 0.1;
             w2 = 0.8;
             w3 = 0.1;
        elseif y <= 100 
            w1 = 0;
            w2 = 0.8;
            w3 = 0.2;
        end
        
        uk = w1 * uk1 + w2 * uk2 + w3 * uk3; 
        uk1 = max(min(uk1, 100), 0);
        uk2 = max(min(uk2, 100), 0);
        uk3 = max(min(uk3, 100), 0);
        uk = max(min(uk, 100), 0);
        %% sending new values of control signals
        sendControls(1, 50); % Send for these elements
        sendNonlinearControls(uk); % New corresponding control values
    
        iterations = [iterations, i];
        yzad_values = [yzad_values, yzad];
        y_values = [y_values, y];
        
        % Plotting the values on live plot
        
        plot(iterations, yzad_values, 'r', 'LineWidth', 1.5); % Plot yzad in red
        hold on;
        plot(iterations, y_values, 'b', 'LineWidth', 1.5); % Plot y in blue
        legend('yzad', 'y');
        drawnow; % Update the plot in real-time
        hold off;

        text_y = num2str(measurements1);
        text_u = num2str(uk);
        text_e = num2str(ek);
        text_yzad = num2str(yzad);
        text_i = num2str(i);
        fprintf(fileID, text_u+" "+text_y+" "+text_e+" "+text_yzad+"\n");

         ukm11 = uk1;
         ukm12 = uk2;
         ukm13 = uk3;
          disp(text_u+" "+text_y+" "+text_e+" "+text_yzad+" "+text_i);
        %% synchronising with the control process
        waitForNewIteration(); % wait for new batch of measurements to be ready
    end
end