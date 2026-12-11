function heatmap_eigenwaarden_afstand(M, d, lambda, theta_T, A_T, A_I, sigma2, a, delta_thetas)
num_hoeken = length(delta_thetas);
eig_matrix = zeros(M, num_hoeken); % Rijen = eigenwaarden, Kolommen = hoekverschil

phi_T = 2 * pi * d / lambda * sind(theta_T);

for idx = 1:num_hoeken
    theta_I_curr = theta_T + delta_thetas(idx);
    phi_I = 2 * pi * d / lambda * sind(theta_I_curr);

    R_curr = (A_T^2) * (a(phi_T, M) * a(phi_T, M)') + ...
        (A_I^2) * (a(phi_I, M) * a(phi_I, M)') + ...
        sigma2 * eye(M);

    eig_matrix(:, idx) = sort(real(eig(R_curr)), 'descend');
end

log_eig = log10(eig_matrix);

figure('Name', 'Eigenwaarden 2D Heatmap - Hoekverschil Interferentie', 'Position', [150, 150, 750, 450]);
imagesc(1:num_hoeken, 1:M, log_eig);

cb = colorbar;
ylabel(cb, 'Eigenwaarde (logaritmische kleurschaal)', 'FontSize', 11);
colormap('parula');

min_exp = floor(min(log_eig(:)));
max_exp = ceil(max(log_eig(:)));
cb.Ticks = min_exp:max_exp;
cb.TickLabels = arrayfun(@(x) sprintf('%g', 10^x), cb.Ticks, 'UniformOutput', false);

title(sprintf('2D Heatmap Eigenwaarden: 1 Interferentie naast Target (\\theta_T = %g°, M = %d)', theta_T, M));
xlabel('Hoekverschil met Target \Delta\theta (graden)');
ylabel('Eigenwaarde index (1 = grootste)');
xticks(1:num_hoeken);
xticklabels(arrayfun(@(x) sprintf('%g°', x), delta_thetas, 'UniformOutput', false));
yticks(1:M);

midden_log = (max(log_eig(:)) + min(log_eig(:))) / 2;
for r = 1:M
    for c = 1:num_hoeken
        val = eig_matrix(r, c);
        if log_eig(r, c) > midden_log
            tekst_kleur = 'k';
        else
            tekst_kleur = 'w'; 
        end

        if val >= 100
            label_str = sprintf('%.0f', val);
        elseif val >= 1
            label_str = sprintf('%.1f', val);
        else
            label_str = sprintf('%.2f', val);
        end

        text(c, r, label_str, ...
            'HorizontalAlignment', 'center', ...
            'Color', tekst_kleur, ...
            'FontWeight', 'bold', ...
            'FontSize', 9);
    end
end
end
