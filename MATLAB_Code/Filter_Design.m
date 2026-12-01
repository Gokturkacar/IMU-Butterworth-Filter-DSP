clear;
clc;
close all;

%% Filter Specifications

fs = 800;

fp = 3;
fstop = 6;

Ap = 1;
As = 20;

%% Transition Bandwidth

BW = fstop - fp

%% Prewarping

T = 1/fs;

% Digital angular frequencies

wp = 2*pi*fp/fs;
ws = 2*pi*fstop/fs;

% Analog angular frequencies

Wp = (2/T)*tan(wp/2)
Ws = (2/T)*tan(ws/2)

%% Filter Order Calculation

N = log10((10^(As/10)-1)/(10^(Ap/10)-1)) ...
    / (2*log10(Ws/Wp))

N = ceil(N)

%% Cutoff Frequency Calculation

% Analog cutoff frequency

Wc = Wp/(10^(Ap/10)-1)^(1/(2*N))

% Digital cutoff frequency

fc = (fs/pi)*atan(Wc*T/2)

%% Analog Transfer Function

% Numerator

b_analog = Wc^5;

% Denominator sections

a1 = [1 0.6180*Wc Wc^2];

a2 = [1 1.6180*Wc Wc^2];

a3 = [1 Wc];

% Multiply denominator polynomials

a_analog = conv(conv(a1,a2),a3);

% Display coefficients

b_analog
a_analog

%% Bilinear Transformation

K = 2/T;

% First section

Y1_coeff = Wc^2*[1 2 1];

X1_coeff = [K^2+a1(2)*K+a1(3), ...
    -2*K^2+2*a1(3), ...
    K^2-a1(2)*K+a1(3)];

% Second section

Y2_coeff = Wc^2*[1 2 1];

X2_coeff = [K^2+a2(2)*K+a2(3), ...
    -2*K^2+2*a2(3), ...
    K^2-a2(2)*K+a2(3)];

% Third section

Y3_coeff = Wc*[1 1];

X3_coeff = [K+Wc Wc-K];

%% Normalization

Y1_coeff = Y1_coeff/X1_coeff(1);
X1_coeff = X1_coeff/X1_coeff(1);

Y2_coeff = Y2_coeff/X2_coeff(1);
X2_coeff = X2_coeff/X2_coeff(1);

Y3_coeff = Y3_coeff/X3_coeff(1);
X3_coeff = X3_coeff/X3_coeff(1);

%% Display Coefficients

format long g

Y1_coeff
X1_coeff

Y2_coeff
X2_coeff

Y3_coeff
X3_coeff

%% Digital Transfer Function

% Numerator coefficients

Y_coeff = conv(conv(Y1_coeff,Y2_coeff),Y3_coeff)

% Denominator coefficients

X_coeff = conv(conv(X1_coeff,X2_coeff),X3_coeff)

%% Impulse Response

% Number of samples

L = 800;

% Unit impulse signal

delta = zeros(1,L);
delta(1) = 1;

% Apply filter sections

h1 = filter(Y1_coeff,X1_coeff,delta);
h2 = filter(Y2_coeff,X2_coeff,h1);
h = filter(Y3_coeff,X3_coeff,h2);

% Sample index

n = 0:L-1;

% Plot impulse response

figure('Color','w');

stem(n,h,'.');

title('Impulse Response');
xlabel('Sample (n)');
ylabel('Amplitude');

grid on;
box on;

%% Magnitude Response

% Frequency range

f = 0:0.1:fs/2;

% Digital angular frequency

w = 2*pi*f/fs;

% z^(-1)

q = exp(-1j*w);

% First section

H1 = (Y1_coeff(1)+Y1_coeff(2)*q+Y1_coeff(3)*q.^2) ...
    ./ (X1_coeff(1)+X1_coeff(2)*q+X1_coeff(3)*q.^2);

% Second section

H2 = (Y2_coeff(1)+Y2_coeff(2)*q+Y2_coeff(3)*q.^2) ...
    ./ (X2_coeff(1)+X2_coeff(2)*q+X2_coeff(3)*q.^2);

% Third section

H3 = (Y3_coeff(1)+Y3_coeff(2)*q) ...
    ./ (X3_coeff(1)+X3_coeff(2)*q);

% Total frequency response

H = H1.*H2.*H3;

% Magnitude in dB

Magnitude = 20*log10(abs(H));

%% Phase Response

% Calculate phase in radians

Phase = angle(H);

% Remove phase discontinuities

Phase = unwrap(Phase);

% Convert radians to degrees

Phase = Phase*180/pi;

%% Filter Verification

% Find passband and stopband indices

[~,ip] = min(abs(f-fp));

[~,is] = min(abs(f-fstop));

% Calculate attenuation

Ap_actual = -Magnitude(ip);

As_actual = -Magnitude(is);

% Display results

fprintf('\n--- Filter Verification ---\n');

fprintf('Passband Attenuation: %.4f dB\n',Ap_actual);

fprintf('Stopband Attenuation: %.4f dB\n',As_actual);

%% Plot Magnitude and Phase Response

figure('Color','w');

%% (a) Magnitude Response

subplot(2,1,1);

plot(f,Magnitude, ...
    'Color',[0 0.32 0.65], ...
    'LineWidth',1.8);

hold on;

% Passband and stopband boundaries

xline(fp,'--k','LineWidth',0.8);

xline(fstop,'--k','LineWidth',0.8);

% Reference attenuation levels

yline(0,':k');

yline(-As,':k');

% Passband point

plot(fp,Magnitude(ip),'o', ...
    'MarkerFaceColor',[0.85 0.33 0.10], ...
    'MarkerEdgeColor',[0.85 0.33 0.10], ...
    'MarkerSize',6);

% Stopband point

plot(fstop,Magnitude(is),'o', ...
    'MarkerFaceColor',[0.85 0.33 0.10], ...
    'MarkerEdgeColor',[0.85 0.33 0.10], ...
    'MarkerSize',6);

% Passband point label

text(fp+0.2,Magnitude(ip)+3, ...
    sprintf('%.0f Hz, %.2f dB',fp,Magnitude(ip)), ...
    'FontName','Times New Roman', ...
    'FontSize',11);

% Stopband point label

text(fstop+0.2,Magnitude(is)+3, ...
    sprintf('%.0f Hz, %.2f dB',fstop,Magnitude(is)), ...
    'FontName','Times New Roman', ...
    'FontSize',11);

% Axis settings

title('(a) Magnitude Response');

xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');

xticks([0 2 3 4 6 8 10 12 14]);

yticks(-60:20:0);

xlim([0 15]);
ylim([-70 10]);

grid on;
box on;

set(gca,'FontName','Times New Roman', ...
    'FontSize',12, ...
    'GridAlpha',0.15);

%% (b) Phase Response

subplot(2,1,2);

plot(f,Phase, ...
    'Color',[0 0.32 0.65], ...
    'LineWidth',1.8);

title('(b) Phase Response');

xlabel('Frequency (Hz)');
ylabel('Phase (Degrees)');

xticks(0:2:14);

yticks(-450:90:0);

xlim([0 15]);
ylim([-450 10]);

grid on;
box on;

set(gca,'FontName','Times New Roman', ...
    'FontSize',12, ...
    'GridAlpha',0.15);

%% Pole-Zero Analysis

% Calculate poles

p1 = roots(X1_coeff);
p2 = roots(X2_coeff);
p3 = roots(X3_coeff);

poles = [p1; p2; p3];

% Calculate zeros

z1 = roots(Y1_coeff);
z2 = roots(Y2_coeff);
z3 = roots(Y3_coeff);

zeros_filter = [z1; z2; z3];

%% Region of Convergence (ROC)

% Calculate pole magnitudes

Pole_Magnitude = abs(poles);

% Maximum pole magnitude

ROC = max(Pole_Magnitude);

% Display results

fprintf('\n--- Pole-Zero Analysis ---\n');

disp('Poles:');
disp(poles);

disp('Zeros:');
disp(zeros_filter);

disp('Pole Magnitudes:');
disp(Pole_Magnitude);

fprintf('ROC: |z| > %.9f\n',ROC);

%% Stability Analysis

if ROC < 1
    disp('The causal filter is stable.');
else
    disp('The causal filter is unstable.');
end

%% Pole-Zero Diagram

figure('Color','w');

theta = 0:0.001:2*pi;

% Unit circle

plot(cos(theta),sin(theta),'--k', ...
    'LineWidth',1.2);

hold on;

% Zeros

plot(real(zeros_filter),imag(zeros_filter), ...
    'bo','MarkerSize',9,'LineWidth',1.5);

% Poles

plot(real(poles),imag(poles), ...
    'rx','MarkerSize',9,'LineWidth',1.5);

text(-1,0.1,'5 Zeros', ...
    'HorizontalAlignment','center');

title('Pole-Zero Diagram');

xlabel('Real Part');
ylabel('Imaginary Part');

legend('Unit Circle','Zeros','Poles', ...
    'Location','southwest');

axis equal;

xlim([-1.2 1.2]);
ylim([-1.2 1.2]);

grid on;
box on;

%% Zoomed Pole Diagram

figure('Color','w');

% Unit circle

plot(cos(theta),sin(theta),'--k', ...
    'LineWidth',1.2);

hold on;

% Poles

plot(real(poles),imag(poles), ...
    'rx','MarkerSize',10,'LineWidth',2);

title('Pole Locations - Zoomed View');

xlabel('Real Part');
ylabel('Imaginary Part');

legend('Unit Circle','Poles', ...
    'Location','northeast');

axis equal;

xlim([0.96 1.01]);
ylim([-0.04 0.04]);

xticks(0.96:0.01:1.01);
yticks(-0.04:0.01:0.04);

grid on;
box on;

%% Save Filter Coefficients

save('Filter_Coefficients.mat', ...
    'Y1_coeff','X1_coeff', ...
    'Y2_coeff','X2_coeff', ...
    'Y3_coeff','X3_coeff');