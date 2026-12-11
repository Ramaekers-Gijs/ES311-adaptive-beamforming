function visualiseer_filter(M, d, lambda, a, b_0, B_aux, h_input, theta_I, x, A_T, methode_naam, MSE_evolutie)
h_eind = h_input(:, end); % Pak de uiteindelijke gewichten (voor Wiener is dit gewoon h_WF)

theta_as = linspace(-90, 90, 1801); % 1 meting per 0.1 graad 
w_tot    = b_0 - B_aux * h_eind;

G_voor = zeros(size(theta_as));
G_na   = zeros(size(theta_as));

for idx = 1:length(theta_as)
    phi_hoek    = 2 * pi * d / lambda * sind(theta_as(idx));
    a_hoek      = a(phi_hoek, M);

    G_voor(idx) = abs(b_0' * a_hoek) / M;   % zonder filter
    G_na(idx)   = abs(w_tot' * a_hoek) / M; % met uiteindelijke gewichten
end

figure
plot(theta_as, 20*log10(G_voor + eps), 'k--');
hold on
plot(theta_as, 20*log10(G_na + eps), 'r', 'LineWidth', 1.2);
xline(theta_I, 'b:');

xlabel('\theta (°)');
ylabel('|G(\theta)| / M (dB)');
title(['Stralingsdiagram: Hoofdbundel vs. ' methode_naam '-filter']);
legend('Zonder filter (hoofdbundel)', ['Met ' methode_naam '-filter'], ...
    ['Stoorzender (\theta_I = ' num2str(theta_I) '^\circ)'], 'Location', 'best');
ylim([-80 5]); xlim([-90 90]); grid on;

% tijdsplot van de amplitude
aantal_stappen = min(300, size(x, 2));
snapshots = 1:aantal_stappen;

figure
if nargin >= 12 && ~isempty(MSE_evolutie)
    % Geval LMS met Monte Carlo MSE: plot de gladde leercurve
    plot(1:length(MSE_evolutie), 10*log10(MSE_evolutie + eps), 'b', 'LineWidth', 1.5);
    legend(['Ensemble MSE (' methode_naam ')'], 'Location', 'best');
else
    % Geval Wiener (of enkele run): bereken instantane |e(n)|^2 en het gemiddelde
    d_sig = b_0' * x(:, snapshots);
    x_aux = B_aux' * x(:, snapshots);
    e_sig = d_sig - h_eind' * x_aux;

    SE_inst = abs(e_sig).^2;
    MSE_gem = mean(SE_inst); % Gemiddelde MSE voor vaste Wiener-gewichten

    plot(snapshots, 10*log10(SE_inst + eps), 'Color', [0.7 0.7 0.7]);
    hold on
    yline(10*log10(MSE_gem + eps), 'r--', 'LineWidth', 1.5);
    legend('Instantane fout |e(n)|^2', ['Gemiddelde MSE (' methode_naam ')'], 'Location', 'best');
end

xlabel('Iteratie / snapshot n');
ylabel('MSE = E\{|e(n)|^2\} (dB)');
title(['Evolutie van de MSE met ' methode_naam '-filter']);
grid on;
end