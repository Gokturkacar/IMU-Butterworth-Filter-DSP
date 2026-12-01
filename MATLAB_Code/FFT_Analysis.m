Data_Import;

%% Frequency Vectors

Nc = length(xc);
Nn = length(xn);

fc = (0:Nc/2)*fs/Nc;
fn = (0:Nn/2)*fs/Nn;

%% FFT Analysis - Motor OFF - X Axis

% Remove DC component
xc_ac = xc - mean(xc);

% FFT calculation
Xc = fft(xc_ac);

% Magnitude spectrum
Mc = 2*abs(Xc(1:Nc/2+1))/Nc;

% DC and Nyquist correction
Mc([1 end]) = Mc([1 end])/2;

% Plot
figure;
plot(fc,Mc,'b');

title('Motor Off - X Axis FFT');
xlabel('Frequency (Hz)');
ylabel('Magnitude (g)');
xlim([0 fs/2]);
grid on;

%% FFT Analysis - Motor OFF - Y Axis

% Remove DC component
yc_ac = yc - mean(yc);

% FFT calculation
Yc = fft(yc_ac);

% Magnitude spectrum
Myc = 2*abs(Yc(1:Nc/2+1))/Nc;

% DC and Nyquist correction
Myc([1 end]) = Myc([1 end])/2;

% Plot
figure;
plot(fc,Myc,'b');

title('Motor Off - Y Axis FFT');
xlabel('Frequency (Hz)');
ylabel('Magnitude (g)');
xlim([0 fs/2]);
grid on;

%% FFT Analysis - Motor OFF - Z Axis

% Remove DC component
zc_ac = zc - mean(zc);

% FFT calculation
Zc = fft(zc_ac);

% Magnitude spectrum
Mzc = 2*abs(Zc(1:Nc/2+1))/Nc;

% DC and Nyquist correction
Mzc([1 end]) = Mzc([1 end])/2;

% Plot
figure;
plot(fc,Mzc,'b');

title('Motor Off - Z Axis FFT');
xlabel('Frequency (Hz)');
ylabel('Magnitude (g)');
xlim([0 fs/2]);
grid on;

%% FFT Analysis - Motor ON - X Axis

% Remove DC component
xn_ac = xn - mean(xn);

% FFT calculation
Xn = fft(xn_ac);

% Magnitude spectrum
Mn = 2*abs(Xn(1:Nn/2+1))/Nn;

% DC and Nyquist correction
Mn([1 end]) = Mn([1 end])/2;

% Plot
figure;
plot(fn,Mn,'r');

title('Motor On - X Axis FFT');
xlabel('Frequency (Hz)');
ylabel('Magnitude (g)');
xlim([0 fs/2]);
grid on;

%% FFT Analysis - Motor ON - Y Axis

% Remove DC component
yn_ac = yn - mean(yn);

% FFT calculation
Yn = fft(yn_ac);

% Magnitude spectrum
Myn = 2*abs(Yn(1:Nn/2+1))/Nn;

% DC and Nyquist correction
Myn([1 end]) = Myn([1 end])/2;

% Plot
figure;
plot(fn,Myn,'r');

title('Motor On - Y Axis FFT');
xlabel('Frequency (Hz)');
ylabel('Magnitude (g)');
xlim([0 fs/2]);
grid on;

%% FFT Analysis - Motor ON - Z Axis

% Remove DC component
zn_ac = zn - mean(zn);

% FFT calculation
Zn = fft(zn_ac);

% Magnitude spectrum
Mzn = 2*abs(Zn(1:Nn/2+1))/Nn;

% DC and Nyquist correction
Mzn([1 end]) = Mzn([1 end])/2;

% Plot
figure;
plot(fn,Mzn,'r');

title('Motor On - Z Axis FFT');
xlabel('Frequency (Hz)');
ylabel('Magnitude (g)');
xlim([0 fs/2]);
grid on;