% Part F2 stats from simulation_data.csv: harmonic analysis of Fx and Fy over the last period t = 1 ... 2 (21 points)
% Fits a constant plus the first and second harmonics of sin(2*pi*t), with t' = t - 1 and w = 2*pi, and writes the Fy phase as A cos(w t' + th) relative to its quasi-steady response of the F1 steady run at Omega1 = +10
% Output: a summary table (mean, 1x and 2x amplitudes, Fy lag) plus the remaining values quoted in Part F2

clear; close all; clc;

FXS = -1.9485;  FYS = -5.5283;          %F1 steady values at Omega1 = +10

%% Load data and select the last period
D = readtable('simulation_data.csv');
t = D.t;  w = 2*pi;

in = t >= 1 - 1e-9;   %last period: 21 points
tp = t(in) - 1;         %time within the period, 0 ... 1
M = [ones(size(tp)), cos(w*tp), sin(w*tp), cos(2*w*tp), sin(2*w*tp)];  %fit matrix: constant, cos/sin at w and 2w

%% Harmonic fit of both signals
c = [M \ D.Fx(in), M \ D.Fy(in)]';   %fit coefficients
amp1 = hypot(c(:,2), c(:,3));  %1x amplitude
amp2 = hypot(c(:,4), c(:,5));  %2x amplitude

% Fy phase, written as A cos(w t' + th); the quasi-steady reference is
% Fy_qs = FYS sin(w t') = |FYS| cos(w t' + 90 deg)   (FYS < 0)
lagFy = 90 - atan2(-c(2,3), c(2,2))*180/pi; %positive: Fy lags its quasi-steady response

%% Summary: mean and harmonic amplitudes plus the Fy lag
res = table(c(:,1), amp1, amp2, [NaN; lagFy], 'VariableNames', ...
    {'mean', 'amp1x', 'amp2x', 'lag_deg'}, 'RowNames', {'Fx', 'Fy'});
disp(res)

%% Remaining values quoted in Part F2
fprintf('quasi-steady from F1: Fx mean %.3f, Fx 2x amp %.3f, Fy 1x amp %.3f\n', ...
        FXS/2, abs(FXS)/2, abs(FYS));
fprintf('simulated / quasi-steady: %.2f, %.2f, %.2f\n', ...
        c(1,1)/(FXS/2), amp2(1)/(abs(FXS)/2), amp1(2)/abs(FYS));
fprintf('at Omega1 = 0 (t = 1): Fy %+.3f\n', D.Fy(t >= 1-1e-9 & t <= 1+1e-9)/FYS);

%% Half-period check: Fx repeats after half a period (2x frequency)
h1 = tp <= 0.5 - 1e-9;
m  = h1 & tp >= 0.05 - 1e-9; %avoid extrapolation at t' = 0
fx = D.Fx(in);
fprintf('half-period repeat of Fx: %.4f\n', ...
        max(abs(interp1(tp(~h1) - 0.5, fx(~h1), tp(m)) - fx(m))));
