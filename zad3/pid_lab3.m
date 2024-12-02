function pid_lab3()
    addpath('D:\SerialCommunication'); % Add a path to the functions
    initSerialControl COM4 % Initialise com port
    fileID = fopen("pid_lab3_rozmyty1.txt", 'w');
    Tp = 1;
    
    Kr1 = 9;
    Ti1 = 50;
    Td1 = 0;
  
    Kr2 = 10;
    Ti2 = 50;
    Td2 = 0;
   
    Kr3 = 11;
    Ti3 = 50;
    Td3 = 0;
    
    
    ukm11 = 26;
    ukm12 = 26;
    ukm13 = 26;
    ekm1 = 0;
    ekm2 = 0;
    i = 0;
    yzad = 34.5;
    w1 = 0.90;
    w2 = 0.07;
    w3 = 0.03;
    
    % Create a figure for plotting
    figure;
    hold on; % Hold the plot to update it in each iteration
    xlabel('Iterations');
    ylabel('Values');
    title('PID Control: yzad vs y');
    grid on;
    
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
        

         
        % PID calculations
        r01 = Kr1 * (1 + Tp / (2 * Ti1) + Td1 / Tp);
        r11 = Kr1 * (-1 + Tp / (2 * Ti1) - 2 * Td1 / Tp);
        r21 = Kr1 * (Td1 / Tp);
        
        r02 = Kr2 * (1 + Tp / (2 * Ti2) + Td2 / Tp);
        r12 = Kr2 * (-1 + Tp / (2 * Ti2) - 2 * Td2 / Tp);
        r22 = Kr2 * (Td2 / Tp);
        
        r03 = Kr3 * (1 + Tp / (2 * Ti3) + Td3 / Tp);
        r13 = Kr3 * (-1 + Tp / (2 * Ti3) - 2 * Td3 / Tp);
        r23 = Kr3 * (Td3 / Tp);

        %% Obtaining measurements
        measurements = readMeasurements(1:7); % Read measurements from 1 to 7
        measurements1 = readMeasurements(1);
        
        %% Processing of the measurements and new control values calculation
        y = measurements1;
        
        if y <= 42 
              w1 = 0.90;
              w2 = 0.1;
              w3 = 0;
        elseif y <= 46
             w1 = 0.2;
             w2 = 0.7;
             
             w3 = 0.1;
        elseif y <= 100 
            w1 = 0;
            w2 = 0.1;
            w3 = 0.9;
        end
        ek = yzad - y;
        uk1 = r21*ekm2 + r11*ekm1 + r01*ek + ukm11;
        uk2 = r22*ekm2 + r12*ekm1 + r02*ek + ukm12;
        uk3 = r23*ekm2 + r13*ekm1 + r03*ek + ukm13;
        
        uk = w1 * uk1 + w2 * uk2 + w3 * uk3;
        
        uk1 = max(min(uk1, 100), 0);
        uk2 = max(min(uk2, 100), 0);
        uk3 = max(min(uk3, 100), 0);
        uk = max(min(uk, 100), 0);

        %% Sending new values of control signals
        sendControls(1, 50); % Send for these elements
        sendNonlinearControls(uk); % New corresponding control values

        % Store data for plotting
        iterations = [iterations, i];
        yzad_values = [yzad_values, yzad];
        y_values = [y_values, y];
        
        % Plotting the values on live plot
        plot(iterations, yzad_values, 'r', 'LineWidth', 1.5); % Plot yzad in red
        plot(iterations, y_values, 'b', 'LineWidth', 1.5); % Plot y in blue
        legend('yzad', 'y');
        drawnow; % Update the plot in real-time

        % Save data to file
        text_y = num2str(measurements1);
        text_u = num2str(uk);
        text_e = num2str(ek);
        text_yzad = num2str(yzad);
        text_i = num2str(i);
        fprintf(fileID, text_u+" "+text_y+" "+text_e+" "+text_yzad+"\n");

        ukm11 = uk1;
        ukm12 = uk2;
        ukm13 = uk3;
        
        ekm2 = ekm1;
        ekm1 = ek;
        
        disp(text_u+" "+text_y+" "+text_e+" "+text_yzad+" "+text_i)
        
        %% Synchronizing with the control process
        waitForNewIteration(); % Wait for new batch of measurements to be ready
    end
end
