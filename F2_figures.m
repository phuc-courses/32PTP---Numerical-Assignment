% Part F2 figures: forces on the cylinder during the time-dependent run
% Omega1(t) = 10*sin(2*pi*t) about Omega0 = 10, period P = 1.
%
% Reads simulation_data.csv (t = 0 ... 2 in steps of 0.05, columns t, Fx, Fy, T).
% Everything is normalised like in Part E:
%   Omega1/Omega0 = sin(2*pi*t)
%   Fx,steady = -1.9485, Fy,steady = -5.5283  (F1 steady run at Omega = +10)
% so the quasi-steady references become simple curves:
%   Fy/Fy,steady = Omega1/Omega0   (straight line)
%   Fx/Fx,steady = (Omega1/Omega0)^2   (parabola)
%
% The last period, t = 1 ... 2, is periodic, so its 21 points form closed
% curves. It feeds the main figure (forces versus Omega1/Omega0); the full
% run feeds the supporting time-series figure.
%
% Output: PNG (300 dpi) and vector PDF, saved in "Figures for F2".

clear; close all; clc;

% always draw in the light theme (the option exists from R2025b on)
try, set(groot,'DefaultFigureTheme','light'); catch, end

%% Load data and normalise
D = readtable('simulation_data.csv');
t = D.t;   % time, 0 ... 2
om = 10*sin(2*pi*t)/10;   % Omega1/Omega0 = sin(2*pi*t)
fxn = D.Fx/(-1.9485);   % Fx/Fx,steady
fyn = D.Fy/(-5.5283);   % Fy/Fy,steady

in = t >= 1 & t <= 2;  %last period: 21 points, curves close on themselves
tp = t(in);
omp = om(in);
fxp = fxn(in);
fyp = fyn(in);

blue = [0.00 0.35 0.78];  %colour for Fx
red  = [0.70 0.05 0.15];  %colour for Fy
grey = [0.35 0.35 0.35];  %colour for reference curves

% quick console check of the numbers quoted in the report
fprintf('points in last period: %d\n', nnz(in));
fprintf('Fx/Fx,steady: min %.3f  max %.3f  at Omega1/Omega0 = 0: %.3f\n', ...
        min(fxp), max(fxp), fxp(1));
fprintf('Fy/Fy,steady: min %.3f  max %.3f  at Omega1/Omega0 = 0: %.3f\n', ...
        min(fyp), max(fyp), fyp(1));
fprintf('closure gap |f(2)-f(1)|: Fx %.4f  Fy %.4f\n', ...
        abs(fxp(end)-fxp(1)), abs(fyp(end)-fyp(1)));

%% Main figure: Fx and Fy versus Omega1/Omega0 (last period)
fig1 = newfig(1000, 420);
tl   = tiledlayout(1,2, 'TileSpacing','compact', 'Padding','compact');
sgtitle(tl, '\Omega_0 = 10,  P = 1', 'FontSize', 11);

ref = -1:0.01:1;  %smooth x-values for the reference curves

% left panel: Fx
ax1 = nexttile(tl); hold(ax1,'on'); box(ax1,'on'); grid(ax1,'on');
ax1.GridAlpha = 0.3;  ax1.FontSize = 11;  ax1.LineWidth = 0.8;

h_ns = plot(ax1, omp, fxp, '-', 'Color', blue, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',5, ...
            'MarkerFaceColor','w', 'MarkerEdgeColor', blue);  %simulation
h_qs = plot(ax1, ref, ref.^2, '--', 'Color', grey, 'LineWidth', 1.0);  %quasi-steady: parabola
h_st = plot(ax1, [-1 1], [0 0], ':', 'Color', grey, 'LineWidth', 1.3); %Stokes: zero force

%filled marker at the start point t = 1
plot(ax1, omp(1), fxp(1), 'o', 'MarkerSize', 6, ...
     'MarkerFaceColor', blue, 'MarkerEdgeColor', blue);
arrows(omp, fxp, blue, 0.13, [3 9 19]);  %show the direction of travel

xlim(ax1, [-1.05 1.05]);  ylim(ax1, [-0.3 1.05]);
xticks(ax1, -1:0.5:1);   yticks(ax1, -0.2:0.2:1);
xlabel(ax1, '\Omega_1/\Omega_0');  ylabel(ax1, 'F_x/F_{x,steady}');
title(ax1, 'Navier-Stokes, F_x', 'FontSize', 12);
legend(ax1, [h_ns h_qs h_st], ...
       {'Navier-Stokes','quasi-steady','Stokes (predicted)'}, ...
       'Location','south', 'FontSize', 10);

% right panel: Fy
ax2 = nexttile(tl); hold(ax2,'on'); box(ax2,'on'); grid(ax2,'on');
ax2.GridAlpha = 0.3;  ax2.FontSize = 11;  ax2.LineWidth = 0.8;

h_ns2 = plot(ax2, omp, fyp, '-', 'Color', red, 'LineWidth', 1.5, ...
             'Marker','o', 'MarkerSize',5, ...
             'MarkerFaceColor','w', 'MarkerEdgeColor', red);   %simulation
h_qs2 = plot(ax2, ref, ref, '--', 'Color', grey, 'LineWidth', 1.0);  %quasi-steady = Stokes: line

% filled marker at the start point t = 1
plot(ax2, omp(1), fyp(1), 'o', 'MarkerSize', 6, ...
     'MarkerFaceColor', red, 'MarkerEdgeColor', red);
arrows(omp, fyp, red, 0.15, [3 9 19]);

xlim(ax2, [-1.05 1.05]);  ylim(ax2, [-1.15 1.15]);
xticks(ax2, -1:0.5:1);   yticks(ax2, -1:0.5:1);
xlabel(ax2, '\Omega_1/\Omega_0');  ylabel(ax2, 'F_y/F_{y,steady}');
title(ax2, 'Navier-Stokes, F_y', 'FontSize', 12);
legend(ax2, [h_ns2 h_qs2], {'Navier-Stokes','quasi-steady / Stokes'}, ...
       'Location','northwest', 'FontSize', 10);

%% Supporting figure: time series, analysed period t = 1 ... 2 shaded
fig2 = newfig(900, 640);
tl2  = tiledlayout(2,1, 'TileSpacing','compact', 'Padding','compact');

% top: Omega1/Omega0 and Fx
axT = nexttile(tl2); hold(axT,'on'); box(axT,'on'); grid(axT,'on');
axT.GridAlpha = 0.3;  axT.FontSize = 11;  axT.LineWidth = 0.8;
h_o1 = plot(axT, t, om,  '-', 'Color', blue, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, ...
            'MarkerFaceColor','w', 'MarkerEdgeColor', blue);
h_f1 = plot(axT, t, fxn, '-', 'Color', red,  'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, ...
            'MarkerFaceColor','w', 'MarkerEdgeColor', red);
xlim(axT, [0 2]);  ylim(axT, [-1.15 1.15]);
xticks(axT, 0:0.25:2);  yticks(axT, -1:0.5:1);
ylabel(axT, 'F_x/F_{x,steady}');
legend(axT, [h_o1 h_f1], {'\Omega_1/\Omega_0','F_x/F_{x,steady}'}, ...
       'Location','northeast', 'FontSize', 10, 'AutoUpdate','off');
shade(axT, 1, 2); %highlight the analysed period

% bottom: Omega1/Omega0 and Fy
axB = nexttile(tl2); hold(axB,'on'); box(axB,'on'); grid(axB,'on');
axB.GridAlpha = 0.3;  axB.FontSize = 11;  axB.LineWidth = 0.8;
h_o2 = plot(axB, t, om,  '-', 'Color', blue, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, ...
            'MarkerFaceColor','w', 'MarkerEdgeColor', blue);
h_f2 = plot(axB, t, fyn, '-', 'Color', red,  'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, ...
            'MarkerFaceColor','w', 'MarkerEdgeColor', red);
xlim(axB, [0 2]);  ylim(axB, [-1.15 1.15]);
xticks(axB, 0:0.25:2);  yticks(axB, -1:0.5:1);
xlabel(axB, 'Time');  ylabel(axB, 'F_y/F_{y,steady}');
legend(axB, [h_o2 h_f2], {'\Omega_1/\Omega_0','F_y/F_{y,steady}'}, ...
       'Location','northeast', 'FontSize', 10, 'AutoUpdate','off');
shade(axB, 1, 2);

%% Export
% PNG at 300 dpi for quick viewing, vector PDF for the LaTeX report
out = 'Figures for F2';
if ~exist(out, 'dir'), mkdir(out); end
exportgraphics(fig1, fullfile(out,'F2_main_forces.png'), 'Resolution', 300);
exportgraphics(fig1, fullfile(out,'F2_main_forces.pdf'), 'ContentType','vector');
exportgraphics(fig2, fullfile(out,'F2_timeseries.png'),  'Resolution', 300);
exportgraphics(fig2, fullfile(out,'F2_timeseries.pdf'),  'ContentType','vector');
fprintf('figures exported to "%s"\n', out);

%% Local functions

% White figure of w-by-h pixels in the light theme.
function fig = newfig(w, h)
    try
        fig = figure('Color','w', 'Units','pixels', ...
                     'Position',[80 80 w h], 'Theme','light');
    catch                       % older MATLAB: no 'Theme' option
        fig = figure('Color','w', 'Units','pixels', 'Position',[80 80 w h]);
    end
end

% Draws small arrowheads pointing along the curve direction.
% x, y: points of the (closed) curve
% c: arrow colour
% L: arrow length in axis units
% idx: which points get an arrow
function arrows(x, y, c, L, idx)
    n = numel(x);
    for k = idx
        % direction from the two neighbouring points (wraps around the seam)
        i0 = mod(k-2, n) + 1;
        i1 = mod(k,   n) + 1;
        dx = x(i1) - x(i0);
        dy = y(i1) - y(i0);
        d  = hypot(dx, dy);
        quiver(x(k), y(k), dx/d*L, dy/d*L, 0, 'Color', c, ...
               'LineWidth', 1.1, 'MaxHeadSize', 0.7, ...
               'AutoScale', 'off', 'ShowArrowHead', 'on');
    end
end

% Shades the strip between x0 and x1 in very light gray, behind the curves.
function shade(ax, x0, x1)
    yl = ylim(ax);
    p  = patch(ax, [x0 x1 x1 x0], [yl(1) yl(1) yl(2) yl(2)], ...
               [0.45 0.45 0.45], 'FaceAlpha', 0.15, 'EdgeColor', 'none');
    uistack(p, 'bottom');       % move the patch behind the plotted curves
end
