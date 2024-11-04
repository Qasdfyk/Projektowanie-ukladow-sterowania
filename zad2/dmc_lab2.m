function dmc_lab2(response_u, response_z)
    s=response_u;
    s_z = response_z;
    addpath('D:\SerialCommunication'); % add a path to the functions
    initSerialControl COM7 % initialise com port
    fileID = fopen("dmc3.txt", 'w');
    Dz=length(s_z);
    D=length(s);
    N=50;
    Nu=10;
    lambda = 1;
    yzad = 45;
    ukm1 = 0;
    zkm1 = 0;
    Z=0;

    deltaupk = zeros(1, D-1);
    deltazk = zeros(1, Dz);
    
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
    
    MP_z = zeros(N, Dz);

    for i=1:N
        for j=1:Dz
            if j == 1
                MP_z(i, j) = s_z(i);
            elseif i+j-1<=Dz
                MP_z(i, j) = s_z(i+j-1)-s_z(j-1);
            else
                MP_z(i, j) = s_z(Dz)-s_z(j-1);
            end
        end
    end

    % obliczenie parametrów regulatora

    I = eye(Nu);
    K = (M' * M + lambda * I)\M';
    Ku = K(1, :) * MP;
    Kz = K(1, :) * MP_z;
    Ke = sum(K(1, :));
    i=0;
    while(1)
        if i==400
            yzad=50
        end
        
        if i==200
            Z=30;
        elseif i==600
            Z=15;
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

        zk = Z;

        for n=Dz:-1:2
            deltazk(n) = deltazk(n-1);
        end

        deltazk(1) = zk - zkm1;

        deltauk = Ke * ek - Ku * deltaupk'; % - Kz * deltazk'
        
        for n=D-1:-1:2
            deltaupk(n) = deltaupk(n-1);
        end

        deltaupk(1) = deltauk;

        uk = ukm1 + deltauk;

        uk = max(min(uk, 100), 0);

        %% sending new values of control signals
        sendControls([1], [50]); % W1
        sendControlsToG1AndDisturbance(uk, Z) % G1 (uk), Z

         text_y = num2str(measurements1);
         text_u = num2str(uk);
         text_e = num2str(ek);
         text_yzad = num2str(yzad);
         text_z = num2str(Z);
         text_i = num2str(i);
         fprintf(fileID, text_u+" "+text_y+" "+text_e+" "+text_yzad+" "+text_z+"\n");

         ukm1 = uk;
         zkm1 = zk;
         
         disp(text_u+" "+text_y+" "+text_e+" "+text_yzad+" "+text_z+" "+text_i)
        %% synchronising with the control process
        waitForNewIteration(); % wait for new batch of measurements to be ready
    end
end