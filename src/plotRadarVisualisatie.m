function plotRadarVisualisatie(co_R, co_T, co_I, alpha_R, t_vec, X_tot, X_target_only, t_snap)
% PLOTRADARVISUALISATIE Toont een 2D-radaroverzicht en de inkomende signalen.
%
% Inputs:
%   co_R, co_T, co_I : [x, y] coördinaten van Radar, Target en Interference
%   alpha_R          : Functiehandle @(t) voor de kijkrichting van de radar (rad)
%   t_vec            : Vector met tijdstappen (s)
%   X_tot            : Matrix (M x N) met het totale ontvangen signaal
%   X_target_only    : Matrix (M x N) met alleen het target-signaal
%   t_snap           : (Optioneel) Tijdstip voor momentopname op de 2D-kaart (s)

% Standaard momentopname als t_snap niet is meegegeven
if nargin < 8
    t_snap = t_vec(round(length(t_vec) / 6)); 
end

figure('Position', [100, 100, 1200, 500], 'Color', 'w');

% --- LINKER PLOT: 2D Kaart ---
subplot(1, 2, 1); hold on; grid on; axis equal;

% Bepaal automatische assen op basis van de grootste afstand
max_dist = max([norm(co_T - co_R), norm(co_I - co_R), 100]) * 1.3;
xlim([co_R(1) - max_dist, co_R(1) + max_dist]);
ylim([co_R(2) - max_dist, co_R(2) + max_dist]);

ang_snap = alpha_R(t_snap);

% Teken het gezichtsveld (-90° tot +90° rondom kijkrichting) als groene sector
fov_angles = linspace(ang_snap - pi/2, ang_snap + pi/2, 100);
R_max = max_dist * 0.92;
fill([co_R(1), co_R(1) + R_max*cos(fov_angles), co_R(1)], ...
    [co_R(2), co_R(2) + R_max*sin(fov_angles), co_R(2)], ...
    [0.2 0.8 0.2], 'FaceAlpha', 0.15, 'EdgeColor', 'none', 'DisplayName', 'Gezichtsveld (±90°)');

% Teken Radar, Target en Interference (met dynamische coördinaten in de legenda)
plot(co_R(1), co_R(2), 'ks', 'MarkerSize', 10, 'MarkerFaceColor', 'k', ...
    'DisplayName', sprintf('Radar (%g,%g)', co_R(1), co_R(2)));
plot(co_T(1), co_T(2), 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b', ...
    'DisplayName', sprintf('Target (%g,%g)', co_T(1), co_T(2)));
plot(co_I(1), co_I(2), 'r^', 'MarkerSize', 10, 'MarkerFaceColor', 'r', ...
    'DisplayName', sprintf('Interference (%g,%g)', co_I(1), co_I(2)));

% Teken de huidige kijkrichting van de radar als pijl
arrow_len = max_dist * 0.7;
quiver(co_R(1), co_R(2), arrow_len*cos(ang_snap), arrow_len*sin(ang_snap), 0, ...
    'k', 'LineWidth', 2, 'MaxHeadSize', 0.4, 'DisplayName', 'Kijkrichting Radar');

title(sprintf('2D Radar Kaart (momentopname t = %.3f s)', t_snap));
xlabel('X-positie (m)'); ylabel('Y-positie (m)');
legend('Location', 'southoutside', 'NumColumns', 2);

% --- RECHTER PLOT: Inkomende Signalen op Antenne 1 ---
subplot(1, 2, 2); hold on; grid on;

plot(t_vec * 1000, real(X_tot(1, :)), 'Color', [0.4 0.4 0.4], 'LineWidth', 1, ...
    'DisplayName', 'Totaal signaal Re(x_1(t))');
plot(t_vec * 1000, real(X_target_only(1, :)), 'b', 'LineWidth', 2, ...
    'DisplayName', 'Target signaal Re(x_{T,1}(t))');

% Markeer de momentopname uit de 2D kaart
xline(t_snap * 1000, '--k', 'LineWidth', 1.5, 'DisplayName', 'Momentopname t');

title('Inkomend Signaal op Antenne-element 1');
xlabel('Tijd (ms)'); ylabel('Amplitude (Reëel deel)');
legend('Location', 'southoutside');
end