function MinimalWorkingExample()
    addpath('D:\SerialCommunication'); % add a path to the functions
    initSerialControl COM7 % initialise com port
    fileID = fopen("pid1skok.txt", 'w');
    Tp = 1;
    Kr = 35;
    Ti = 10;
    Td = 1.5;
    ukm1 = 26;
    ekm1 = 0;
    ekm2 = 0;
    yzad = 45;
    while(1)
       % PID
        r0 = Kr * (1 + Tp / (2 * Ti) + Td / Tp);
        r1 = Kr * (-1 + Tp / (2 * Ti) - 2 * Td / Tp);
        r2 = Kr * (Td / Tp);

        %% obtaining measurements
        measurements = readMeasurements(1:7); % read measurements from 1 to 7
        measurements1 = readMeasurements(1);
        measurements5 = readMeasurements(5);
        %% processing of the measurements and new control values calculation
        y = measurements1;
        ek = yzad - y;
        uk = r2*ekm2 + r1*ekm1 + r0*ek + ukm1;
           
        uk = max(min(uk, 100), 0);

        %% sending new values of control signals
        sendControls([ 1,5], ... send for these elements
                     [50, 26]);  % new corresponding control values
    %         sendControlsToG1AndDisturbance(28,0)

         text_y = num2str(measurements1);
         text_u = num2str(uk);
         text_e = num2str(ek);
         fprintf(fileID, text_u+" "+text_y+" "+text_e+"\n");

         ukm1 = uk;
         ekm2 = ekm1;
         ekm1 = ek;
         
         disp(text_u+" "+text_y+" "+text_e)
        %% synchronising with the control process
        waitForNewIteration(); % wait for new batch of measurements to be ready
    end
end