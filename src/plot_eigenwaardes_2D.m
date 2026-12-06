function plot_eigenwaardes_2D(M, P_T_nu, P_I_nu, phi_T, phi_I, sigma2_nu)
% 1. Bereken het ruimtelijk inproduct |c|^2 = |a(phi_T)' * a(phi_I)|^2
a = @(phi) exp(1i * phi .* (-(M-1)/2 : (M-1)/2)).';
c_kwadraat = abs(a(phi_T)' * a(phi_I))^2;

% Helper-functies voor de formule van lambda_+ en lambda_-
calc_plus = @(PT, PI, sig2) (M*(PT + PI))/2 + sqrt((M^2*(PT - PI).^2)/4 + PT.*PI*c_kwadraat) + sig2;
calc_min  = @(PT, PI, sig2) (M*(PT + PI))/2 - sqrt((M^2*(PT - PI).^2)/4 + PT.*PI*c_kwadraat) + sig2;

% Huidige exacte waardes voor de markers
l_plus_nu = calc_plus(P_T_nu, P_I_nu, sigma2_nu);
l_min_nu  = calc_min(P_T_nu, P_I_nu, sigma2_nu);

% Maak het figuur met 3 subfigures naast elkaar
figure('Color', 'w', 'Name', 'Gevoeligheidsanalyse Eigenwaardes', 'Position', [100, 150, 1250, 420]);
tiledlayout(1, 3, 'TileSpacing', 'compact', 'Padding', 'compact');

%% SUBFIGURE 1: Varieer Target vermogen P_T
nexttile;
PT_bereik = logspace(-2, 4, 200); % Van 0.01 tot 10.000
loglog(PT_bereik, calc_plus(PT_bereik, P_I_nu, sigma2_nu), 'b-', 'LineWidth', 2); hold on;
loglog(PT_bereik, calc_min(PT_bereik, P_I_nu, sigma2_nu), 'r--', 'LineWidth', 2);
% Huidig punt
scatter(P_T_nu, l_plus_nu, 70, 'b', 'filled', 'MarkerEdgeColor', 'k');
scatter(P_T_nu, l_min_nu,  70, 'r', 'filled', 'MarkerEdgeColor', 'k');

grid on;
xlabel('Target vermogen $P_T$', 'Interpreter', 'latex', 'FontSize', 11);
ylabel('Eigenwaarde $\lambda_{\pm}$', 'Interpreter', 'latex', 'FontSize', 11);
title('Invloed van Target ($P_T$)', 'Interpreter', 'latex', 'FontSize', 12);
legend({'$\lambda_+$', '$\lambda_-$', 'Huidig $\lambda_+$', 'Huidig $\lambda_-$'}, ...
    'Interpreter', 'latex', 'Location', 'northwest');

%% SUBFIGURE 2: Varieer Interference vermogen P_I
nexttile;
PI_bereik = logspace(-2, 4, 200); % Van 0.01 tot 10.000
loglog(PI_bereik, calc_plus(P_T_nu, PI_bereik, sigma2_nu), 'b-', 'LineWidth', 2); hold on;
loglog(PI_bereik, calc_min(P_T_nu, PI_bereik, sigma2_nu), 'r--', 'LineWidth', 2);
% Huidig punt
scatter(P_I_nu, l_plus_nu, 70, 'b', 'filled', 'MarkerEdgeColor', 'k');
scatter(P_I_nu, l_min_nu,  70, 'r', 'filled', 'MarkerEdgeColor', 'k');

grid on;
xlabel('Interference vermogen $P_I$', 'Interpreter', 'latex', 'FontSize', 11);
title('Invloed van Interference ($P_I$)', 'Interpreter', 'latex', 'FontSize', 12);

%% SUBFIGURE 3: Varieer Ruisvermogen sigma^2
nexttile;
sig_bereik = logspace(-3, 2, 200); % Van 0.001 tot 100
loglog(sig_bereik, calc_plus(P_T_nu, P_I_nu, sig_bereik), 'b-', 'LineWidth', 2); hold on;
loglog(sig_bereik, calc_min(P_T_nu, P_I_nu, sig_bereik), 'r--', 'LineWidth', 2);
% Huidig punt
scatter(sigma2_nu, l_plus_nu, 70, 'b', 'filled', 'MarkerEdgeColor', 'k');
scatter(sigma2_nu, l_min_nu,  70, 'r', 'filled', 'MarkerEdgeColor', 'k');

grid on;
xlabel('Ruisvermogen $\sigma_v^2$', 'Interpreter', 'latex', 'FontSize', 11);
title('Invloed van Ruis ($\sigma_v^2$)', 'Interpreter', 'latex', 'FontSize', 12);

% Algemene hoofdtitel boven alle 3 de grafieken
sgtitle(sprintf('Eigenwaardes $\\lambda_+$ en $\\lambda_-$ bij variatie per parameter ($M=%d$, $|c|^2=%.2f$)', ...
    M, c_kwadraat), 'Interpreter', 'latex', 'FontSize', 14);
end