function dmcc(response)
    s=response;
    addpath('D:\SerialCommunication'); % add a path to the functions
    initSerialControl COM7 % initialise com port
    fileID = fopen("dmc2.txt", 'w');
    D=length(s);
    N=50;
    Nu=10;
    lambda = 1;
    yzad = 45;
    ukm1 = 0;

    deltaupk = zeros(1, D-1);
    
    M = zeros(N, Nu);

    for i=1:N
        for j=1:Nu
            if i>=j
                M(i, j) = s(i-j+1);
            end
        end
    end
    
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
    i=0;
    while(1)
        if i==400
            yzad=50
        end    
        i=i+1;
       % DMC


        %% obtaining measurements
        measurements = readMeasurements(1:7); % read measurements from 1 to 7
        measurements1 = readMeasurements(1);
        measurements5 = readMeasurements(5);
        %% processing of the measurements and new control values calculation
        y = measurements1;
        ek = yzad - y;

        deltauk = Ke * ek - Ku * deltaupk';
        
        for n=D-1:-1:2
            deltaupk(n) = deltaupk(n-1);
        end

        deltaupk(1) = deltauk;

        uk = ukm1 + deltauk;

        uk = max(min(uk, 100), 0);

        %% sending new values of control signals
        sendControls([ 1,5], ... send for these elements
                     [50, uk]);  % new corresponding control values
    %         sendControlsToG1AndDisturbance(28,0)

         text_y = num2str(measurements1);
         text_u = num2str(uk);
         text_e = num2str(ek);
         fprintf(fileID, text_u+" "+text_y+" "+text_e+"\n");

         ukm1 = uk;
         
         disp(text_u+" "+text_y+" "+text_e)
        %% synchronising with the control process
        waitForNewIteration(); % wait for new batch of measurements to be ready
    end
end