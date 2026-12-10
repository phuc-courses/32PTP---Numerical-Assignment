%F2_FIGURES  Part F2 figures: response of the forces to an oscillating
% rotation rate Omega1(t) = 10*sin(2*pi*t) about Omega0 = 10, P = 1.
%
% Data : simulation_data.csv  (columns t, Fx, Fy, T;  t = 0 ... 2, step 0.05)
%        The last period, t = 1 ... 2 (21 points including both ends), is
%        periodic and is used for the phase-plane figure, so every curve
%        there closes on itself.
%
% Normalisation (as in Part E):
%   Omega1/Omega0 = sin(2*pi*t)                          (Omega0 = 10)
%   Fx/Fx,steady  with Fx,steady = -1.9485   (F1 steady run at Omega = +10)
%   Fy/Fy,steady  with Fy,steady = -5.5283   (F1 steady run at Omega = +10)
%
% Reference curves then become trivial:
%   quasi-steady Navier-Stokes:  Fy/Fy,steady = Omega1/Omega0  (straight line)
%                                Fx/Fx,steady = (Omega1/Omega0)^2  (parabola)
%   Stokes (linear, no time derivative): Fy/Fy,steady = Omega1/Omega0 (same
%   line); Fx/Fx,steady = 0 (dotted horizontal line).
%
% Outputs (folder "Figures for F2"):
%   F2_main_forces.png / .pdf   two panels: Fx and Fy versus Omega1/Omega0
%   F2_timeseries.png  / .pdf   stacked time series over t = 0 ... 2 with the
%                               analysed period t = 1 ... 2 shaded

clear; close all; clc;

try, set(groot,'DefaultFigureTheme','light'); catch, end   % R2025b+ themes

%% Data and normalisation
D   = readtable('simulation_data.csv');
t   = D.t;
om  = 10*sin(2*pi*t)/10;        % Omega1/Omega0
fxn = D.Fx/(-1.9485);           % Fx/Fx,steady
fyn = D.Fy/(-5.5283);           % Fy/Fy,steady

in  = t >= 1 & t <= 2;          % last period: 21 points, closed curve
tp  = t(in);  omp = om(in);  fxp = fxn(in);  fyp = fyn(in);

blue = [0.00 0.35 0.78];        % deep blue  (Fx)
red  = [0.70 0.05 0.15];        % deep red   (Fy)
grey = [0.35 0.35 0.35];        % reference curves

% console checks
fprintf('points in last period: %d\n', nnz(in));
fprintf('Fx/Fx,steady: min %.3f  max %.3f  at Omega1/Omega0 = 0: %.3f\n', ...
        min(fxp), max(fxp), fxp(1));
fprintf('Fy/Fy,steady: min %.3f  max %.3f  at Omega1/Omega0 = 0: %.3f\n', ...
        min(fyp), max(fyp), fyp(1));
fprintf('closure gap |f(2)-f(1)|: Fx %.4f  Fy %.4f\n', ...
        abs(fxp(end)-fxp(1)), abs(fyp(end)-fyp(1)));

%% Main figure: two side-by-side panels
fig1 = newfig(1000, 420);
tl   = tiledlayout(1,2, 'TileSpacing','compact', 'Padding','compact');
sgtitle(tl, '\Omega_0 = 10,  P = 1', 'FontSize', 11);

ref = -1:0.01:1;

% ---- left panel: Fx versus Omega1/Omega0
ax1 = nexttile(tl); hold(ax1,'on'); box(ax1,'on'); grid(ax1,'on');
ax1.GridAlpha = 0.3;  ax1.FontSize = 11;  ax1.LineWidth = 0.8;

h_ns = plot(ax1, omp, fxp, '-', 'Color', blue, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',5, ...
            'MarkerFaceColor','w', 'MarkerEdgeColor', blue);
h_qs = plot(ax1, ref, ref.^2, '--', 'Color', grey, 'LineWidth', 1.0);   % quasi-steady
h_st = plot(ax1, [-1 1], [0 0], ':', 'Color', grey, 'LineWidth', 1.3);  % Stokes
plot(ax1, omp(1), fxp(1), 'o', 'MarkerSize', 6, ...
     'MarkerFaceColor', blue, 'MarkerEdgeColor', blue);                 % start t = 1
arrows(omp, fxp, blue, 0.13, [3 9 19]);

xlim(ax1, [-1.05 1.05]);  ylim(ax1, [-0.3 1.05]);
xticks(ax1, -1:0.5:1);   yticks(ax1, -0.2:0.2:1);
xlabel(ax1, '\Omega_1/\Omega_0');  ylabel(ax1, 'F_x/F_{x,steady}');
title(ax1, 'Navier-Stokes, F_x', 'FontSize', 12);
legend(ax1, [h_ns h_qs h_st], ...
       {'Navier-Stokes','quasi-steady','Stokes (predicted)'}, ...
       'Location','south', 'FontSize', 10);

% ---- right panel: Fy versus Omega1/Omega0
ax2 = nexttile(tl); hold(ax2,'on'); box(ax2,'on'); grid(ax2,'on');
ax2.GridAlpha = 0.3;  ax2.FontSize = 11;  ax2.LineWidth = 0.8;

h_ns2 = plot(ax2, omp, fyp, '-', 'Color', red, 'LineWidth', 1.5, ...
             'Marker','o', 'MarkerSize',5, ...
             'MarkerFaceColor','w', 'MarkerEdgeColor', red);
h_qs2 = plot(ax2, ref, ref, '--', 'Color', grey, 'LineWidth', 1.0);     % quasi-steady = Stokes
plot(ax2, omp(1), fyp(1), 'o', 'MarkerSize', 6, ...
     'MarkerFaceColor', red, 'MarkerEdgeColor', red);                   % start t = 1
arrows(omp, fyp, red, 0.15, [3 9 19]);

xlim(ax2, [-1.05 1.05]);  ylim(ax2, [-1.15 1.15]);
xticks(ax2, -1:0.5:1);   yticks(ax2, -1:0.5:1);
xlabel(ax2, '\Omega_1/\Omega_0');  ylabel(ax2, 'F_y/F_{y,steady}');
title(ax2, 'Navier-Stokes, F_y', 'FontSize', 12);
legend(ax2, [h_ns2 h_qs2], {'Navier-Stokes','quasi-steady / Stokes'}, ...
       'Location','northwest', 'FontSize', 10);

%% Supporting figure: time series, analysed period shaded
fig2 = newfig(900, 640);
tl2  = tiledlayout(2,1, 'TileSpacing','compact', 'Padding','compact');

% ---- top: Omega1/Omega0 and Fx/Fx,steady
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
shade(axT, 1, 2);                       % analysed period, behind curves

% ---- bottom: Omega1/Omega0 and Fy/Fy,steady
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

%% Export: 300 dpi PNG for quick viewing, vector PDF for LaTeX
out = 'Figures for F2';
if ~exist(out, 'dir'), mkdir(out); end
exportgraphics(fig1, fullfile(out,'F2_main_forces.png'), 'Resolution', 300);
exportgraphics(fig1, fullfile(out,'F2_main_forces.pdf'), 'ContentType','vector');
exportgraphics(fig2, fullfile(out,'F2_timeseries.png'),  'Resolution', 300);
exportgraphics(fig2, fullfile(out,'F2_timeseries.pdf'),  'ContentType','vector');
fprintf('figures exported to "%s"\n', out);

%% ---------- local functions ----------
function fig = newfig(w, h)
%NEWFIG  White, light-theme figure of w-by-h pixels ('Theme' needs R2025b+).
    try
        fig = figure('Color','w', 'Units','pixels', ...
                     'Position',[80 80 w h], 'Theme','light');
    catch                                          % older releases
        fig = figure('Color','w', 'Units','pixels', 'Position',[80 80 w h]);
    end
end

function arrows(x, y, c, L, idx)
%ARROWS  Small tangent arrowheads on the (closed) curve at indices idx.
    n = numel(x);
    for k = idx
        i0 = mod(k-2, n) + 1;          % central difference, wraps at the seam
        i1 = mod(k,   n) + 1;
        dx = x(i1) - x(i0);   dy = y(i1) - y(i0);
        d  = hypot(dx, dy);
        quiver(x(k), y(k), dx/d*L, dy/d*L, 0, 'Color', c, ...
               'LineWidth', 1.1, 'MaxHeadSize', 0.7, ...
               'AutoScale', 'off', 'ShowArrowHead', 'on');
    end
end

function shade(ax, x0, x1)
%SHADE  Very light gray background patch between x0 and x1, behind curves.
    yl = ylim(ax);
    p  = patch(ax, [x0 x1 x1 x0], [yl(1) yl(1) yl(2) yl(2)], ...
               [0.45 0.45 0.45], 'FaceAlpha', 0.15, 'EdgeColor', 'none');
    uistack(p, 'bottom');
end
