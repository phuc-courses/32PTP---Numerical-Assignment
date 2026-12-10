% Part F2 figures from simulation_data.csv, using the periodic last period t = 1 ... 2 (21 points, closed curves) for the force plots against Omega1/Omega0
% Forces are normalised like in Part E with Fx,steady = -1.9485, Fy,steady = -5.5283 (F1 steady run at Omega = +10), so the quasi-steady references are a parabola (Fx) and a line (Fy)
% Output: PNG (300 dpi) and vector PDF, saved in "Figures for F2"

clear; close all; clc;

% constants: Omega0 and the steady forces at Omega = +10 (from the F1 run)
OM0 = 10;
FXS = -1.9485;
FYS = -5.5283;

%% Load data and normalise
D = readtable('simulation_data.csv');
t = D.t;  % time, 0 ... 2
om = sin(2*pi*t);   % Omega1/Omega0 (Omega1 = OM0*sin(2*pi*t))
fxn = D.Fx/FXS;   % Fx/Fx,steady
fyn = D.Fy/FYS;   % Fy/Fy,steady

in = t >= 1 - 1e-9 & t <= 2 + 1e-9;  %last period: 21 points, curves close on themselves
omp = om(in);
fxp = fxn(in);
fyp = fyn(in);

blue = [0.00 0.35 0.78];  %colour for Fx
red  = [0.70 0.05 0.15];  %colour for Fy
grey = [0.35 0.35 0.35];  %colour for reference curves
black = [0.00 0.00 0.00];  %colour for Omega1 (time series)

%% Main figure: Fx and Fy versus Omega1/Omega0 (last period)
% drawn at final print size: width \textwidth ~ 6.3 in in the report
fig1 = newfig(6.3, 3.7);
tl   = tiledlayout(1,2, 'TileSpacing','compact', 'Padding','compact');
title(tl, sprintf('\\Omega_0 = %g,  P = 1', OM0), 'FontSize', 10, 'FontWeight', 'bold');

ref = -1:0.01:1;  %smooth x-values for the reference curves

% left panel: Fx
ax1 = nexttile(tl); hold(ax1,'on'); box(ax1,'on'); grid(ax1,'on');
ax1.GridAlpha = 0.3;  ax1.FontSize = 8;  ax1.LineWidth = 0.8;

h_qs = plot(ax1, ref, ref.^2, '--', 'Color', grey, 'LineWidth', 1.0);  %quasi-steady: parabola
h_st = plot(ax1, [-1 1], [0 0], ':', 'Color', grey, 'LineWidth', 1.3); %Stokes: zero force
h_ns = plot(ax1, omp, fxp, '-', 'Color', blue, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',5, 'MarkerFaceColor','w');  %simulation

%filled marker at the start point t = 1
h_s1 = plot(ax1, omp(1), fxp(1), 'o', 'MarkerSize', 6, ...
     'MarkerFaceColor', blue, 'MarkerEdgeColor', blue);
arrows(ax1, omp, fxp, blue, 0.24, [3 9 19]);  %show the direction of travel

axis(ax1, 'square');
xlim(ax1, [-1.05 1.05]);  ylim(ax1, [-1.05 1.05]);
xticks(ax1, -1:0.5:1);   yticks(ax1, -1:0.5:1);
xlabel(ax1, '\Omega_1/\Omega_0');  ylabel(ax1, 'F_x/F_{x,steady}');
title(ax1, 'Navier-Stokes, F_x', 'FontSize', 9);
legend(ax1, [h_ns h_qs h_st h_s1], ...
       {'Navier-Stokes','quasi-steady (\propto \Omega^2)','Stokes (predicted)','start, t = 1'}, ...
       'Location','south', 'FontSize', 8);

% right panel: Fy
ax2 = nexttile(tl); hold(ax2,'on'); box(ax2,'on'); grid(ax2,'on');
ax2.GridAlpha = 0.3;  ax2.FontSize = 8;  ax2.LineWidth = 0.8;

h_qs2 = plot(ax2, ref, ref, '--', 'Color', grey, 'LineWidth', 1.0);  %quasi-steady = Stokes: line
h_ns2 = plot(ax2, omp, fyp, '-', 'Color', red, 'LineWidth', 1.5, ...
             'Marker','o', 'MarkerSize',5, 'MarkerFaceColor','w');   %simulation

% filled marker at the start point t = 1
h_s2 = plot(ax2, omp(1), fyp(1), 'o', 'MarkerSize', 6, ...
     'MarkerFaceColor', red, 'MarkerEdgeColor', red);
arrows(ax2, omp, fyp, red, 0.26, [3 9 19]);

axis(ax2, 'square');
xlim(ax2, [-1.05 1.05]);  ylim(ax2, [-1.05 1.05]);
xticks(ax2, -1:0.5:1);   yticks(ax2, -1:0.5:1);
xlabel(ax2, '\Omega_1/\Omega_0');  ylabel(ax2, 'F_y/F_{y,steady}');
title(ax2, 'Navier-Stokes, F_y', 'FontSize', 9);
legend(ax2, [h_ns2 h_qs2 h_s2], ...
       {'Navier-Stokes','quasi-steady / Stokes (\propto \Omega)','start, t = 1'}, ...
       'Location','northwest', 'FontSize', 8);

%% Supporting figure: time series, analysed period t = 1 ... 2 shaded
fig2 = newfig(5.7, 4.05);
tl2  = tiledlayout(2,1, 'TileSpacing','compact', 'Padding','compact');

% top: Omega1/Omega0 and Fx
axT = nexttile(tl2); hold(axT,'on'); box(axT,'on'); grid(axT,'on');
axT.GridAlpha = 0.3;  axT.FontSize = 8;  axT.LineWidth = 0.8;
h_o1 = plot(axT, t, om, '--', 'Color', black, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, 'MarkerFaceColor','w');
h_f1 = plot(axT, t, fxn, '-', 'Color', blue, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, 'MarkerFaceColor','w');
xlim(axT, [0 2]);  ylim(axT, [-1.15 1.15]);
xticks(axT, 0:0.25:2);  yticks(axT, -1:0.5:1);
set(axT, 'XTickLabel', []);  % shared time axis: labels only on the bottom panel
ylabel(axT, '\Omega_1/\Omega_0,  F_x/F_{x,steady}');
legend(axT, [h_o1 h_f1], {'\Omega_1/\Omega_0','F_x/F_{x,steady}'}, ...
       'Location','northeast', 'FontSize', 8, 'AutoUpdate','off');
shade(axT, 1, 2); %highlight the analysed period
text(axT, 1.25, -0.95, 'analysed period', 'HorizontalAlignment', 'center', ...
     'FontSize', 8, 'Color', grey);

% bottom: Omega1/Omega0 and Fy
axB = nexttile(tl2); hold(axB,'on'); box(axB,'on'); grid(axB,'on');
axB.GridAlpha = 0.3;  axB.FontSize = 8;  axB.LineWidth = 0.8;
h_o2 = plot(axB, t, om, '--', 'Color', black, 'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, 'MarkerFaceColor','w');
h_f2 = plot(axB, t, fyn, '-', 'Color', red,  'LineWidth', 1.5, ...
            'Marker','o', 'MarkerSize',4, 'MarkerFaceColor','w');
xlim(axB, [0 2]);  ylim(axB, [-1.15 1.15]);
xticks(axB, 0:0.25:2);  yticks(axB, -1:0.5:1);
xlabel(axB, 'Time');  ylabel(axB, '\Omega_1/\Omega_0,  F_y/F_{y,steady}');
legend(axB, [h_o2 h_f2], {'\Omega_1/\Omega_0','F_y/F_{y,steady}'}, ...
       'Location','northeast', 'FontSize', 8, 'AutoUpdate','off');
shade(axB, 1, 2);
text(axB, 1.25, -0.95, 'analysed period', 'HorizontalAlignment', 'center', ...
     'FontSize', 8, 'Color', grey);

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

% White figure of w-by-h inches in the light theme (final print size).
function fig = newfig(w, h)
    try                                % 'Theme' needs R2025a or newer
        fig = figure('Color','w', 'Units','inches', 'Position',[2 2 w h], 'Theme','light');
    catch                              % older MATLAB: plain white figure
        fig = figure('Color','w', 'Units','inches', 'Position',[2 2 w h]);
    end
end

% Draws small arrowheads pointing along the curve direction.
% ax: axes to draw in
% x, y: points of the (closed) curve
% c: arrow colour
% L: arrow length in axis units
% idx: segment start indices; each arrow sits halfway between two markers
function arrows(ax, x, y, c, L, idx)
    n = numel(x);
    for k = idx
        i1 = mod(k, n) + 1;   % next point (wraps around the seam)
        dx = x(i1) - x(k);
        dy = y(i1) - y(k);
        d  = hypot(dx, dy);
        quiver(ax, (x(k)+x(i1))/2, (y(k)+y(i1))/2, dx/d*L, dy/d*L, 0, ...
               'Color', c, 'LineWidth', 2.2, 'MaxHeadSize', 0.6, 'AutoScale', 'off');
    end
end

% Shades the strip between x0 and x1 in very light gray, behind the curves.
function shade(ax, x0, x1)
    yl = ylim(ax);
    p  = patch(ax, [x0 x1 x1 x0], [yl(1) yl(1) yl(2) yl(2)], ...
               [0.45 0.45 0.45], 'FaceAlpha', 0.15, 'EdgeColor', 'none');
    uistack(p, 'bottom');       % move the patch behind the plotted curves
end
