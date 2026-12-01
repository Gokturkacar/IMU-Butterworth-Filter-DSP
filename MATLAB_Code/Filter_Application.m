clear;
clc;
close all;

%% Load Filter Coefficients

load('Filter_Coefficients.mat');

%% Import Vibration Data

data = readtable('imu1_raw_titresimli_FFT_kesintisiz.csv');

t = (data.t_us-data.t_us(1))/1e6;

x = data.imu1_ax_g;
y = data.imu1_ay_g;
z = data.imu1_az_g;

%% Apply Filter

% X axis

xf = filter(Y1_coeff,X1_coeff,x);
xf = filter(Y2_coeff,X2_coeff,xf);
xf = filter(Y3_coeff,X3_coeff,xf);

% Y axis

yf = filter(Y1_coeff,X1_coeff,y);
yf = filter(Y2_coeff,X2_coeff,yf);
yf = filter(Y3_coeff,X3_coeff,yf);

% Z axis

zf = filter(Y1_coeff,X1_coeff,z);
zf = filter(Y2_coeff,X2_coeff,zf);
zf = filter(Y3_coeff,X3_coeff,zf);

%% Save Filtered Data

save('Filtered_IMU.mat','t','x','y','z','xf','yf','zf');