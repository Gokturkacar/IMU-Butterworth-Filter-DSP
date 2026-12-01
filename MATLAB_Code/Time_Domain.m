Data_Import;


%% X Axis

figure;

subplot(2,1,1);
plot(tc,xc);
title('Motor off X Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
xlim([0 tc(end)]);
grid on;

subplot(2,1,2);
plot(tn,xn);
title('Motor On X Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
xlim([0 tn(end)]);
grid on;

%% Y Axis

figure;

subplot(2,1,1);
plot(tc,yc);
title('Motor off Y Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
xlim([0 tc(end)]);
grid on;

subplot(2,1,2);
plot(tn,yn);
title('Motor On Y Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
xlim([0 tn(end)]);
grid on;

%% Z Axis

figure;

subplot(2,1,1);
plot(tc,zc);
title('Motor off Z Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
xlim([0 tc(end)]);
grid on;

subplot(2,1,2);
plot(tn,zn);
title('Motor On Z Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
xlim([0 tn(end)]);
grid on;
