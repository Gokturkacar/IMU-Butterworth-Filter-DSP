clear;
clc;
close all;

% Sampling frequency
fs = 800;

% Load IMU data
clean = readtable('imu1_raw_temiz_FFT_kesintisiz.csv');
noisy = readtable('imu1_raw_titresimli_FFT_kesintisiz.csv');

size(clean)
size(noisy)

%% Acceleration data

xc = clean.imu1_ax_g;
yc = clean.imu1_ay_g;
zc = clean.imu1_az_g;

xn = noisy.imu1_ax_g;
yn = noisy.imu1_ay_g;
zn = noisy.imu1_az_g;

%% Time vectors

tc = (0:length(xc)-1)/fs;
tn = (0:length(xn)-1)/fs;