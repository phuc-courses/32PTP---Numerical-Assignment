%F2_STATS  Harmonic analysis of the F2 time series over the last period.
% Fits each signal over t = 1 ... 2 with
%   f = c + a1 cos(w t') + b1 sin(w t') + a2 cos(2 w t') + b2 sin(2 w t'),
% with t' = t - 1 and w = 2*pi, and reports mean, harmonic amplitudes and
% phase shifts relative to the quasi-steady responses, plus periodicity
% checks. Prints the numbers quoted in Part F of the report.

clear; close all; clc;

FXS = -1.9485;  FYS = -5.5283;  TS = 4.6743;   % F1 steady values at Omega1 = +10

D = readtable('simulation_data.csv');
t = D.t;  w = 2*pi;

in = t >= 1 - 1e-9;                     % last period: 21 points
tp = t(in) - 1;                         % time within the period, 0 ... 1
M = [ones(size(tp)), cos(w*tp), sin(w*tp), cos(2*w*tp), sin(2*w*tp)];

sig = {'Fx', D.Fx(in); 'Fy', D.Fy(in); 'T ', D.T(in)};
fprintf('signal   mean       1x amp     2x amp\n');
c = zeros(3,5);  amp1 = zeros(3,1);  amp2 = zeros(3,1);
for i = 1:3
    c(i,:) = (M \ sig{i,2})';
    amp1(i) = hypot(c(i,2), c(i,3));
    amp2(i) = hypot(c(i,4), c(i,5));
    fprintf('%s    %9.4f  %9.4f  %9.4f\n', sig{i,1}, c(i,1), amp1(i), amp2(i));
end

% phases, all written as A cos(k w t' + th); the quasi-steady references are
%   Fy_qs = FYS sin(w t')  = |FYS| cos(w t' + 90 deg)   (FYS < 0)
%   T_qs  = TS  sin(w t')  =  TS  cos(w t' - 90 deg)    (TS  > 0)
%   Fx_qs 2x part = -(FXS/2) cos(2 w t') = |FXS|/2 cos(2 w t')   (phase 0)
thFy  = atan2(-c(2,3), c(2,2));         % Fy 1x as A cos(w t' + th)
thT   = atan2(-c(3,3), c(3,2));         % T  1x as A cos(w t' + th)
thFx2 = atan2(-c(1,5), c(1,4));         % Fx 2x as A cos(2 w t' + th)
lagFy  = 90 - thFy*180/pi;              % > 0: lags the quasi-steady response
leadT  = thT*180/pi + 90;               % > 0: leads the quasi-steady response
lagFx2 = -thFx2*180/pi;                 % > 0: lags the quasi-steady shape
fprintf('\nFy 1x: lag  %5.1f deg = %.3f time units\n', lagFy, lagFy/360);
fprintf('T  1x: lead %5.1f deg = %.3f time units\n', leadT, leadT/360);
fprintf('Fx 2x: lag  %5.1f deg = %.3f time units\n', lagFx2, lagFx2/720);

% comparison with the quasi-steady expectation from F1
fprintf('\nquasi-steady (from F1): Fx mean %.3f, Fx 2x amp %.3f, Fy 1x amp %.3f\n', ...
        FXS/2, abs(FXS)/2, abs(FYS));
fprintf('simulated / quasi-steady: Fx mean %4.2f, Fx 2x amp %4.2f, Fy 1x amp %4.2f\n', ...
        c(1,1)/(FXS/2), amp2(1)/(abs(FXS)/2), amp1(2)/abs(FYS));

% ranges, physical and normalised by the signed steady values at Omega = +10
fprintf('\nFx range: %+.3f ... %+.3f   (norm: %+.3f ... %+.3f)\n', ...
        min(sig{1,2}), max(sig{1,2}), min(sig{1,2}/FXS), max(sig{1,2}/FXS));
fprintf('Fy range: %+.3f ... %+.3f   (norm: %+.3f ... %+.3f)\n', ...
        min(sig{2,2}), max(sig{2,2}), min(sig{2,2}/FYS), max(sig{2,2}/FYS));
fprintf('Fx/Fx,s and Fy/Fy,s at Omega1 = 0 (t = 1): %.3f, %.3f\n', ...
        D.Fx(t >= 1-1e-9 & t <= 1+1e-9)/FXS, D.Fy(t >= 1-1e-9 & t <= 1+1e-9)/FYS);

% periodicity within the last period: Fx repeats after half a period (2x
% frequency), Fy and T change sign (1x frequency)
h1 = tp <= 0.5 - 1e-9;
m  = h1 & tp >= 0.05 - 1e-9;            % avoid extrapolation at t' = 0
s  = [+1; -1; -1];
fprintf('\nhalf-period check, max |f(t+0.5) - s f(t)| with s = +1 (Fx), -1 (Fy, T):\n');
for i = 1:3
    d = interp1(tp(~h1) - 0.5, sig{i,2}(~h1), tp(m)) - s(i)*sig{i,2}(m);
    fprintf('  %s: %.4f\n', strtrim(sig{i,1}), max(abs(d)));
end

% start-up transient: settled part of the first period versus the second period
idx   = find(t >= 0.5 - 1e-9 & t <= 1 - 1e-9);      % t = 0.5 ... 0.95
shift = round(1/(t(2) - t(1)));                     % points per period
fprintf('start-up check, max |f(t+1) - f(t)| for t = 0.5 ... 0.95:\n');
for i = 1:3
    full = D.(strtrim(sig{i,1}));
    d = full(idx + shift) - full(idx);
    fprintf('  %s: %.4f\n', strtrim(sig{i,1}), max(abs(d)));
end
fprintf('initial rest: Fy(1) - Fy(0) = %.3f\n', ...
        D.Fy(t >= 1-1e-9 & t <= 1+1e-9) - D.Fy(t <= 1e-9));
