function heatmap_eigenwaarden_interferenties(M, d, lambda, phi_T, A_T, A_I, sigma2, a, K_waarden)
num_K = length(K_waarden);
eig_matrix = zeros(M, num_K); % rijen = eigenwaarden kolommen = K

for idx = 1:num_K
    K_curr = K_waarden(idx);
    n_links = ceil(K_curr/ 2);
    n_rechts =floor(K_curr / 2);

    theta_Is = [-90 + (1:n_links) * 90 / (n_links + 1), ...
        (1:n_rechts) * 90 / (n_rechts + 1)];

    phi_I = 2 * pi * d / lambda * sind(theta_Is);

    S = zeros(M, M);
    for n = 1:K_curr
        S = S + (a(phi_I(n), M) * a(phi_I(n), M)');
    end

    R_curr = (A_T^2) * (a(phi_T, M) * a(phi_T, M)') + ...
        (A_I^2) * S + ...
        sigma2 * eye(M);

    eig_matrix(:, idx) = sort(real(eig(R_curr)), 'descend');
end

log_eig = log10(eig_matrix);

figure('Name', 'Eigenwaarden ', 'Position', [150, 150, 800, 450]);
imagesc(K_waarden, 1:M, log_eig);

cb = colorbar;
colormap('parula');

min_exp = floor(min(log_eig(:)));
max_exp= ceil(max(log_eig(:)));
cb.Ticks = min_exp:max_exp;
cb.TickLabels = arrayfun(@(x) sprintf('%g', 10^x), cb.Ticks, 'UniformOutput', false);

title(sprintf('Eigenwaarden van R'),'FontSize',15);
xlabel('Aantal interferenties (K)','FontSize',15);
ylabel('Eigenwaarde index','FontSize',15);
xticks(K_waarden);
yticks(1:M);

midden_log = (max(log_eig(:)) + min(log_eig(:))) / 2;
for r = 1:M
    for c = 1:num_K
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

        text(K_waarden(c), r, label_str, ...
            'HorizontalAlignment', 'center', ...
            'Color', tekst_kleur, ...
            'FontWeight', 'bold', ...
            'FontSize', 17);
    end
end
end