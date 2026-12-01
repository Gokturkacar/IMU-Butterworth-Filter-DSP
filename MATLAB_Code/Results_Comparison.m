clear;
clc;
close all;

%% Load Filtered Data

load('Filtered_IMU.mat');

%% Time Domain Comparison

figure('Color','w');

% X Axis

subplot(3,1,1);

plot(t,x);
hold on;
plot(t,xf);

title('X Axis Comparison');
xlabel('Time (s)');
ylabel('Acceleration (g)');
legend('Raw','Filtered');
grid on;

% Y Axis

subplot(3,1,2);

plot(t,y);
hold on;
plot(t,yf);

title('Y Axis Comparison');
xlabel('Time (s)');
ylabel('Acceleration (g)');
legend('Raw','Filtered');
grid on;

% Z Axis

subplot(3,1,3);

plot(t,z);
hold on;
plot(t,zf);

title('Z Axis Comparison');
xlabel('Time (s)');
ylabel('Acceleration (g)');
legend('Raw','Filtered');
grid on;

%% Frequency Domain Comparison

fs = 800;
L = length(x);

% Frequency axis

f = (0:L/2)*fs/L;

% FFT of raw data

X = abs(fft(x-mean(x)))/L;
Y = abs(fft(y-mean(y)))/L;
Z = abs(fft(z-mean(z)))/L;

% FFT of filtered data

XF = abs(fft(xf-mean(xf)))/L;
YF = abs(fft(yf-mean(yf)))/L;
ZF = abs(fft(zf-mean(zf)))/L;

% Single-sided amplitude spectrum

X = X(1:L/2+1);
Y = Y(1:L/2+1);
Z = Z(1:L/2+1);

XF = XF(1:L/2+1);
YF = YF(1:L/2+1);
ZF = ZF(1:L/2+1);

X(2:end-1) = 2*X(2:end-1);
Y(2:end-1) = 2*Y(2:end-1);
Z(2:end-1) = 2*Z(2:end-1);

XF(2:end-1) = 2*XF(2:end-1);
YF(2:end-1) = 2*YF(2:end-1);
ZF(2:end-1) = 2*ZF(2:end-1);

%% Plot FFT Comparison

figure('Color','w');

% X Axis

subplot(3,1,1);

plot(f,X);
hold on;
plot(f,XF);

title('X Axis FFT Comparison');
xlabel('Frequency (Hz)');
ylabel('Amplitude (g)');
legend('Raw','Filtered');
xlim([0 200]);
grid on;

% Y Axis

subplot(3,1,2);

plot(f,Y);
hold on;
plot(f,YF);

title('Y Axis FFT Comparison');
xlabel('Frequency (Hz)');
ylabel('Amplitude (g)');
legend('Raw','Filtered');
xlim([0 200]);
grid on;

% Z Axis

subplot(3,1,3);

plot(f,Z);
hold on;
plot(f,ZF);

title('Z Axis FFT Comparison');
xlabel('Frequency (Hz)');
ylabel('Amplitude (g)');
legend('Raw','Filtered');
xlim([0 200]);
grid on;

%% Clean vs Filtered Data Comparison

% Import clean data

clean = readtable('imu1_raw_temiz_FFT_kesintisiz.csv');

tc = (clean.t_us-clean.t_us(1))/1e6;

xc = clean.imu1_ax_g;
yc = clean.imu1_ay_g;
zc = clean.imu1_az_g;

%% Plot Clean vs Filtered Data

figure('Color','w');

% X Axis

subplot(3,1,1);

plot(tc,xc);
hold on;
plot(t,xf);

title('(a) X Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
legend('Motor OFF','Filtered');

xlim([0 60]);
grid on;

% Y Axis

subplot(3,1,2);

plot(tc,yc);
hold on;
plot(t,yf);

title('(b) Y Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
legend('Motor OFF','Filtered');

xlim([0 60]);
grid on;

% Z Axis

subplot(3,1,3);

plot(tc,zc);
hold on;
plot(t,zf);

title('(c) Z Axis');
xlabel('Time (s)');
ylabel('Acceleration (g)');
legend('Motor OFF','Filtered');

xlim([0 60]);
grid on;

%% Numerical Results

% Exclude initial filter transient

idx = t >= 2;
idxc = tc >= 2;

% Standard deviation of clean data

STD_clean = [std(xc(idxc)) ...
    std(yc(idxc)) ...
    std(zc(idxc))];

% Standard deviation of raw data

STD_raw = [std(x(idx)) ...
    std(y(idx)) ...
    std(z(idx))];

% Standard deviation of filtered data

STD_filtered = [std(xf(idx)) ...
    std(yf(idx)) ...
    std(zf(idx))];

% Vibration reduction percentage

Reduction = ((STD_raw-STD_filtered)./STD_raw)*100;

%% Display Results

Axis = {'X';'Y';'Z'};

Results = table(Axis,STD_clean',STD_raw', ...
    STD_filtered',Reduction', ...
    'VariableNames',{'Axis','Clean_STD', ...
    'Raw_STD','Filtered_STD','Reduction_Percent'});

disp(Results);